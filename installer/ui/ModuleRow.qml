import QtQuick
import QtQuick.Layouts

SettingRow {
    id: root
    property var app
    property var mod: ({})

    label: mod.label
    hint: mod.desc + (!mod.available && mod.input !== "" ? (mod.desc !== "" ? " · " : "") + "requiere el input «" + mod.input + "» en flake.nix" : "")

    Badge { visible: root.mod.changed; text: "pendiente"; tone: "warn" }
    Badge { visible: !root.mod.available; text: "no disponible"; tone: "err" }
    Icon {
        visible: root.mod.locked
        Layout.preferredWidth: 16
        Layout.preferredHeight: 16
        name: "lock"
        color: Pal.textFaint
    }
    Toggle {
        visible: !root.mod.locked
        enabled: root.mod.available || root.mod.on
        opacity: enabled ? 1 : 0.4
        checked: root.mod.on
        onToggled: value => root.app.setModule(root.mod.id, value)
    }
}
