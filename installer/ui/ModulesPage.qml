import QtQuick
import QtQuick.Layouts

Item {
    id: root
    property var app
    property string query: ""
    property var openMap: ({})

    readonly property var groupOrder: ["core", "ooze", "desktop", "apps", "development", "gaming", "services", "virtualization", "hardware"]
    readonly property var groupInfo: ({
        core: { label: "Sistema base", icon: "lock", mono: "" },
        ooze: { label: "Ooze", icon: "", mono: "O" },
        desktop: { label: "Escritorio", icon: "", mono: "E" },
        apps: { label: "Aplicaciones", icon: "", mono: "A" },
        development: { label: "Desarrollo", icon: "", mono: "D" },
        gaming: { label: "Juegos", icon: "", mono: "J" },
        services: { label: "Servicios", icon: "", mono: "S" },
        virtualization: { label: "Virtualización", icon: "", mono: "V" },
        hardware: { label: "Hardware", icon: "", mono: "H" },
        otros: { label: "Otros", icon: "", mono: "·" }
    })
    readonly property var gpuOptions: [
        { id: "nvidia", label: "NVIDIA" },
        { id: "amd", label: "AMD" },
        { id: "none", label: "Ninguna" }
    ]
    readonly property var modeOptions: [
        { id: "switch", label: "Aplicar ahora" },
        { id: "boot", label: "Al arrancar" },
        { id: "test", label: "Probar" }
    ]

    readonly property bool searching: query.trim() !== ""
    readonly property var sections: buildSections(app.modules, query)
    readonly property bool allOpen: sections.length > 0 && sections.every(s => openMap[s.id] === true)
    readonly property int totalCount: (app.modules ?? []).length
    readonly property int activeCount: (app.modules ?? []).filter(m => m.on).length
    readonly property bool versionOk: /^\d{2}\.(05|11)$/.test(newVersion.text.trim())
    readonly property bool versionNew: versionOk && newVersion.text.trim() !== root.app.release

    function rank(g) {
        const i = groupOrder.indexOf(g)
        return i < 0 ? (g === "otros" ? 999 : 100) : i
    }

    function buildSections(mods, q) {
        const needle = q.trim().toLowerCase()
        const groups = {}
        for (const m of (mods ?? [])) {
            if (!groups[m.group]) groups[m.group] = []
            groups[m.group].push(m)
        }
        const ids = Object.keys(groups).sort((a, b) => (rank(a) - rank(b)) || (a < b ? -1 : 1))
        const out = []
        for (const id of ids) {
            const all = groups[id]
            const items = needle === "" ? all : all.filter(m => (m.label + " " + m.desc + " " + m.id).toLowerCase().indexOf(needle) >= 0)
            if (items.length === 0) continue
            const info = groupInfo[id] ?? { label: id.charAt(0).toUpperCase() + id.slice(1), icon: "", mono: id.charAt(0).toUpperCase() }
            const free = all.filter(m => !m.locked)
            const freeOn = free.filter(m => m.on).length
            out.push({
                id: id,
                label: info.label,
                icon: info.icon,
                mono: info.mono,
                items: items,
                free: free,
                total: all.length,
                active: all.filter(m => m.on).length,
                state: freeOn === 0 ? "off" : (freeOn === free.length ? "on" : "mix")
            })
        }
        return out
    }

    function setOpen(id, value) {
        const next = Object.assign({}, openMap)
        next[id] = value
        openMap = next
    }

    function toggleAll() {
        const next = {}
        for (const s of sections) next[s.id] = !allOpen
        openMap = next
    }

    function switchSection(s) {
        const turnOn = s.state !== "on"
        const ids = s.free.filter(m => !turnOn || m.available).map(m => m.id)
        root.app.setModules(ids, turnOn)
    }

    Connections {
        target: root.app
        function onReleaseNextChanged() { newVersion.text = root.app.releaseNext }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            Layout.rightMargin: 16
            spacing: 10
            Field {
                Layout.fillWidth: true
                icon: "⌕"
                placeholder: "Buscar módulo, por ejemplo steam"
                onEdited: root.query = text
            }
            Btn {
                visible: !root.searching
                label: root.allOpen ? "Contraer todo" : "Expandir todo"
                onClicked: root.toggleAll()
            }
        }
        Text {
            text: root.totalCount + " módulos detectados · " + root.activeCount + " activos"
            color: Pal.textDim
            font.pixelSize: Pal.fs(12)
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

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
                    spacing: 10

                    Repeater {
                        model: root.sections
                        delegate: Section {
                            id: sec
                            required property var modelData
                            readonly property var info: modelData
                            collapsible: true
                            controlled: true
                            open: root.openMap[info.id] === true
                            forceOpen: root.searching
                            title: info.label
                            subtitle: info.free.length === 0 ? info.total + " módulos · siempre activos" : info.active + " de " + info.total + " activos"
                            icon: info.icon
                            monogram: info.mono
                            badge: info.free.length === 0 ? "Protegido" : ""
                            hasSwitch: info.free.length > 0
                            switchState: info.state
                            onHeaderClicked: root.setOpen(info.id, !sec.shown)
                            onSwitchClicked: root.switchSection(info)

                            Repeater {
                                model: sec.info.items
                                delegate: ModuleRow { required property var modelData; mod: modelData; app: root.app }
                            }
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        Layout.topMargin: 24
                        visible: root.sections.length === 0
                        text: root.totalCount === 0 ? "No hay módulos en este repositorio." : "No hay módulos que coincidan con la búsqueda."
                        color: Pal.textDim
                        font.pixelSize: Pal.fs(12)
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Section {
                        visible: !root.searching
                        collapsible: true
                        icon: "sliders"
                        title: "Avanzado"
                        subtitle: "Tarjeta gráfica y versión de NixOS"

                        SettingRow {
                            label: "Tarjeta gráfica"
                            hint: "Controlador que usa el sistema. Se aplica al reconstruir."
                            Segmented {
                                options: root.gpuOptions
                                value: root.app.gpu
                                onPicked: id => root.app.setGpu(id)
                            }
                        }
                        SettingRow {
                            label: "Versión actual de NixOS"
                            hint: "Canal de nixpkgs en flake.nix. system.stateVersion no se modifica."
                            Badge { text: root.app.release !== "" ? root.app.release : "desconocida"; tone: "accent" }
                        }
                        SettingRow {
                            label: "Nueva versión"
                            hint: root.app.releaseNext !== "" ? "Formato AA.05 o AA.11. Siguiente: " + root.app.releaseNext : "Formato AA.05 o AA.11"
                            Field {
                                id: newVersion
                                Layout.preferredWidth: 130
                                mono: true
                                placeholder: "26.11"
                                onAccepted: if (root.versionNew) upgradeBtn.clicked()
                                Component.onCompleted: text = root.app.releaseNext
                            }
                        }
                        SettingRow {
                            label: "Reconstruir"
                            hint: "Para un cambio de versión suele convenir «Al arrancar»"
                            Segmented {
                                options: root.modeOptions
                                value: root.app.applyMode
                                onPicked: id => root.app.applyMode = id
                            }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Item { Layout.fillWidth: true }
                            Btn {
                                id: upgradeBtn
                                kind: "primary"
                                icon: "⟳"
                                label: "Cambiar a " + newVersion.text.trim() + " y reconstruir"
                                enabled: root.versionNew && !root.app.runner.running
                                onClicked: root.app.upgradeRelease(newVersion.text.trim(), root.app.applyMode)
                            }
                        }
                    }
                    Item { Layout.preferredHeight: 4 }
                }
            }
            VScroll { target: flick; anchors.right: parent.right; anchors.top: parent.top; anchors.bottom: parent.bottom }
        }

        PendingBar { app: root.app }
    }
}
