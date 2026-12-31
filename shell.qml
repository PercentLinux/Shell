//@ pragma UseQApplication

import QtQuick
import Quickshell
import qs.core
import qs.modules.bar

// Entry point. Each module is loaded only if enabled in config.json.
ShellRoot {
    LazyLoader {
        active: Config.moduleEnabled("bar")

        Bar {}
    }
}
