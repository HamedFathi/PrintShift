# Changelog

Versions follow Semantic Versioning. Release tags use a `v` prefix; `VERSION` does not.

## [1.0.2] - 2026-12-21

### Fixed

- A keyboard app started after PrintShift (for example one that also uses Right Alt) no longer takes keys from it permanently: turning shortcuts on again, or **Reset keyboard hook** in the tray menu, reinstalls PrintShift's keyboard hook so it sees keys first again.

## [1.0.1] - 2026-12-11

### Added

- Opt-in **Run as administrator** setting so shortcuts also work while an elevated app is in the foreground.

### Fixed

- On AltGr keyboard layouts, holding Right Alt no longer records or matches as `LCtrl+RAlt`; the synthetic Left Ctrl that Windows adds is ignored and follows its Right Alt.
- A key that cancels a pending multi-step sequence can now start its own shortcut instead of being replayed.
- Holding Shift with a keypad key while Num Lock is on no longer leaves Shift stuck and blocks every shortcut.
- A replayed Pause key is no longer delivered as Num Lock.
- Partial output failure releases keys in reverse order, so Alt/Win/Shift/Ctrl+Print Screen never degrades to a plain capture.
- Recording LShift+RShift (or both Ctrl keys) with generic modifiers, and keys reporting virtual key 0xFF, now produces shortcuts that save and fire.
- Overlap detection rejects more shortcut pairs that could match the same keys.
- Starting PrintShift while an elevated copy runs now opens that copy instead of showing an error.
- Release checksum files use LF line endings, and version validation accepts ASCII digits only.

## [1.0.0] - 2026-11-22

### Added

- Native Windows Print Screen remapping with single keys, chords, and multi-step sequences.
- Five output combinations: plain Print Screen, Alt, Win, Shift, and Ctrl, with the original saved output IDs preserved.
- Physical scan/extended-code bindings and a key inspector for OEM/international keys.
- Distinct left/right modifiers, main/keypad Enter, and keypad/navigation identities.
- Shared-modifier recording, independent mappings, tray controls, and sign-in startup.
- Named-key recording by default, with physical-position recording available as an opt-in and explicit saved preferences preserved.
- Dedicated multi-resolution application icon and English-only project documentation.
- Two-state On/Off control of the current user's Windows Print Screen capture preference, initialized from the explicit preference or known Windows default, with read-back verification and external-change refresh.
- CMake builds and single-source versioned resources.
- Windows MSVC Debug/Release CI and Linux GCC/Clang sanitizer tests.
- Isolated Windows registry integration tests for the capture setting.
- Verified source/portable packages, SHA-256 manifests, and tag-triggered GitHub releases.

### Known limitations

- Hardware/firmware-only and non-keyboard HID controls are outside the keyboard-hook path.
- Injected output differs from hardware input and follows Windows privilege restrictions.
- Target-desktop physical keyboard, screenshot, tray, and startup acceptance remains required.
