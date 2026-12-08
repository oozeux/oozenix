import QtQuick

// Dock
Rectangle {
    id: root
    property var app

    implicitWidth: row.implicitWidth + 16
    implicitHeight: 60
    radius: 30
    color: Pal.panel
    border.color: Pal.border

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Repeater {
            model: [
                { tab: 0, name: "Paquetes" },
                { tab: 1, name: "Módulos" },
                { tab: 3, name: "Editor" },
                { tab: 4, name: "Ajustes" },
                { tab: 2, name: "Aplicar" }
            ]
            delegate: Rectangle {
                id: item
                required property var modelData
                readonly property bool active: root.app.tab === modelData.tab
                readonly property int count: modelData.tab === 2 ? root.app.pending.length : 0
                width: label.implicitWidth + 36
                height: 44
                radius: 22
                color: active ? Pal.accent : count > 0 ? Pal.warn : area.containsMouse ? Pal.hover : "transparent"
                Behavior on color { ColorAnimation { duration: Pal.anim } }

                Text {
                    id: label
                    anchors.centerIn: parent
                    text: item.count > 0 ? "Aplicar " + item.count + (item.count === 1 ? " cambio" : " cambios")
                        : (item.modelData.tab === 2 && root.app.runner.running ? "Aplicando…" : item.modelData.name)
                    color: item.active ? Pal.onAccent : item.count > 0 ? (Pal.lum(Pal.warn) > 0.5 ? "#16161d" : "#ffffff") : Pal.text
                    font.pixelSize: Pal.fs(13)
                    font.bold: item.active || item.count > 0
                }
                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.app.tab = item.modelData.tab
                }
            }
        }
    }
}
