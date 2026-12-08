import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Item {
    id: root
    property var app

    Flickable {
        id: flick
        anchors.fill: parent
        anchors.rightMargin: 16
        clip: true
        contentWidth: width
        contentHeight: col.implicitHeight + 8
        boundsBehavior: Flickable.StopAtBounds

        ColumnLayout {
            id: col
            width: flick.width
            spacing: 14

            // ───────────── Apariencia ─────────────
            Section {
                title: "Apariencia"
                subtitle: "Los cambios se aplican al instante y se recuerdan la próxima vez."

                GridLayout {
                    Layout.fillWidth: true
                    columns: Math.max(2, Math.floor(width / 140))
                    rowSpacing: 8
                    columnSpacing: 8
                    Repeater {
                        model: Pal.themes
                        delegate: Rectangle {
                            id: card
                            required property var modelData
                            readonly property bool sel: Pal.themeId === modelData.id
                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            Layout.preferredHeight: 74
                            radius: Pal.rLg
                            color: modelData.bg
                            border.width: sel || hov.containsMouse ? 2 : 1
                            border.color: sel ? Pal.accent : Pal.border
                            Rectangle { x: 12; y: 14; width: 34; height: 10; radius: 5; color: card.modelData.accent }
                            Text {
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.bottom: parent.bottom
                                anchors.margins: 12
                                elide: Text.ElideRight
                                text: (card.sel ? "✔ " : "") + card.modelData.name
                                color: card.modelData.text
                                font.pixelSize: Pal.fs(12)
                                font.bold: card.sel
                            }
                            MouseArea {
                                id: hov
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: Pal.themeId = card.modelData.id
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 10
                    Text { text: "Color de acento"; color: Pal.text; font.pixelSize: Pal.fs(13) }
                    Flow {
                        Layout.fillWidth: true
                        spacing: 10

                        Rectangle {
                            height: 34
                            width: autoLbl.implicitWidth + 36
                            radius: 17
                            color: Pal.accentCustom === "" ? Pal.accentSoft : Pal.raised
                            border.width: Pal.accentCustom === "" ? 2 : 1
                            border.color: Pal.accentCustom === "" ? Pal.accent : Pal.border
                            Rectangle {
                                anchors.left: parent.left; anchors.leftMargin: 9
                                anchors.verticalCenter: parent.verticalCenter
                                width: 16; height: 16; radius: 8; color: Pal.t.accent
                            }
                            Text { id: autoLbl; anchors.centerIn: parent; anchors.horizontalCenterOffset: 9; text: "De la paleta"; color: Pal.text; font.pixelSize: Pal.fs(12) }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: Pal.accentCustom = "" }
                        }

                        Repeater {
                            model: Pal.accents
                            delegate: Rectangle {
                                required property string modelData
                                readonly property bool sel: Pal.accentCustom.toLowerCase() === modelData
                                readonly property color swatch: modelData
                                readonly property bool light: Pal.lum(swatch) > 0.6
                                width: 34; height: 34; radius: 17
                                color: swatch
                                border.width: sel ? 3 : 0
                                border.color: Pal.text
                                scale: sm.containsMouse ? 1.1 : 1
                                Behavior on scale { NumberAnimation { duration: Pal.animFast } }
                                Text { visible: parent.sel; anchors.centerIn: parent; text: "✔"; color: parent.light ? "#14121a" : "#ffffff"; font.pixelSize: Pal.fs(13); font.bold: true }
                                MouseArea { id: sm; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Pal.accentCustom = modelData }
                            }
                        }
                    }
                }

                SettingRow {
                    label: "Esquinas"
                    hint: "Qué tan redondeados se ven botones, tarjetas y campos."
                    Segmented {
                        value: String(Pal.radiusStyle)
                        options: [{ id: "0", label: "Rectas" }, { id: "1", label: "Suaves" }, { id: "2", label: "Redondas" }]
                        onPicked: id => Pal.radiusStyle = parseInt(id)
                    }
                }
                SettingRow {
                    label: "Tamaño del texto"
                    hint: "Escala toda la tipografía de la interfaz."
                    Segmented {
                        value: String(Pal.fontScale)
                        options: [{ id: "0.9", label: "Pequeño" }, { id: "1", label: "Normal" }, { id: "1.1", label: "Grande" }, { id: "1.25", label: "Enorme" }]
                        onPicked: id => Pal.fontScale = parseFloat(id)
                    }
                }
            }

            // ───────────── Ventana ─────────────
            Section {
                title: "Ventana"

                SettingRow {
                    label: "Opacidad del fondo"
                    hint: "Menos de 100 % deja ver el escritorio (útil con blur en tu compositor)."
                    Range {
                        Layout.preferredWidth: 220
                        from: 0.5; to: 1.0; step: 0.05
                        value: Pal.winOpacity
                        onMoved: v => Pal.winOpacity = v
                    }
                    Text { Layout.preferredWidth: 42; horizontalAlignment: Text.AlignRight; text: Math.round(Pal.winOpacity * 100) + " %"; color: Pal.textDim; font.pixelSize: Pal.fs(12) }
                }
                SettingRow {
                    label: "Animaciones"
                    hint: "Transiciones suaves al pasar el ratón y cambiar de color."
                    Toggle { checked: Pal.animations; onToggled: v => Pal.animations = v }
                }
            }

            // ───────────── Carpeta de configuración ─────────────
            Section {
                collapsible: true
                icon: "folder"
                title: "Carpeta de configuración"
                subtitle: root.app.repo !== "" ? root.app.shortPath(root.app.repo) : "Buscando repositorio"

                Text {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Carpeta de tu flake de NixOS. Debe contener flake.nix y configuration.nix (también sirve una subcarpeta)."
                    color: Pal.textDim
                    font.pixelSize: Pal.fs(11)
                }

                Connections {
                    target: root.app
                    function onRepoChanged() { pathField.text = root.app.shortPath(root.app.repo) }
                }

                Field {
                    id: pathField
                    Layout.fillWidth: true
                    icon: "📁"
                    mono: true
                    placeholder: "~/nix-home"
                    Component.onCompleted: text = root.app.repo !== "" ? root.app.shortPath(root.app.repo) : ""
                    onAccepted: root.app.setRepo(pathField.text)
                }
                Flow {
                    Layout.fillWidth: true
                    spacing: 8
                    Btn { label: "Usar esta carpeta"; kind: "primary"; enabled: pathField.text.trim() !== "" && !root.app.runner.running; onClicked: root.app.setRepo(pathField.text) }
                    Btn { label: "Elegir…"; enabled: !picker.running; onClicked: picker.running = true }
                    Btn { label: "Automática"; enabled: !root.app.runner.running; onClicked: root.app.setRepo("") }
                }
                Text {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Los cambios pendientes se guardan dentro de cada carpeta: si cambias de carpeta con cambios sin aplicar, seguirán allí al volver."
                    color: Pal.textFaint
                    font.pixelSize: Pal.fs(11)
                }

                Process {
                    id: picker
                    command: ["sh", "-c",
                        'if command -v zenity >/dev/null 2>&1; then zenity --file-selection --directory --title="Carpeta de configuración"; ' +
                        'elif command -v kdialog >/dev/null 2>&1; then kdialog --getexistingdirectory "$HOME"; ' +
                        'else exit 127; fi']
                    stdout: StdioCollector {
                        onStreamFinished: {
                            const p = text.trim()
                            if (p !== "") { pathField.text = p; root.app.setRepo(p) }
                        }
                    }
                    onExited: (code, status) => { if (code === 127) root.app.toast("Para elegir con ventana instala zenity o kdialog, o escribe la ruta.", false) }
                }
            }

            // ───────────── Atajo ─────────────
            Section {
                collapsible: true
                icon: "keyboard"
                title: "Atajo de teclado"
                subtitle: "Abrir y cerrar el instalador con una tecla"

                Text {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Super+Shift+U de ejemplo. toggle.sh abre el instalador y, si ya está abierto, lo cierra y apaga el proceso. Si hay un comando en ejecución no lo cierra."
                    color: Pal.textDim
                    font.pixelSize: Pal.fs(11)
                }

                Repeater {
                    model: [
                        { name: "Hyprland (Lua)", line: "hl.bind(mainMod .. \" + SHIFT + U\", hl.dsp.exec_cmd(\"" + root.app.toggleCmd + "\"))" },
                        { name: "niri", line: "Mod+Shift+U repeat=false { spawn \"" + root.app.toggleCmd + "\"; }" },
                        { name: "MangoWC", line: "bind=SUPER+SHIFT,U,spawn_shell," + root.app.toggleCmd }
                    ]
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: 6
                        RowLayout {
                            Layout.fillWidth: true
                            Badge { text: modelData.name; tone: "accent" }
                            Item { Layout.fillWidth: true }
                            Btn { small: true; label: "Copiar"; onClicked: root.app.copyText(modelData.line, "Línea copiada") }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: 38
                            radius: Pal.rMd
                            color: Pal.termBg
                            border.color: Pal.border
                            clip: true
                            Text {
                                anchors.fill: parent
                                anchors.leftMargin: 12
                                anchors.rightMargin: 12
                                verticalAlignment: Text.AlignVCenter
                                elide: Text.ElideRight
                                text: modelData.line
                                color: Pal.text
                                font.family: Pal.mono
                                font.pixelSize: Pal.fs(12)
                            }
                        }
                    }
                }
            }

            // ───────────── Avanzado ─────────────
            Section {
                collapsible: true
                icon: "sliders"
                title: "Avanzado"
                subtitle: "Fuente monoespaciada y radio de la ventana"

                SettingRow {
                    label: "Fuente monoespaciada"
                    hint: "Para terminal, editor y diff (p. ej. JetBrainsMono Nerd Font, Fira Code)."
                    Field {
                        Layout.preferredWidth: 240
                        mono: true
                        text: Pal.monoFont
                        placeholder: "monospace"
                        onEdited: Pal.monoFont = text
                    }
                }
                SettingRow {
                    label: "Radio de la ventana"
                    hint: "0 deja que el compositor redondee la ventana. Si ves esquinas fantasma, usa el mismo valor que decoration:rounding (Hyprland) o geometry-corner-radius (niri)."
                    Range {
                        Layout.preferredWidth: 220
                        from: 0; to: 32; step: 1
                        value: Pal.winRadius
                        onMoved: v => Pal.winRadius = Math.round(v)
                    }
                    Text { Layout.preferredWidth: 42; horizontalAlignment: Text.AlignRight; text: Pal.winRadius === 0 ? "auto" : Pal.winRadius + " px"; color: Pal.textDim; font.pixelSize: Pal.fs(12) }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.bottomMargin: 8
                Item { Layout.fillWidth: true }
                Btn { small: true; label: "Restablecer ajustes"; kind: "danger"; onClicked: { Pal.resetAll(); root.app.toast("Ajustes restablecidos") } }
            }
        }
    }
    VScroll { target: flick; anchors.right: parent.right; anchors.top: parent.top; anchors.bottom: parent.bottom }
}
