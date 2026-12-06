# Meeting Attendance Dashboard

A privacy-conscious, offline-first Progressive Web App (PWA) for recording attendance at meetings and member gatherings. The dashboard is designed for use on desktop and mobile browsers, including Samsung devices running Brave.

For step-by-step instructions, see the [Vietnamese End-User Guide](USER_GUIDE.md) or the dedicated [Mobile Phone Guide](MOBILE_USER_GUIDE.md).

## Overview

The application allows an organizer to manage a member roster, record attendance, scan QR codes, review attendance statistics, and export reports. It stores operational data locally in the browser so that attendance can continue without an internet connection.

The local/Webdev working copy may contain the real internal roster. The GitHub snapshot is generated separately through an anonymization workflow and uses stable labels such as `TV-001`, `TV-002`, and so on instead of real names.

## Main features

- Offline-first attendance recording with browser-local storage.
- Meeting-oriented attendance workflow rather than classroom roll call.
- QR-code scanning so members can identify themselves without manual selection.
- Manual attendance controls for organizers.
- Roster management for adding, editing, and removing members.
- Local Admin UI for managing the roster and importing/exporting backups.
- Sorting and filtering by member code or display name.
- Attendance statistics and charts.
- Export of attendance reports to Excel-compatible files and PDF.
- JSON backup and restore for moving data between devices.
- PWA installation and offline caching on supported mobile browsers.
- Service-worker versioning and a manual “Check for updates” flow.
- Version notification through `version.json`.
- GitHub Actions workflow that anonymizes the build input and audits the Git history before deployment.

## Technology

This is a static client-side application built with:

- HTML
- CSS
- Vanilla JavaScript
- Web Storage APIs
- Service Worker and Web App Manifest APIs
- Browser QR and file APIs
- GitHub Actions for privacy-safe static deployment

There is no application server or database in this repository. Attendance records and locally edited roster data remain in the browser unless the user explicitly exports a backup.

## Project structure

```text
.
├── index.html                              # Application shell and UI
├── app.js                                  # Attendance, roster, QR, reports, and backup logic
├── styles.css                              # Responsive styling
├── logo.svg                                # Application logo
├── manifest.webmanifest                    # PWA manifest
├── service-worker.js                        # Offline cache and update handling
├── SECURITY.md                              # Security and privacy policy
├── manus-routes.json                        # Web project route configuration
├── version.json                             # Runtime version notification data
├── scripts/
│   ├── audit-git-history-privacy.sh        # Detect names/emails/secrets in Git history
│   ├── install-pre-push-hook.sh             # Install the local GitHub push protection hook
│   └── push-github-anonymized.sh            # Create and push an anonymized snapshot
└── .github/workflows/
    └── deploy-pages.yml                     # Privacy audit and GitHub Pages workflow
```

## Local development

The project is a static site and does not require a package manager or backend server. From the project directory, start any local static HTTP server, for example:

```bash
python3 -m http.server 8000
```

Then open:

```text
http://localhost:8000
```

A local HTTP server is recommended instead of opening `index.html` directly because service workers, QR scanning, and some browser APIs require a secure or localhost origin.

## Privacy-safe GitHub publishing

Do not push the local/Webdev branch directly to GitHub because the local working tree may contain the internal roster.

Use the anonymization script instead:

```bash
./scripts/push-github-anonymized.sh
```

The script:

1. Requires a clean local working tree.
2. Creates a temporary repository from the selected Git revision.
3. Replaces roster names with stable `TV-###` labels while preserving member IDs.
4. Validates JavaScript and manifest files.
5. Checks that original names are not left in the snapshot.
6. Creates a single history-free snapshot.
7. Force-pushes only that sanitized snapshot to the configured GitHub remote.

For CI builds, use dry-run mode so no remote is needed:

```bash
./scripts/push-github-anonymized.sh \
  --dry-run \
  --output-dir sanitized
```

The GitHub Actions workflow builds only from `sanitized/`; it does not force-push back to the repository.

## Git history privacy audit

The audit script checks reachable Git history for sensitive names, email addresses, private-key markers, and common token formats. It never prints matched secret values.

Exact-name audit using a private local names file:

```bash
./scripts/audit-git-history-privacy.sh \
  --names-file /path/to/private-names.csv
```

Regex-based audit without putting real names in a public repository:

