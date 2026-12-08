import QtQuick

Canvas {
    id: root
    property string name: ""
    property color color: Pal.textDim
    property real weight: 1.8

    implicitWidth: 20
    implicitHeight: 20

    readonly property var shapes: ({
        search: ctx => {
            ctx.beginPath()
            ctx.arc(10.5, 10.5, 6.5, 0, Math.PI * 2)
            ctx.moveTo(15.5, 15.5)
            ctx.lineTo(20.5, 20.5)
            ctx.stroke()
        },
        grid: ctx => {
            ctx.beginPath()
            ctx.roundedRect(4, 4, 6.5, 6.5, 1.5, 1.5)
            ctx.roundedRect(13.5, 4, 6.5, 6.5, 1.5, 1.5)
            ctx.roundedRect(4, 13.5, 6.5, 6.5, 1.5, 1.5)
            ctx.roundedRect(13.5, 13.5, 6.5, 6.5, 1.5, 1.5)
            ctx.stroke()
        },
        check: ctx => {
            ctx.beginPath()
            ctx.arc(12, 12, 9, 0, Math.PI * 2)
            ctx.moveTo(8, 12.5)
            ctx.lineTo(11, 15.5)
            ctx.lineTo(16, 9.5)
            ctx.stroke()
        },
        code: ctx => {
            ctx.beginPath()
            ctx.moveTo(8, 7)
            ctx.lineTo(3, 12)
            ctx.lineTo(8, 17)
            ctx.moveTo(16, 7)
            ctx.lineTo(21, 12)
            ctx.lineTo(16, 17)
            ctx.moveTo(13.5, 5.5)
            ctx.lineTo(10.5, 18.5)
            ctx.stroke()
        },
        sliders: ctx => {
            const rows = [[6, 15], [12, 9], [18, 16]]
            ctx.beginPath()
            for (const r of rows) {
                ctx.moveTo(4, r[0])
                ctx.lineTo(r[1] - 3, r[0])
                ctx.moveTo(r[1] + 3, r[0])
                ctx.lineTo(20, r[0])
                ctx.moveTo(r[1] + 2.5, r[0])
                ctx.arc(r[1], r[0], 2.5, 0, Math.PI * 2)
            }
            ctx.stroke()
        },
        lock: ctx => {
            ctx.beginPath()
            ctx.roundedRect(5, 11, 14, 9, 2, 2)
            ctx.moveTo(8, 11)
            ctx.lineTo(8, 8)
            ctx.arc(12, 8, 4, Math.PI, 0)
            ctx.lineTo(16, 11)
            ctx.stroke()
        },
        chevron: ctx => {
            ctx.beginPath()
            ctx.moveTo(6, 9)
            ctx.lineTo(12, 15)
            ctx.lineTo(18, 9)
            ctx.stroke()
        },
        folder: ctx => {
            ctx.beginPath()
            ctx.moveTo(3, 7)
            ctx.lineTo(9, 7)
            ctx.lineTo(11, 9)
            ctx.lineTo(21, 9)
            ctx.lineTo(21, 19)
            ctx.lineTo(3, 19)
            ctx.closePath()
            ctx.stroke()
        },
        keyboard: ctx => {
            ctx.beginPath()
            ctx.roundedRect(2, 6, 20, 12, 2, 2)
            ctx.moveTo(6, 10)
            ctx.lineTo(7, 10)
            ctx.moveTo(10, 10)
            ctx.lineTo(11, 10)
            ctx.moveTo(14, 10)
            ctx.lineTo(15, 10)
            ctx.moveTo(18, 10)
            ctx.lineTo(19, 10)
            ctx.moveTo(7, 14)
            ctx.lineTo(17, 14)
            ctx.stroke()
        }
    })

    onNameChanged: requestPaint()
    onColorChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d")
        ctx.reset()
        const k = Math.min(width, height) / 24
        ctx.scale(k, k)
        ctx.strokeStyle = root.color
        ctx.lineWidth = root.weight
        ctx.lineCap = "round"
        ctx.lineJoin = "round"
        const draw = root.shapes[root.name]
        if (draw) draw(ctx)
    }
}
