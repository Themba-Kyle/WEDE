# Changelog

All notable changes to this project will be documented in this file.

The format is based on Keep a Changelog and follows semantic versioning where practical.

## [Unreleased]
- Minor tweaks and documentation updates.

## [2025-10-20] - 0.1.1
### Added
- Responsive utilities and media queries for small phones, tablets, and small desktops.
- `.responsive-img` utility and updates to image markup (removed hard-coded width/height where found).
- Navigation updated to a flexible `.nav-links` layout and an accessible off-canvas hamburger for small screens.
- Site-wide JavaScript enhancements (`javascript/app.js`):
	- Theme toggle (light/dark) with preference persistence via localStorage
	- Smooth scrolling for in-page anchors
	- Cookie consent banner (simple, non-intrusive)
	- Gallery filter input injection for quick filtering by alt text or filename
	- Enhanced gallery lightbox with keyboard navigation, preloading, and focus-trap
	- Back-to-top button and basic form validation
- Events grid and additional event rows added to `events.html` and `tables.html`.
- Helper scripts added to the project root:
	- `run-audit.ps1` — helper to start a static server and run Lighthouse CLI (if installed)
	- `image-resize.ps1` — batch image resizing using ImageMagick (generates -480/-800/-1200 variants)

### Fixed
- Fixed broken/incorrect gallery src/srcset usage and added lazy-loading to gallery images.

*** End of changelog
