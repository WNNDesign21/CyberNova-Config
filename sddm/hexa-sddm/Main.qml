import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtGraphicalEffects 1.15

Rectangle {
    id: root
    width: 1920; height: 1080
    color: "black"

    // 1. DYNAMIC BACKGROUND: Horizon University Indonesia
    Image {
        id: bgImage
        source: "contents/images/hexa-bg.png"
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: 0.35 // Menjaga kontras teks terhadap background
    }

    // 2. HUD MESH: Grid Teknologi
    Canvas {
        anchors.fill: parent
        opacity: 0.1
        onPaint: {
            var ctx = getContext("2d");
            ctx.strokeStyle = "#800000";
            ctx.lineWidth = 0.5;
            for (var i = 0; i < width; i += 120) {
                ctx.beginPath(); ctx.moveTo(i, 0); ctx.lineTo(i, height); ctx.stroke();
            }
            for (var j = 0; j < height; j += 120) {
                ctx.beginPath(); ctx.moveTo(0, j); ctx.lineTo(width, j); ctx.stroke();
            }
        }
    }

    // 3. EXO-TEMPORAL CLOCK (ROBOTO BOLD ITALIC)
    ColumnLayout {
        anchors.bottom: loginContainer.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 60
        spacing: -10

        Text {
            id: timeLabel
            text: Qt.formatDateTime(new Date(), "HH:mm")
            font.family: "Roboto"; font.italic: true; font.bold: true; font.pointSize: 96
            color: "white"
            Layout.alignment: Qt.AlignHCenter
            layer.enabled: true
            layer.effect: DropShadow { color: "#800000"; radius: 35; samples: 30 }
        }

        Text {
            id: dateLabel
            text: Qt.formatDateTime(new Date(), "dddd // d MMMM yyyy").toUpperCase()
            font.family: "Roboto"; font.italic: true; font.bold: true; font.pointSize: 10; font.letterSpacing: 10
            color: "white"
            Layout.alignment: Qt.AlignHCenter
        }
    }

    // 4. SEAMLESS MAROON GLASS (REPLACING RECTANGULAR GLOSS WITH DROPSHADOW)
    Item {
        id: loginContainer
        anchors.centerIn: parent
        width: parent.width * 0.35
        height: 140

        ShaderEffectSource {
            id: glassSource; sourceItem: bgImage; anchors.fill: parent
            sourceRect: Qt.rect(loginContainer.x, loginContainer.y, loginContainer.width, loginContainer.height)
            recursive: true; live: true
        }

        FastBlur { anchors.fill: parent; source: glassSource; radius: 20 }

        // THE GLOW EFFECT (Koreksi dari RectangularGloss ke DropShadow)
        layer.enabled: true
        layer.effect: DropShadow {
            transparentBorder: true
            color: "#B3FFFFFF" // Glow Putih yang Terasa Terang
            radius: 40
            samples: 25
        }

        Rectangle {
            id: loginBox
            anchors.fill: parent
            color: "#66400000" // Maroon Tinted Glass
            radius: 12
            border.color: "white" // Border Putih Tajam
            border.width: 1.5

            RowLayout {
                anchors.fill: parent; anchors.margins: 30; spacing: 35

                ColumnLayout {
                    Layout.preferredWidth: parent.width * 0.2
                    Image {
                        source: "contents/images/logo.png"
                        Layout.alignment: Qt.AlignHCenter
                        Layout.preferredWidth: 60; Layout.preferredHeight: 60
                        fillMode: Image.PreserveAspectFit
                    }
                }

                Rectangle { Layout.fillHeight: true; width: 1; color: "white"; opacity: 0.3 }

                ColumnLayout {
                    Layout.fillWidth: true; spacing: 8
                    
                    Text {
                        text: "AUTH_GATEWAY_CONNECTED"
                        color: "white"
                        font.family: "Roboto"; font.italic: true; font.bold: true
                        font.pointSize: 7; font.letterSpacing: 2
                    }

                    RowLayout {
                        Layout.fillWidth: true; spacing: 15
                        TextField {
                            id: passwordField
                            placeholderText: "CREDENTIALS..."
                            echoMode: TextInput.Password; focus: true
                            Layout.fillWidth: true; color: "white"
                            font.family: "Roboto"; font.italic: true; font.pointSize: 11
                            onAccepted: sddm.login(userModel.lastUser, passwordField.text, sessionModel.lastIndex)

                            background: Rectangle {
                                implicitHeight: 30; color: "transparent"
                                Rectangle {
                                    anchors.bottom: parent.bottom; width: parent.width; height: 1.5
                                    color: passwordField.focus ? "white" : "#80FFFFFF"
                                }
                            }
                        }
                        Button {
                            id: loginButton
                            text: ">"
                            Layout.preferredWidth: 35; Layout.preferredHeight: 35
                            contentItem: Text {
                                text: parent.text; color: parent.hovered ? "#800000" : "white"
                                font.bold: true; font.family: "Roboto"; font.italic: true; font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                            }
                            background: Rectangle { 
                                color: parent.hovered ? "white" : "transparent"
                                radius: 4
                            }
                            onClicked: sddm.login(userModel.lastUser, passwordField.text, sessionModel.lastIndex)
                        }
                    }
                }
            }
        }
    }

    // 5. ORBITAL POWER HUB (WHITE THEME)
    RowLayout {
        anchors.bottom: parent.bottom; anchors.right: parent.right; anchors.margins: 40; spacing: 30
        ColumnLayout {
            spacing: 8
            Button {
                id: restartOrb; Layout.preferredWidth: 45; Layout.preferredHeight: 45
                onClicked: sddm.reboot()
                background: Rectangle {
                    radius: 22.5; color: parent.hovered ? "white" : "#4D000000"
                    border.color: "white"; border.width: 1.5
                }
                contentItem: Text { text: "↻"; color: parent.parent.hovered ? "black" : "white"; font.pointSize: 18; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
            }
            Text { text: "REBOOT"; color: "white"; font.family: "Roboto"; font.italic: true; font.bold: true; font.pointSize: 7; Layout.alignment: Qt.AlignHCenter }
        }
        ColumnLayout {
            spacing: 8
            Button {
                id: shutdownOrb; Layout.preferredWidth: 45; Layout.preferredHeight: 45
                onClicked: sddm.powerOff()
                background: Rectangle {
                    radius: 22.5; color: parent.hovered ? "white" : "#4D000000"
                    border.color: "white"; border.width: 1.5
                }
                contentItem: Text { text: "⏻"; color: parent.parent.hovered ? "black" : "white"; font.pointSize: 18; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
            }
            Text { text: "HALT"; color: "white"; font.family: "Roboto"; font.italic: true; font.bold: true; font.pointSize: 7; Layout.alignment: Qt.AlignHCenter }
        }
    }

    Timer {
        interval: 60000; running: true; repeat: true
        onTriggered: {
            timeLabel.text = Qt.formatDateTime(new Date(), "HH:mm")
            dateLabel.text = Qt.formatDateTime(new Date(), "dddd // d MMMM yyyy").toUpperCase()
        }
    }
}
