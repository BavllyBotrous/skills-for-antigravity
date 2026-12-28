---
name: egypt-payments
description: "Integrate Egyptian payment gateways — Paymob (Intention API, Unified Checkout, Pixel, Mobile Wallets, Kiosk, BNPL, HMAC-SHA512 callbacks) and FawryPay (Express Checkout, Server-Side Charge API, 3DS Card, myFawry, PayAtFawry reference numbers, SHA-256 signatures, Server Notification V2 & Get Payment Status V2). Verified against official Paymob and FawryPay documentation."
---

# Egypt Payments Integration (Paymob & FawryPay)

Production guide for integrating **Paymob** and **FawryPay** in Egypt (EGP). Every endpoint, field, and signature recipe below is verified against the official developer portals. For any parameter or flow marked **"Verify in dashboard/docs"**, confirm the exact value in your merchant portal before going live.

## Critical Differences at a Glance

| Dimension | Paymob (Egypt) | FawryPay (Egypt) |
|---|---|---|
| **Amount Unit** | **Piasters / cents** (integer, e.g. `100000` = 1,000.00 EGP) | **EGP decimal with 2 decimal places** (e.g. `580.55` / `"10.00"`) |
| **API Auth** | `Authorization: Token <SECRET_KEY>` header | `merchantCode` + SHA-256 `signature` in JSON body (using `secureKey`) |
| **Webhook Integrity** | **HMAC-SHA512** over 20 lexicographically sorted values, sent in `?hmac=` query param (transactions) | **SHA-256** over concatenated response/notification fields + `secureKey` |
| **Hosted Checkout** | Unified Checkout (redirect via `client_secret`) or Pixel (embedded JS SDK) | Express Checkout JS plugin (`POPUP`, `INSIDE_PAGE`, `SIDE_PAGE`, `SEPARATED`) |
| **Cash / Kiosk** | Kiosk [EGY] (no refunds supported) | PayAtFawry reference number (cash at Fawry POS outlets) |
| **Local Wallets & BNPL** | Vodafone Cash, Orange Cash, e& money, We Pay; valU, Sympl, Souhoola, Halan, TRU, MOGO | `MYFAWRY` (app deep link + QR), `MWALLET`, `MYFAWRYTAQSEET` (Yellow Card), `VALU`, `FORSA`, `SOUHOOLA` |

---

## Part 1 — Paymob (Egypt)

### 1.1 Base URLs & Credentials
- **Egypt Accept / Intention Base URL**: `https://accept.paymob.com/`
- **Egypt Payouts Base URL**: `https://payouts.paymobsolutions.com/` (Staging: `https://stagingpayouts.paymobsolutions.com/`)
- **Required Credentials** (from Merchant Dashboard -> Developers -> Payment Integrations):
  - **Secret Key** (`sk_test_...` / `egy_sk_live_...`) — server-side only, never expose to the browser.
  - **Public Key** (`egy_pk_test_...` / `egy_pk_live_...`) — safe for frontend checkout / widgets.
  - **HMAC Secret** — server-side only, used to verify incoming callbacks.
  - **Integration ID(s)** — integer IDs for each enabled payment method (Card, Wallet, Kiosk, BNPL, etc.). **Rule**: Test secret keys only work with Test Integration IDs; Live secret keys only work with Live Integration IDs.

### 1.2 Step 1 — Create Payment Intention (Backend)
Every modern Paymob flow (Unified Checkout, Pixel, Mobile SDKs, Subscriptions, Saved Cards, Auth/Cap) starts by creating an Intention from your backend:

- **Endpoint**: `POST https://accept.paymob.com/v1/intention/`
- **Headers**:
  - `Authorization: Token <SECRET_KEY>`
  - `Content-Type: application/json`
- **Request Body**:
  ```json
  {
    "amount": 100000,
    "currency": "EGP",
    "payment_methods": [4345907],
    "items": [
      {
        "name": "Pro Plan",
        "amount": 100000,
        "description": "Monthly subscription",
        "quantity": 1
      }
    ],
    "billing_data": {
      "first_name": "Ahmed",
      "last_name": "Hassan",
      "email": "ahmed@example.com",
      "phone_number": "+201010101010",
      "apartment": "NA",
      "floor": "NA",
      "street": "NA",
      "building": "NA",
      "city": "Cairo",
      "country": "EG",
      "state": "Cairo"
    },
    "special_reference": "order-2026-0001",
    "expiration": 3600,
    "extras": { "user_id": "usr_123" },
    "notification_url": "https://api.yourdomain.com/webhooks/paymob",
    "redirection_url": "https://yourdomain.com/checkout/result"
  }
  ```
