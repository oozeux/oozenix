import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    property string title: ""
    property string subtitle: ""
    property string icon: ""
    property string monogram: ""
    property string badge: ""
    property bool collapsible: false
    property bool controlled: false
    property bool open: !collapsible
    property bool forceOpen: false
    property bool hasSwitch: false
    property string switchState: "off"
    default property alias content: body.data
    signal headerClicked()
    signal switchClicked()

    readonly property bool shown: !collapsible || open || forceOpen
    readonly property bool hasTile: collapsible && (icon !== "" || monogram !== "")
    readonly property int pad: collapsible ? 14 : 20

    Layout.fillWidth: true
    implicitHeight: col.implicitHeight + pad * 2
    radius: Pal.rLg
    color: Pal.card
    border.color: Pal.border

    MouseArea {
        visible: root.collapsible
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: head.height + root.pad * 2
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (!root.controlled) root.open = !root.open
            root.headerClicked()
        }
        Rectangle {
            anchors.fill: parent
            topLeftRadius: Pal.rLg
            topRightRadius: Pal.rLg
            bottomLeftRadius: root.shown ? 0 : Pal.rLg
            bottomRightRadius: root.shown ? 0 : Pal.rLg
            color: parent.containsMouse ? Pal.hover : "transparent"
        }
    }

    ColumnLayout {
        id: col
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: root.pad
        spacing: 14

        RowLayout {
            id: head
            Layout.fillWidth: true
            spacing: 12

            Rectangle {
                visible: root.hasTile
                Layout.preferredWidth: 34
                Layout.preferredHeight: 34
                radius: Pal.rMd
                color: Pal.accentSoft
                Icon {
                    visible: root.icon !== ""
                    anchors.centerIn: parent
                    width: 18
                    height: 18
                    name: root.icon
                    color: Pal.accentText
                }
                Text {
                    visible: root.icon === ""
                    anchors.centerIn: parent
                    text: root.monogram
                    color: Pal.accentText
                    font.pixelSize: Pal.fs(15)
                    font.bold: true
                }
            }
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 3
                Text { text: root.title; color: Pal.text; font.pixelSize: Pal.fs(root.collapsible ? 14 : 15); font.bold: true }
                Text {
                    Layout.fillWidth: true
                    visible: root.subtitle !== ""
                    text: root.subtitle
                    wrapMode: Text.WordWrap
                    color: Pal.textDim
                    font.pixelSize: Pal.fs(11)
                }
            }
            Badge { visible: root.badge !== ""; text: root.badge; tone: "dim" }
            Toggle {
                visible: root.hasSwitch
                checked: root.switchState === "on"
                partial: root.switchState === "mix"
                onToggled: root.switchClicked()
            }
            Icon {
                visible: root.collapsible
                Layout.preferredWidth: 16
                Layout.preferredHeight: 16
                name: "chevron"
                color: Pal.textFaint
                rotation: root.shown ? 180 : 0
                Behavior on rotation { NumberAnimation { duration: Pal.animFast } }
            }
        }

        ColumnLayout {
            id: body
            Layout.fillWidth: true
            Layout.leftMargin: root.hasTile ? 46 : 0
            spacing: 14
            visible: root.shown
        }
    }
}
