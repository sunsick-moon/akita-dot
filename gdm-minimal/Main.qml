import QtQuick 2.15
import QtQuick.Controls 2.15

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: config.backgroundColor || "#1d1d20"

    readonly property color accent: config.accentColor || "#78aeed"
    readonly property string fontFamily: config.fontFamily || "Cantarell"

    property string userName: userModel.lastUser
    property string userDisplay: userModel.lastUser
    property int sessionIndex: Math.max(0, sessionModel.lastIndex)
    property bool busy: false
    property bool failed: false
    property date now: new Date()

    function doLogin() {
        if (busy || passwordField.text.length === 0 || userName === "")
            return
        failed = false
        busy = true
        sddm.login(userName, passwordField.text, sessionIndex)
    }

    // ---------- Fondo ----------
    Image {
        id: bg
        anchors.fill: parent
        source: config.background ? Qt.resolvedUrl(config.background) : ""
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: status === Image.Ready
    }
    Rectangle {
        anchors.fill: parent
        color: "#80000000"
        visible: bg.visible
    }

    // ---------- Reloj ----------
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.now = new Date()
    }

    Column {
        anchors.top: parent.top
        anchors.topMargin: parent.height * 0.08
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 4

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(root.now, "HH:mm")
            color: "white"
            font.family: root.fontFamily
            font.pixelSize: 84
            font.weight: Font.Light
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDate(root.now, "dddd, d MMMM")
            color: "#b3ffffff"
            font.family: root.fontFamily
            font.pixelSize: 20
        }
    }

    // ---------- Login ----------
    Column {
        id: loginBox
        width: 320
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 30
        spacing: 16

        NumberAnimation on opacity {
            from: 0
            to: 1
            duration: 450
            easing.type: Easing.OutCubic
        }

        // Avatar (inicial del usuario)
        Rectangle {
            width: 112
            height: 112
            radius: 56
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#3d3d45"

            Text {
                anchors.centerIn: parent
                text: root.userDisplay.length > 0 ? root.userDisplay.charAt(0).toUpperCase() : "?"
                color: "white"
                font.family: root.fontFamily
                font.pixelSize: 48
            }
        }

        Text {
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            text: root.userDisplay
            color: "white"
            font.family: root.fontFamily
            font.pixelSize: 24
            font.weight: Font.Medium
        }

        // Selector de usuario (solo si hay mas de uno)
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10
            visible: userModel.count > 1

            Repeater {
                model: userModel
                delegate: Rectangle {
                    width: 36
                    height: 36
                    radius: 18
                    color: model.name === root.userName ? root.accent : "#3d3d45"

                    Text {
                        anchors.centerIn: parent
                        text: (model.realName || model.name).charAt(0).toUpperCase()
                        color: model.name === root.userName ? "#1d1d20" : "white"
                        font.family: root.fontFamily
                        font.pixelSize: 16
                    }
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            root.userName = model.name
                            root.userDisplay = model.realName || model.name
                            passwordField.text = ""
                            passwordField.forceActiveFocus()
                        }
                    }
                    Component.onCompleted: {
                        if (root.userName === "" && index === 0)
                            root.userName = model.name
                        if (model.name === root.userName)
                            root.userDisplay = model.realName || model.name
                    }
                }
            }
        }

        // Campo de contrasena
        Rectangle {
            id: fieldBox
            width: parent.width
            height: 52
            radius: 26
            color: "#26ffffff"
            border.width: passwordField.activeFocus ? 2 : 1
            border.color: root.failed ? "#ff7b63" : (passwordField.activeFocus ? root.accent : "#33ffffff")
            transform: Translate { id: shake; x: 0 }

            TextField {
                id: passwordField
                anchors.left: parent.left
                anchors.leftMargin: 18
                anchors.right: arrow.left
                anchors.rightMargin: 6
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                echoMode: TextInput.Password
                passwordCharacter: "●"
                placeholderText: "Contraseña"
                placeholderTextColor: "#80ffffff"
                color: "white"
                font.family: root.fontFamily
                font.pixelSize: 17
                verticalAlignment: TextInput.AlignVCenter
                background: Item {}
                enabled: !root.busy
                onAccepted: root.doLogin()
                onTextChanged: root.failed = false
            }

            Rectangle {
                id: arrow
                width: 38
                height: 38
                radius: 19
                anchors.right: parent.right
                anchors.rightMargin: 7
                anchors.verticalCenter: parent.verticalCenter
                color: root.accent
                opacity: (passwordField.text.length > 0 && !root.busy) ? 1 : 0.35
                Behavior on opacity { NumberAnimation { duration: 120 } }

                Text {
                    anchors.centerIn: parent
                    text: root.busy ? "…" : "→"
                    color: "#1d1d20"
                    font.pixelSize: 20
                    font.bold: true
                }
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.doLogin()
                }
            }
        }

        Text {
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: "Contraseña incorrecta"
            color: "#ff7b63"
            font.family: root.fontFamily
            font.pixelSize: 14
            opacity: root.failed ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: 150 } }
        }

        // Selector de sesion
        Dropdown {
            id: sessionDropdown
            anchors.horizontalCenter: parent.horizontalCenter
            items: sessionModel
            showCurrent: true
            currentIndex: root.sessionIndex
            accent: root.accent
            fontFamily: root.fontFamily
            onActivated: (i) => { root.sessionIndex = i }
        }
    }

    // ---------- Energia ----------
    ListModel { id: powerModel }

    Dropdown {
        id: powerDropdown
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 32
        text: "Energía"
        upwards: true
        alignRight: true
        items: powerModel
        accent: root.accent
        fontFamily: root.fontFamily
        visible: powerModel.count > 0
        onActivated: (i) => {
            var a = powerModel.get(i).action
            if (a === "suspend") sddm.suspend()
            else if (a === "reboot") sddm.reboot()
            else if (a === "poweroff") sddm.powerOff()
        }
    }

    // ---------- Eventos ----------
    Connections {
        target: sddm
        function onLoginFailed() {
            root.busy = false
            passwordField.text = ""
            root.failed = true
            passwordField.forceActiveFocus()
            shakeAnim.start()
        }
    }

    SequentialAnimation {
        id: shakeAnim
        NumberAnimation { target: shake; property: "x"; to: -10; duration: 50 }
        NumberAnimation { target: shake; property: "x"; to: 10; duration: 80 }
        NumberAnimation { target: shake; property: "x"; to: -6; duration: 70 }
        NumberAnimation { target: shake; property: "x"; to: 0; duration: 50 }
    }

    Component.onCompleted: {
        if (sddm.canSuspend) powerModel.append({ name: "Suspender", action: "suspend" })
        if (sddm.canReboot) powerModel.append({ name: "Reiniciar", action: "reboot" })
        if (sddm.canPowerOff) powerModel.append({ name: "Apagar", action: "poweroff" })
        passwordField.forceActiveFocus()
    }
}
