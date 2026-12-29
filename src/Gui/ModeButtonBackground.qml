// SPDX-License-Identifier: LGPL-2.0-or-later
import QtQuick
import QtQuick.Controls as QQC

Rectangle {
    id: modeSurface
    required property var hostButton
    property real progress: 0
    property var profile: ({})
    readonly property color ink: modeSurface.profile?.textColor ?? modeSurface.hostButton.palette.buttonText
    readonly property color base: modeSurface.profile?.baseColor ?? (ink.hslLightness > 0.55 ? "#172631" : "#f2f5f8")
    readonly property real coverage: (modeSurface.profile?.tint ?? 0) / 100 * 0.3
    implicitWidth: label.implicitWidth + modeSurface.hostButton.leftPadding + modeSurface.hostButton.rightPadding
    implicitHeight: label.implicitHeight + modeSurface.hostButton.topPadding + modeSurface.hostButton.bottomPadding
    radius: Math.min(modeSurface.profile?.radius ?? 6, 6)
    color: Qt.alpha(modeSurface.base, modeSurface.coverage)
    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        color: Qt.alpha(modeSurface.ink, modeSurface.hostButton.down ? 0.22 : modeSurface.hostButton.hovered ? 0.16 : 0.09)
    }
    border.width: modeSurface.hostButton.visualFocus ? 1 : modeSurface.profile?.border ?? 1
    border.color: modeSurface.hostButton.visualFocus ? modeSurface.hostButton.palette.highlight : Qt.alpha(ink, 0.24)
    Rectangle {
        height: parent.height
        width: parent.width * modeSurface.progress
        radius: parent.radius
        color: Qt.alpha(modeSurface.hostButton.palette.highlight, 0.4)
    }
    QQC.Label {
        id: label
        anchors.centerIn: parent
        text: modeSurface.hostButton.text
        color: modeSurface.hostButton.enabled ? modeSurface.ink : modeSurface.profile?.disabledColor ?? modeSurface.hostButton.palette.disabled.buttonText
    }
}
