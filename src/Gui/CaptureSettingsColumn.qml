/* SPDX-FileCopyrightText: 2022 Noah Davis <noahadvs@gmail.com>
 * SPDX-License-Identifier: LGPL-2.0-or-later
 */

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC
import org.kde.kirigami as Kirigami
import org.kde.spectacle.private

ColumnLayout {
    component CaptureOption: QQC.CheckBox {
        id: option
        required property string hint
        Accessible.description: hint
        QQC.ToolTip {
            id: tip
            visible: option.hovered || option.pressed
            text: option.hint
            delay: Kirigami.Units.toolTipDelay
            readonly property bool glass: typeof contextWindow !== "undefined"
                && contextWindow.chengyuSession && contextWindow.color.a < 1
            readonly property var profile: typeof chengyuSuiteProfile !== "undefined" ? chengyuSuiteProfile : ({})
            Binding {
                target: tip
                property: "background"
                when: tip.glass
                value: Rectangle {
                    readonly property color ink: tip.profile.textColor ?? option.palette.windowText
                    readonly property color surface: tip.profile.baseColor ?? (ink.hslLightness > 0.55 ? "#172631" : "#f2f5f8")
                    radius: Math.min(height / 2, tip.profile.radius ?? 10)
                    color: Qt.alpha(surface, 0.68 + 0.32 * (tip.profile.backing ?? 48) / 100)
                    border.color: Qt.alpha(ink, 0.26)
                    border.width: tip.profile.border ?? 1
                }
                restoreMode: Binding.RestoreBindingOrValue
            }
            Binding {
                target: tip.Kirigami.Theme
                property: "textColor"
                when: tip.glass
                value: tip.profile.textColor ?? option.palette.windowText
                restoreMode: Binding.RestoreBindingOrValue
            }
        }
    }

    Layout.minimumWidth: delayRow.implicitWidth
    spacing: Kirigami.Units.mediumSpacing
    CaptureOption {
        Layout.fillWidth: true
        text: i18n("Include mouse pointer")
        hint: i18n("Show the mouse cursor in the screenshot image.")
        checked: Settings.includePointer
        onToggled: Settings.includePointer = checked
    }
    CaptureOption {
        Layout.fillWidth: true
        text: i18n("Include window titlebar and borders")
        hint: i18n("Show the window title bar and border when taking a screenshot of a window.")
        checked: Settings.includeDecorations
        onToggled: Settings.includeDecorations = checked
    }
    CaptureOption {
        Layout.fillWidth: true
        text: i18n("Include window shadow")
        hint: i18n("Show the window shadow when taking a screenshot of a window.")
        enabled: Settings.includeDecorations
        checked: Settings.includeShadow
        onToggled: Settings.includeShadow = checked
    }
    CaptureOption {
        Layout.fillWidth: true
        text: i18n("Capture the current pop-up only")
        visible: ImagePlatform.supportedGrabModes & ImagePlatform.TransientWithParent
        hint: i18n("Capture only the current pop-up window (like a menu, tooltip etc) when taking a screenshot of a window. If disabled, the pop-up is captured along with the parent window.")
        checked: Settings.transientOnly
        onToggled: Settings.transientOnly = checked
    }
    CaptureOption {
        Layout.fillWidth: true
        text: i18n("Quit after manual Save or Copy")
        hint: i18n("Quit Spectacle after manually saving or copying the image.")
        checked: Settings.quitAfterSaveCopyExport
        onToggled: Settings.quitAfterSaveCopyExport = checked
    }
    CaptureOption {
        id: captureOnClickCheckBox
        Layout.fillWidth: true
        text: i18n("Capture on click")
        visible: ImagePlatform.supportedShutterModes === (ImagePlatform.Immediate | ImagePlatform.OnClick)
        hint: i18n("Wait for a mouse click before capturing the screenshot image.")
        checked: ImagePlatform.supportedShutterModes & ImagePlatform.OnClick && Settings.captureOnClick
        onToggled: Settings.captureOnClick = checked
    }
    RowLayout {
        id: delayRow
        spacing: parent.spacing
        QQC.Label {
            text: i18n("Delay:")
        }
        DelaySpinBox {
            enabled: !captureOnClickCheckBox.checked
        }
    }
}
