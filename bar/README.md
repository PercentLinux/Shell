# PercentShell Bar Style System

## Goal

The bar is a host-managed extension point. Each visual model is an independent
style implementation loaded by the engine. Styles share platform services and
design tokens, but do not depend on one another.

## Boundaries

- **BarEngine** owns style selection, activation, screen targeting and lifetime.
- **BarRegistry** owns style metadata and resolves an installed style ID to its entry.
- **BarContext** is the dependency boundary injected into a style.
- **Style implementation** owns its layout, visual states, animations and style-specific UI.
- **Shared services** own all system integration (Hyprland, audio, network, battery, tray, notifications).
- **Style settings** are namespaced by style ID; global bar settings remain engine-owned.

A style must not create duplicate system services, read arbitrary system state,
or modify another style's settings.

## Directory contract

```
bar/
├── api/
│   ├── BarStyle.qml
│   ├── BarContext.qml
│   └── BarMetadata.qml
├── engine/
│   ├── BarEngine.qml
│   ├── BarHost.qml
│   └── BarRegistry.qml
├── styles/
│   ├── island/
│   │   ├── metadata.qml
│   │   ├── Island.qml
│   │   ├── Settings.qml
│   │   ├── components/
│   │   └── modules/
│   ├── orpheus/
│   └── qsbar/
└── shared/
    ├── components/
    ├── animations/
    └── modules/
```

## Lifecycle

1. The engine reads the selected style ID from configuration.
2. The registry resolves its metadata and entry component.
3. The engine creates one host per target screen and injects a BarContext.
4. The selected style becomes active; inactive styles are not instantiated.
5. On style change, the old instance is deactivated and released before the new
   instance is activated.
6. Style settings persist under a style-specific namespace.

## Compatibility rules

- A style ID is stable once released.
- Metadata declares an explicit style API version.
- The engine rejects unsupported API versions instead of silently loading them.
- Optional capabilities must be feature-detected; styles cannot assume every
  service exists.
- Style-specific settings must have defaults and tolerate missing keys so
  configuration can evolve without breaking existing installations.
- The engine must never import a concrete style directly. It resolves styles
  through registry metadata.

## First implementation

Island is the first style and the reference implementation of this contract.
Orpheus and QS Bar will be separate implementations of the same API. Their
layouts and interactions must not leak into the engine.

## Current implementation status

This commit establishes the public QML contracts and architecture boundary.
The runtime registry/engine and Island UI are subsequent steps; they must be
integrated against the repository's Quickshell version and verified with the
existing headless smoke workflow before being marked complete.