- **Key Constraints (verified from official docs)**:
  - `amount` is in **piasters/cents** (`100000` = 1,000.00 EGP).
  - Each object in `items` **must** include `name` and `amount`.
  - `billing_data.phone_number` is **required** (400 Bad Request if omitted).
  - `special_reference` is your unique order ID, echoed back in callbacks under `order.merchant_order_id`.
  - `notification_url` receives server-to-server `POST` transaction callbacks (and card token callbacks) for **all** payment methods.
  - `redirection_url` redirects the customer's browser with query params — supported for **Card and Wallet** payment methods only.
- **Key Response Fields (`201 Created`)**:
  - `client_secret`: intention-specific token passed to Unified Checkout or Pixel.
  - `intention_order_id`: Paymob order ID (use to correlate callbacks to your internal order).
  - `id`: Paymob intention ID (e.g., `pi_test_...`).

### 1.3 Step 2 — Checkout Experience (Frontend)
Choose between two official experiences backed by `client_secret`:
1. **Unified Checkout (Hosted Redirection)** — lowest complexity, PCI-compliant out of the box. Redirect the customer to Paymob's hosted checkout page using your `publicKey` and the intention's `client_secret` (verify the exact Unified Checkout redirect URL format in your Paymob Dashboard / Unified Checkout guide).
2. **Pixel (Embedded JS SDK)** — renders Card, Apple Pay, and Google Pay elements inside an HTML container on your site using `client_secret`. Requires domain verification and Apple Pay certificates for Apple Pay.
3. **Affordability Widget (Installments / BNPL preview)** — load `<script src="https://cdn.jsdelivr.net/npm/paymob-widget@latest/main.js" type="module"></script>`, mount `<div id="paymob-widget"></div>`, and initialize `new PaymobWidget({ publicKey, elementId, amount, currency: 'EGP', integrationId, theme: 'primary' })`. When `customerCanSelect: true`, pass the selected plan's `id` into Create Intention as `pre_selected_plan`.

### 1.4 Step 3 — Webhooks & HMAC-SHA512 Verification
Paymob sends two transaction callbacks (only when a transaction **succeeds** or is **declined**):
- **Transaction Processed Callback (`POST` JSON)**: Authoritative server-to-server webhook (`{ "type": "TRANSACTION", "obj": { ... } }`). Use this to fulfill orders, update database state, and trigger downstream logic.
- **Transaction Response Callback (`GET` query params)**: Browser redirect to `redirection_url`. Use only to render UI feedback — **never** rely solely on the browser redirect to mark an order paid.

