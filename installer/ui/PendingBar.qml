import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    property var app

    visible: app.pending.length > 0
    Layout.fillWidth: true
    Layout.preferredHeight: 56
    radius: Pal.rLg
    color: Pal.card
    border.color: Pal.border

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 18
        anchors.rightMargin: 12
        spacing: 12

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            Text {
                text: root.app.pending.length + (root.app.pending.length === 1 ? " cambio pendiente" : " cambios pendientes")
                color: Pal.text
                font.pixelSize: Pal.fs(13)
                font.bold: true
            }
            Text { text: "Nada se aplica hasta que lo confirmes."; color: Pal.textFaint; font.pixelSize: Pal.fs(11) }
        }
        Btn { kind: "primary"; label: "Revisar y aplicar"; onClicked: root.app.tab = 2 }
    }
}
