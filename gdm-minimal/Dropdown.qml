import QtQuick 2.15
import QtQuick.Controls 2.15

// Boton tipo "pill" que abre un menu flotante con una lista de opciones.
// `items` acepta un ListModel o un modelo de SDDM (sessionModel); cada
// elemento debe tener el rol `name`.
Item {
    id: root

    property alias items: list.model
    property string text: ""
    property bool showCurrent: false
    property int currentIndex: 0
    property string currentText: ""
    property bool upwards: false
    property bool alignRight: false
    property string fontFamily: "Cantarell"
    property color accent: "#78aeed"
    signal activated(int index)

    readonly property string shownText: (showCurrent && currentText !== "") ? currentText : text

    implicitWidth: label.implicitWidth + 40
    implicitHeight: 38
    activeFocusOnTab: true

    Keys.onReturnPressed: popup.open()
    Keys.onSpacePressed: popup.open()

    // Mantiene `currentText` sincronizado con el elemento seleccionado
    Repeater {
        model: root.items
        delegate: Item {
            visible: false
            readonly property bool selected: index === root.currentIndex
            onSelectedChanged: if (selected) root.currentText = model.name
            Component.onCompleted: if (selected) root.currentText = model.name
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: (area.containsMouse || popup.visible) ? "#33ffffff" : "#1affffff"
        border.width: root.activeFocus ? 2 : 0
        border.color: root.accent
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.shownText + "  ▾"
        color: "white"
        font.family: root.fontFamily
        font.pixelSize: 15
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: popup.visible ? popup.close() : popup.open()
    }

    Popup {
        id: popup
        x: root.alignRight ? root.width - width : (root.width - width) / 2
        y: root.upwards ? -height - 8 : root.height + 8
        width: Math.max(root.width, 200)
        padding: 6
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent

        enter: Transition {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 120 }
        }
        exit: Transition {
            NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 90 }
        }

        background: Rectangle {
            radius: 16
            color: "#2b2b30"
            border.width: 1
            border.color: "#22ffffff"
        }

        contentItem: ListView {
            id: list
            implicitHeight: contentHeight
            interactive: false

            delegate: Rectangle {
                width: list.width
                height: 40
                radius: 10
                color: hover.containsMouse ? "#22ffffff" : "transparent"

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: 14
                    text: model.name
                    color: (root.showCurrent && index === root.currentIndex) ? root.accent : "white"
                    font.family: root.fontFamily
                    font.pixelSize: 15
                }

                MouseArea {
                    id: hover
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        root.activated(index)
                        popup.close()
                    }
                }
            }
        }
    }
}
