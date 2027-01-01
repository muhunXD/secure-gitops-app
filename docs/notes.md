## Phase 1
- Built: a FastAPI app with 4 routes, 4 tests, and a non-root container
- Decision and why: locked requirements with hashes, so every build installs the same packages
- Problem and how I fixed it: the container stopped at once because the image had no app code. The build output had no COPY step, so I corrected the Dockerfile and rebuilt.
- Proof (link or file): Dockerfile, tests/test_main.py


## Phase 2
- Built: a Makefile that runs Gitleaks, Semgrep and Trivy with short commands
- Decision and why: CI runs the same commands as my laptop, so a failure is easy to reproduce
- Problem and how I fixed it: after I deleted a leaked key, Gitleaks still failed, because the key was still in Git history. A real key must be revoked, not only deleted.
- What I learned:
  - trivy fs reads only requirements.txt. trivy image looks inside the finished image, including the Debian packages.
  - Passing every scan doesn't mean the app is secure. Scanners miss logic mistakes and unknown vulnerabilities.
- Proof (link or file): Makefile


## Phase 3
- Built: a PR pipeline with 4 required checks (test, secrets, code, trivy)
- Decision and why: the checks are required on main, so a failed or missing check blocks the merge
- Problem and how I fixed it: I overwrote ci.yml by mistake, so no checks ran, but the merge button was still green. I restored the file and made the checks required.
- Proof (link or file):
  - Leaked key blocked by Gitleaks: https://github.com/muhunXD/secure-gitops-app/pull/3
  - Unsafe code blocked by Semgrep: https://github.com/muhunXD/secure-gitops-app/pull/4
  - Vulnerable package blocked by Trivy: https://github.com/muhunXD/secure-gitops-app/pull/5
  - Root container blocked by Trivy: https://github.com/muhunXD/secure-gitops-app/pull/6
  - Screenshots: evidence/01 to 05