**Mandatory HMAC-SHA512 Verification (Transaction Callbacks)**:
1. Extract these **exact 20 fields in lexicographical key order**:
   1. `amount_cents`
   2. `created_at`
   3. `currency`
   4. `error_occured` *(Paymob's exact spelling with one `r`)*
   5. `has_parent_transaction`
   6. `obj.id` *(POST Processed)* or `id` *(GET Response)*
   7. `integration_id`
   8. `is_3d_secure`
   9. `is_auth`
   10. `is_capture`
   11. `is_refunded`
   12. `is_standalone_payment`
   13. `is_voided`
   14. `order.id` *(POST Processed)* or `order_id` *(GET Response)*
   15. `owner`
   16. `pending`
   17. `source_data.pan`
   18. `source_data.sub_type`
   19. `source_data.type`
   20. `success`
2. Concatenate their string values in that exact order with no delimiter (booleans as lowercase `"true"` / `"false"`).
3. Compute `HMAC-SHA512(concatenatedString, PAYMOB_HMAC_SECRET)` as lowercase hex.
4. Compare in **constant time** (`crypto.timingSafeEqual`) against the `hmac` query parameter (`...?hmac=<hex>`).
5. Verify `obj.success === true`, `obj.pending === false`, `obj.amount_cents === expectedAmountCents`, and `obj.currency === "EGP"`, and make fulfillment **idempotent** by Paymob transaction `obj.id`.

> **Note**: Card Token callbacks and Subscription callbacks use different HMAC field lists (and Subscription callbacks send `hmac` in the JSON body rather than query params). Verify their exact key lists in the official Paymob HMAC docs before implementing saved cards or subscriptions.

### 1.5 Paymob Egypt Payment Method Notes
- **Kiosk [EGY]**: Generates a cash payment reference for supported Egyptian kiosks. **Does not support refunds.**
- **Mobile Wallets [EGY]**: Supports Vodafone Cash, Orange Cash, e& money, We Pay.
- **Refund / Void / Capture / Transaction Inquiry**: Available via Paymob's Manage Payment and Transaction Inquiry APIs (verify exact paths in the Paymob Developer Portal).

---

## Part 2 — FawryPay (Egypt)

### 2.1 Environments & Credentials
- **Staging Charge Endpoint**: `POST https://atfawry.fawrystaging.com/ECommerceWeb/Fawry/payments/charge`
- **Production Charge Endpoint**: `POST https://www.atfawry.com/ECommerceWeb/Fawry/payments/charge`
- **Credentials**: `merchantCode` and `secureKey` issued by the FawryPay team during merchant onboarding. Keep `secureKey` strictly server-side.
- **Amount Formatting Rule**: Always express EGP amounts in **pounds with two decimal places** (`xx.xx`, e.g., `580.55`, `10.00`). Mismatched decimal formatting (e.g., `10` instead of `10.00`) is the #1 cause of error `9946` (`Blank or invalid signature`).

### 2.2 Integration Option A — Express Checkout (Drop-in JS Plugin)
Fastest, PCI-lightest integration supporting Cards, PayAtFawry, Mobile Wallets, myFawry, and BNPL:
1. Load the renovated JS library (production):
   ```html
   <script src="https://www.atfawry.com/atfawry/plugin/assets/payments/js/fawrypay-payments.js"></script>
   ```
   *(For `DISPLAY_MODE.POPUP`, also import FawryPay's CSS — staging URL: `https://atfawry.fawrystaging.com/atfawry/plugin/assets/payments/css/fawrypay-payments.css`; verify production CSS URL in merchant docs.)*
2. Build the `chargeRequest` on your **backend** so `secureKey` never reaches the browser, and compute the **Checkout Button SHA-256 signature**:
   ```text
   SHA256(
     merchantCode +
     merchantRefNum +
     (customerProfileId || "") +
     returnUrl +
     itemId +
     quantity +
     price_2dp +
     secureKey
   )
   ```
   *(For multi-item carts, verify item sorting/concatenation rules in the Fawry Signature Tool.)*
3. Invoke `FawryPay.checkout(chargeRequest, { locale: "en" | "ar", mode })` where `mode` is one of `DISPLAY_MODE.POPUP`, `DISPLAY_MODE.INSIDE_PAGE`, `DISPLAY_MODE.SIDE_PAGE`, or `DISPLAY_MODE.SEPARATED` (hosted checkout link).

### 2.3 Integration Option B — Server-Side Charge APIs
Send `POST` with `Content-Type: application/json` to `.../ECommerceWeb/Fawry/payments/charge`:

1. **3DS Card Payment (`paymentMethod: "CARD"`, `enable3DS: true`)**:
   - **PCI Warning**: Collecting raw `cardNumber`/`cvv` requires full PCI DSS compliance; otherwise use Express Checkout or FawryPay's Web Client Card Tokenization plugin (`addOnFeatures/cardTokenization`).
   - **Request Signature**:
     ```text
     SHA256(
       merchantCode + merchantRefNum + (customerProfileId || "") +
       paymentMethod + amount_2dp + cardNumber + cardExpiryYear +
       cardExpiryMonth + cvv + returnUrl + secureKey
     )
     ```
   - **Flow**: FawryPay returns `nextAction: { type: "THREE_D_SECURE", redirectUrl }`. Redirect the customer to `redirectUrl` for bank 3DS/OTP authentication; FawryPay then redirects back to `returnUrl` with the Charge Response appended as query params.

2. **myFawry App Payment (`paymentMethod: "MYFAWRY"`)**:
   - **Request Signature**:
     ```text
     SHA256(
       merchantCode + merchantRefNum + (customerProfileId || "") +
       paymentMethod + amount_2dp + secureKey
     )
     ```
   - **Flow**: Response returns `referenceNumber`, `paymentDeepLink` (open directly on mobile), and `paymentQr` (render QR code on desktop web). Include a "Check Payment" action backed by Get Payment Status V2, and listen for Server Notification V2 webhooks.

3. **PayAtFawry Reference Number (Cash at Fawry POS), E-Wallet (`MWALLET`), MyFawry Taqseet (`MYFAWRYTAQSEET`), BNPL (`VALU`, `FORSA`, `SOUHOOLA`)**:
   - Optional `paymentExpiry` (epoch timestamp in milliseconds, e.g., `1631138400000`) controls when an unpaid reference number expires.
   - `language`: `"ar-eg"` or `"en-gb"` (controls customer notification language).
   - **Always verify** the exact `paymentMethod` string and SHA-256 signature concatenation for each method in the official [FawryPay Signature Tool](https://developers.fawrystaging.com/fawrypay/signatureTool) before deploying.

### 2.4 Charge Response & Webhook Verification + Status Polling
1. **Charge Response Signature Verification** (returned on `returnUrl` or synchronous charge responses):
   ```text
   SHA256(
     (referenceNumber || "") +
     merchantRefNum +
     paymentAmount_2dp +
     orderAmount_2dp +
     orderStatus +
     paymentMethod +
     (fawryFees_2dp || "") +
     (shippingFees_2dp || "") +
     (authNumber || "") +
     (customerMail || "") +
     (customerMobile || "") +
     secureKey
   )
   ```
   Compare in constant time against `signature`.
2. **Server Notification V2 (Push Webhook)**:
   - Configure your merchant notification endpoint with FawryPay operations during account setup (and pass `orderWebHookUrl` in charge requests where supported).
   - Verify the V2 webhook's SHA-256 signature before updating order state (confirm exact V2 `messageSignature` concatenation in the Server Notification V2 doc during onboarding), and return HTTP `200` to acknowledge.
3. **Get Payment Status V2 (Pull API)**:
   - Poll using `referenceNumber` / `merchantRefNumber` to reconcile order state (`UNPAID`, `PAID`, `EXPIRED`, `CANCELED`, `REFUNDED`).
   - **Important**: Official Fawry docs note that `orderStatus` may not update instantaneously — always pair Server Notification V2 webhooks with Get Payment Status V2 polling for final reconciliation.

### 2.5 Common FawryPay Status / Error Codes
- `200` — Operation done successfully
- `9901` — Merchant code is blank or invalid
- `9935` — Refunded amount greater than paid amount
- `9938` — Order not found
- `9946` — Blank or invalid signature
- `9954` — Order is not paid

---

## Production Security & Reliability Checklist (Both Gateways)

1. **Never trust client redirects alone**: Fulfill orders only after verifying the server-to-server webhook signature (Paymob Transaction Processed Callback / Fawry Server Notification V2) or querying the gateway's server-side status API.
2. **Constant-time signature comparison**: Always use `crypto.timingSafeEqual` (Node) / `hmac.compare_digest` (Python) on equal-length buffers.
3. **Idempotency**: Key fulfillment by gateway transaction/reference ID (`obj.id` for Paymob, `referenceNumber` / `merchantRefNumber` for Fawry) so duplicate webhook deliveries never double-credit.
4. **Amount & Currency Verification**: Assert that the paid amount and currency (`EGP`) in the verified callback match the original order record in your database.
5. **Secrets Hygiene**: Keep Paymob `secret_key` / `hmac_secret` and Fawry `secureKey` in server environment variables only; never log raw card PAN/CVV or secrets.

---

## Verified Official Documentation Links

### Paymob
- Paymob Developer Portal & Docs: https://developers.paymob.com/paymob-docs
- Intention API Overview: https://developers.paymob.com/paymob-docs/developers/intention-apis/overview
- Create Intention API (`POST /v1/intention/`): https://developers.paymob.com/paymob-docs/intention-apis/create-intention
- Checkout Experiences (Unified Checkout vs. Pixel): https://developers.paymob.com/paymob-docs/developers/checkout-experiences/overview
- Affordability Widget: https://developers.paymob.com/paymob-docs/developers/checkout-experiences/affordability-widget
- Webhooks (Callbacks) & HMAC Overview: https://developers.paymob.com/paymob-docs/developers/webhook-callbacks-and-hmac/overview
- HMAC Transaction Callback (SHA-512): https://developers.paymob.com/paymob-docs/developers/webhook-callbacks-and-hmac/hmac/hmac-transaction-callback
- HMAC Card Token Callback: https://developers.paymob.com/paymob-docs/developers/webhook-callbacks-and-hmac/hmac/hmac-for-card-tokens
- Subscription Callback & HMAC: https://developers.paymob.com/paymob-docs/developers/subscription/hmac-calculation-for-subscription-callback
- Payment Methods Overview & Kiosk [EGY]: https://developers.paymob.com/paymob-docs/payments-and-features/payment-methods and https://developers.paymob.com/paymob-docs/payments-and-features/payment-methods/kiosk-egy

### FawryPay
- FawryPay Signature Tool: https://developers.fawrystaging.com/fawrypay/signatureTool
- Pay Using Card (3DS Server-Side API): https://developers.fawrystaging.com/fawrypay/serverSideApis/payUsingCard
- myFawry App Payment (Deep Link & QR): https://developers.fawrystaging.com/fawrypay/serverSideApis/myFawryPayment
- MyFawry Taqseet (Yellow Card Installments): https://developers.fawrystaging.com/fawrypay/serverSideApis/myFawryTaqseetPayment
- Express Checkout Migration & Plugin Reference: https://developers.fawrystaging.com/fawrypay/expressCheckout/migrateFromLegacy
- Payment Notifications & Status Overview: https://developers.fawrystaging.com/fawrypay/checkingPaymentStatus/getPaymentNotification
- Card Tokenization: https://developers.fawrystaging.com/fawrypay/addOnFeatures/cardTokenization
