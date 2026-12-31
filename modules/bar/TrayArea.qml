import QtQuick
import Quickshell
import qs.core
import qs.components
import qs.services

// System tray icons. Left click activates, right click opens the menu,
// middle click is the secondary action, scrolling is passed to the app.
Row {
    id: root

    visible: Config.barShowTray && Tray.count > 0
    spacing: Tokens.spacingXs

    Repeater {
        model: Tray.items

        delegate: Button {
            id: item

            required property var modelData

            padding: Tokens.spacingXs

            function openMenu(): void {
                const pos = item.mapToItem(null, 0, item.height);
                modelData.display(QsWindow.window, pos.x, pos.y + Tokens.spacingXs);
            }

            onClicked: button => {
                if (button === Qt.LeftButton) {
                    if (modelData.onlyMenu)
                        openMenu();
                    else
                        modelData.activate();
                } else if (button === Qt.MiddleButton) {
                    modelData.secondaryActivate();
                } else if (modelData.hasMenu) {
                    openMenu();
                } else {
                    modelData.secondaryActivate();
                }
            }
            onScrolled: delta => modelData.scroll(delta, false)

            Image {
                width: Tokens.iconMd
                height: Tokens.iconMd
                sourceSize.width: Tokens.iconMd
                sourceSize.height: Tokens.iconMd
                source: item.modelData.icon
                fillMode: Image.PreserveAspectFit
            }
        }
    }
}
