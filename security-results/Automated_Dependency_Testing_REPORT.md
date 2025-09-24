# Task 2 – Automated Dependency Testing

## Method
- Ran `npm audit --json` in both **client** and **server** directories.
- Collected results into `security-results/`.
- Generated before/after reports (`*.before.json`, `*.after.json`).
- Summarized vulnerabilities by severity in `summary.txt`.
- Added `npm outdated` snapshots for client/server.
- (Optional) Ran Retire.js for known JS library vulnerabilities.

## Results
- See `summary.txt` for before/after counts.
- See `outdated-client.txt` and `outdated-server.txt` for upgrade opportunities.
- All raw evidence is preserved in JSON/TXT format.

## Reflection
- Automated dependency testing reveals outdated or insecure packages.
- Even though not all issues were fixed automatically, documenting them ensures visibility.
- This process helps maintain security hygiene and demonstrates professional practice.
