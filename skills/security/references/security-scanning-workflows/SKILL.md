---
name: security-scanning-workflows
description: "Official-docs CLI and CI workflows for gitleaks (secrets), osv-scanner and trivy (dependencies/containers/IaC), semgrep (SAST), OWASP ZAP (web DAST), and MobSF (mobile security). Enforces strict authorization rules for active scans."
---

# Security Scanning Workflows (Official Docs Only)

> **AUTHORIZATION & SCOPE RULE (MANDATORY)**
> - **Passive / local static scans** (`gitleaks`, `osv-scanner`, `trivy`, `semgrep`, `MobSF` static analysis, `OWASP ZAP` passive inspection) may be run on local repositories and build artifacts you have access to.
> - **Active scans** (OWASP ZAP active/full scans, MobSF dynamic instrumentation, or any live network probing/fuzzing) MUST **ONLY** be run against applications, staging environments, and targets **you own or have explicit written authorization to test**. Never run active scans against third-party or unauthorized targets.

---

## 1. Secrets Detection — Gitleaks
Official docs: https://github.com/gitleaks/gitleaks & https://github.com/gitleaks/gitleaks-action

- **Scan full Git history in current repo**:
  ```bash
  gitleaks detect --source . --verbose
  ```
- **Scan staged changes before committing (pre-commit)**:
  ```bash
  gitleaks protect --staged --verbose
  ```
- **Scan a directory without Git history**:
  ```bash
  gitleaks detect --no-git --source . --verbose
  ```
- **Notes**:
  - Treat Gitleaks output as sensitive — do not paste leaked secret values into logs or PR comments.
  - Use `.gitleaksignore` or `.gitleaks.toml` allowlists only for verified false positives (never to silence real credentials). If a real secret was committed, **rotate/revoke it immediately**; removing it in a later commit does not erase Git history.

---

## 2. Dependency & Supply-Chain Scanning — OSV-Scanner & Trivy

### 2.1 Google OSV-Scanner
Official docs: https://google.github.io/osv-scanner/usage/ & https://github.com/google/osv-scanner

- **Recursively scan lockfiles, SBOMs, and source directories**:
  ```bash
  osv-scanner scan source -r .
  ```
- **Scan a specific lockfile**:
  ```bash
  osv-scanner scan source --lockfile=package-lock.json
  ```
- **Output SARIF for CI**:
  ```bash
  osv-scanner scan source -r --format=sarif --output=osv.sarif .
  ```

### 2.2 Aqua Trivy
Official docs: https://trivy.dev/docs/latest/ & https://github.com/aquasecurity/trivy

- **Scan local filesystem (vulnerabilities, IaC misconfigurations, and secrets)**:
  ```bash
  trivy fs --scanners vuln,misconfig,secret --severity HIGH,CRITICAL .
  ```
- **Scan a container image**:
  ```bash
  trivy image --severity HIGH,CRITICAL your-image:tag
  ```
- **Generate a CycloneDX SBOM**:
  ```bash
  trivy fs --format cyclonedx --output sbom.cdx.json .
  ```
- **Official Docker image** (no local install required): `aquasec/trivy` (pin to a specific version tag in CI).

---

## 3. Static Application Security Testing (SAST) — Semgrep
Official docs: https://docs.semgrep.dev/cli-reference & https://docs.semgrep.dev/deployment/oss-deployment

- **Run Community Edition default ruleset locally**:
  ```bash
  semgrep scan --config "p/default" .
  ```
- **Run targeted rulesets or local custom rules**:
  ```bash
  semgrep scan --config "p/owasp-top-ten" --config "p/security-audit" .
  semgrep scan --config path/to/custom-rule.yaml .
  ```
- **Output SARIF for CI**:
  ```bash
  semgrep scan --config "p/default" --sarif --output=semgrep.sarif .
  ```
- Also consult `skills/engineering-quality/references/trailofbits/static-analysis/` and `semgrep-rule-creator/` for writing custom Semgrep rules and triaging SARIF output.

---

## 4. Web Dynamic Application Security Testing (DAST) — OWASP ZAP
Official docs:
- Docker User Guide: https://www.zaproxy.org/docs/docker/about/
- Baseline Scan: https://www.zaproxy.org/docs/docker/baseline-scan/
- Full Scan: https://www.zaproxy.org/docs/docker/full-scan/
- Automation Framework: https://www.zaproxy.org/docs/automate/automation-framework/

> **Authorization Required**: Only point ZAP at local dev servers (`http://localhost:...`) or staging/production targets you own or are explicitly authorized to test.

- **Baseline Scan (passive checks + spider — safe starting point for CI/staging)**:
  ```bash
  docker run --rm -v "$(pwd):/zap/wrk/:rw" -t ghcr.io/zaproxy/zaproxy:stable \
    zap-baseline.py -t https://staging.yourdomain.example -r zap-baseline-report.html
  ```
- **Full Scan (includes active attack payloads — ONLY on owned/authorized non-production targets)**:
  ```bash
  docker run --rm -v "$(pwd):/zap/wrk/:rw" -t ghcr.io/zaproxy/zaproxy:stable \
    zap-full-scan.py -t https://staging.yourdomain.example -r zap-full-report.html
  ```
- **Automation Framework** (recommended by ZAP for repeatable authenticated scans):
  ```bash
  docker run --rm -v "$(pwd):/zap/wrk/:rw" -t ghcr.io/zaproxy/zaproxy:stable \
    zap.sh -cmd -autorun /zap/wrk/zap-plan.yaml
  ```

---

## 5. Mobile Security Analysis (Android / iOS) — MobSF
Official docs:
- Main Docs: https://mobsf.github.io/docs/
- Docker Guide: https://github.com/MobSF/docs/blob/master/running_mobsf_docker.md
- REST API Docs: https://mobsf.live/api_docs

> **Authorization Required**: Only analyze APK/AAB/IPA binaries and run dynamic instrumentation on apps you own or have written authorization to test.

- **Run MobSF locally via official Docker image (bind to `127.0.0.1` so it is not exposed on LAN)**:
  ```bash
  docker run -it --rm -p 127.0.0.1:8000:8000 \
    -e MOBSF_API_KEY="REPLACE_WITH_LOCAL_KEY" \
    opensecurity/mobile-security-framework-mobsf:latest
  ```
- **Automated Static Analysis via REST API**:
  1. `POST http://127.0.0.1:8000/api/v1/upload` (`Authorization: <MOBSF_API_KEY>`, multipart `file=@app-release.apk`) -> returns `hash`, `scan_type`, `file_name`.
  2. `POST http://127.0.0.1:8000/api/v1/scan` (`scan_type`, `file_name`, `hash`) -> runs static analyzer.
  3. `POST http://127.0.0.1:8000/api/v1/report_json` (`hash`) -> retrieves JSON report for CI triage.
- Pair MobSF findings with `skills/security/references/masvs-skill/` (OWASP MASVS/MASWE) and `skills/mobile/references/android/security/`.
