## Phase 1
- Built: a FastAPI app with 4 routes, 4 tests, and a non-root container
- Decision and why: locked requirements with hashes, so every build installs the same packages
- Problem and how I fixed it: the container stopped at once because the image had no app code. The build output had no COPY step, so I corrected the Dockerfile and rebuilt.
- Proof (link or file): Dockerfile, tests/test_main.py