```bash
./scripts/audit-git-history-privacy.sh \
  --pattern 'Nguyễn[[:space:]]+[[:upper:]][^,;]{1,60}' \
  --allow-email '^([^@]+@users\.noreply\.github\.com|noreply@github\.com|noreply@anthropic\.com)$'
```

The script exits with status `1` when it finds a possible match, allowing GitHub Actions to block a build or deployment.

## Local pre-push protection

Install the local-only hook once:

```bash
./scripts/install-pre-push-hook.sh
```

The hook blocks direct pushes to GitHub from the working tree and allows pushes to the Webdev remote. Use the anonymization script for GitHub publishing instead:

```bash
./scripts/push-github-anonymized.sh
```

The hook is stored under `.git/hooks/` and is intentionally not committed to the repository. A user can bypass it with `git push --no-verify`, but doing so can expose the internal roster and should be avoided.

## Offline data and backup

Attendance and locally edited roster data are browser-local. Before clearing browser storage, uninstalling the PWA, or changing devices:

1. Open the Admin panel.
2. Export a JSON backup.
3. Store the backup in a private location.
4. Import the backup on the target device when needed.

Do not upload backups containing real member names to a public repository, issue, pull request, or public file host.

## Security limitations

The Admin feature is a client-side convenience lock for local device use. The password is stored as a salted PBKDF2-SHA-256 hash in browser `localStorage` (older SHA-256 hashes are upgraded on the next successful login); it is not server-side authentication. Anyone who can modify the loaded JavaScript or browser storage can bypass it.

Hardening in place: all member names/statuses are HTML-escaped before rendering, imported backups are strictly validated and sanitized (size, roster length, status values, date keys), CSV exports neutralize spreadsheet formulas, a Content-Security-Policy blocks inline/remote scripts, and the page is marked `noindex`. See [SECURITY.md](SECURITY.md).

Do not use this static application as a server-side access-control system for confidential records. A stronger deployment would require a backend with server-side authentication, authorization, secure sessions, encrypted transport, and protected database storage.

## Deployment

The repository contains a GitHub Pages workflow that:

1. Checks out the repository.
2. Creates an anonymized snapshot.
3. Audits Git history for names and emails.
4. Builds `dist/` from the sanitized snapshot.
5. Uploads and deploys the Pages artifact.

GitHub Pages must be enabled for the repository and supported by the repository's GitHub plan. If Pages is unavailable for a private repository, the privacy audit and static build steps can still be run successfully, but the Pages deployment step will fail until Pages access is enabled.

## Contributing

Contributions are welcome, especially improvements to offline reliability, mobile usability, accessibility, reporting, QR scanning, privacy checks, and documentation.

### Development workflow

1. Create a feature branch from `main`.
2. Keep real member data out of commits, issues, pull requests, screenshots, and test fixtures.
3. Use anonymized IDs such as `TV-001` in examples and automated tests.
4. Run syntax and privacy checks before opening a pull request:

   ```bash
   bash -n scripts/*.sh
   node --check app.js
   node --check service-worker.js
   ./scripts/audit-git-history-privacy.sh \
     --pattern 'Nguyễn[[:space:]]+[[:upper:]][^,;]{1,60}' \
     --allow-email '^([^@]+@users\.noreply\.github\.com|noreply@github\.com|noreply@anthropic\.com)$'
   ```

5. Test offline behavior, service-worker updates, QR scanning, backup/restore, and report export when the change affects those areas.
6. Open a pull request with a concise description, testing notes, and screenshots using anonymized or synthetic data only.

### Privacy rules for contributors

- Never commit real names, phone numbers, email addresses, attendance exports, backups, screenshots, or private QR data.
- Do not push the local/Webdev branch directly to GitHub. Use `./scripts/push-github-anonymized.sh`.
- Do not add API keys, passwords, access tokens, private keys, or credentials to source files or GitHub Actions logs.
- Do not bypass the local privacy hook with `git push --no-verify` unless the destination and content have been independently checked.
- If a secret or personal data is accidentally committed, stop distribution, revoke or rotate the secret, and report the incident before rewriting history.

### Pull request expectations

Pull requests should explain the user-facing change, identify affected files, include validation steps, and preserve the offline-first behavior. Changes to data handling, authentication, backups, or deployment must include a short privacy and security impact note.

## License

This project is licensed under the [MIT License](LICENSE). The license permits use, copying, modification, merging, publishing, distribution, sublicensing, and selling copies of the software, subject to the license conditions.
