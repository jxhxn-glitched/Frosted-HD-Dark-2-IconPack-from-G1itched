# Changelog

## 2.0.4 — 2026-12-14

Compatibility release. Icons and package name are unchanged.

- Added 18 launcher intent filters, bringing the total to 22 filters across 16 formats: GO, Zero, Atom, TSF, Smart, Sony, Ion, mLauncher, Solo, Lawnchair Legacy, Moto, V, Nine, Turbo, +HOME, OnePlus picker and Projectivy picker. Launchers that look for their own action can now list the pack.
- Enabled icon masking. `iconback_1..3`, `iconmask`, `iconupon` and `scale` are now declared in both `appfilter.xml` copies, so apps without a custom icon get the frosted-glass plate. The 2.0.3 APK shipped the PNGs but never referenced them.
- Added `docs/LAUNCHER-COMPATIBILITY.md`: 110 launchers evaluated, with sources, workarounds and confirmed unsupported cases.
- No permission, icon or package-ID changes.

## 2.0.3 — 2026-12-14

Initial GitHub release.

- 120 frosted-glass icons.
- 311 app and activity mappings.
- Built-in intro and Lawnchair apply instructions.
- No permissions, network access, ads, or analytics.
