# Island

First reference implementation of the PercentShell Bar Style API.

Planned internal boundaries:

- `Island.qml`: style root and presentation.
- `Layout.qml`: compact/expanded composition.
- `StateController.qml`: collapsed, expanded, and transient states.
- `Settings.qml`: defaults and validation for Island-only preferences.
- `modules/`: optional clock, media, workspace and status modules.
- `components/`: Island-specific visual primitives.

Island must consume shared services through BarContext. It must not create
independent audio/network/battery/Hyprland service instances.

No runtime entry is registered until the engine lifecycle and API-version
validation are implemented.
