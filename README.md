# DREAM HOUSE — Responsive Real Estate Website

## Visual direction
The website uses a warm ivory / coral / deep-ink visual identity, with an editorial property showcase, large image presentation, soft surfaces, and responsive layouts. Property brochures and client PDFs use the same fixed brand palette so colors remain consistent across exports.

## Publish on GitHub Pages
1. Download and extract the ZIP.
2. Upload **all files** to the root of the GitHub Pages repository.
3. Keep `index.html`, `styles.css`, `app.js`, `pdf-engine.js`, `imported-data.js`, and `dream-house-villa-banner.jpg` together in the same folder.
4. Enable GitHub Pages for the repository.
5. Open the published site and test it on the devices/browsers you intend to use.

## Included features
- Responsive property showcase with animated presentation and carousel controls.
- Dashboard, property inventory, search, filters, clients, reports, and property selection.
- Add, edit, and delete property records.
- Property fields for apartments, buildings/towers, and land, including additional investment/construction details.
- Upload and preview a property photo and a separate sketch/floor-plan image.
- Property PDF brochures with image/sketch areas, price, size, type, purpose, location, owner/contact, category-specific specifications, and the full description.
- Long property records continue across additional A4 pages instead of silently dropping structured fields.
- Client report PDF export.
- Existing imported catalogue and existing local-storage key (`fayoum-estate-v2`) retained.

## Important production limitations
This package is a browser-based, local-data version:
- Records and uploaded images are stored in the browser's `localStorage`. They do **not** automatically sync between devices or browsers.
- The current login is a demo-only client-side check (`admin` / `112203`). It is not secure authentication and must not be treated as a production security boundary.
- Separate employee accounts and server-enforced roles/permissions are **not implemented** in this package. A real multi-user deployment requires a configured backend/authentication service and database policies.
- Browser storage is finite. Many large photos may exceed the device's storage quota; use compressed images and keep backups.
- Existing data in the same browser is preserved via the current storage key. Back up the browser's data before replacing a live deployment.

## PDF notes
- Export one or more selected properties, all properties, or client reports from the Reports section.
- Every property receives a brochure sequence; records with more than 12 structured fields continue on additional A4 pages.
- Uploaded photos and sketches are embedded when available.
- The browser uses the Cairo font for Arabic rendering; an internet connection on first load helps load the web font.

## Validation
- JavaScript syntax checks passed for `app.js`, `pdf-engine.js`, and `imported-data.js`.
- HTML duplicate-ID check passed.
- ZIP integrity check passed.
- A complete live test of the deployed GitHub Pages URL, device-specific browser storage, and PDF share/download behavior still requires testing in the actual target browser/device.
