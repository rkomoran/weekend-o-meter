/*
 * Weekend-O-Meter for KDE Plasma 6
 * Port of the GNOME Shell extension by coffeverton
 * https://github.com/coffeverton/weekend-o-meter
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    property int level: 0
    property string status: ""

    // Same beer level as the GNOME extension: fills up Mon -> Fri, drains over the weekend.
    function computeLevel(now) {
        const d = now.getDay();          // 0 = Sunday ... 6 = Saturday
        const pm = now.getHours() >= 12;
        switch (d) {
        case 1: return 0;
        case 2: return pm ? 2 : 1;
        case 3: return pm ? 4 : 3;
        case 4: return pm ? 6 : 5;
        case 5: return pm ? 8 : 7;
        case 6: return pm ? 3 : 4;
        case 0: return pm ? 1 : 2;
        }
        return 0;
    }

    function computeStatus(now) {
        const d = now.getDay();
        if (d === 6 || d === 0) {
            return "It's the weekend! 🍺";
        }
        // Time until Saturday 00:00
        const target = new Date(now.getFullYear(), now.getMonth(), now.getDate() + (6 - d));
        const mins = Math.floor((target - now) / 60000);
        const days = Math.floor(mins / 1440);
        const hours = Math.floor((mins % 1440) / 60);
        const m = mins % 60;
        let parts = [];
        if (days > 0) parts.push(days + (days === 1 ? " day" : " days"));
        if (hours > 0) parts.push(hours + " h");
        parts.push(m + " min");
        return parts.join(" ") + " until the weekend";
    }

    function refresh() {
        const now = new Date();
        level = computeLevel(now);
        status = computeStatus(now);
    }

    Timer {
        interval: 60 * 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.refresh()
    }

    toolTipMainText: "Weekend-O-Meter"
    toolTipSubText: root.status

    preferredRepresentation: compactRepresentation

    compactRepresentation: MouseArea {
        Layout.minimumWidth: Kirigami.Units.iconSizes.small
        Layout.minimumHeight: Kirigami.Units.iconSizes.small
        hoverEnabled: true
        onClicked: root.expanded = !root.expanded

        Image {
            anchors.fill: parent
            source: Qt.resolvedUrl("../images/wom." + root.level + ".png")
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
    }

    fullRepresentation: ColumnLayout {
        Layout.preferredWidth: Kirigami.Units.gridUnit * 14
        Layout.preferredHeight: Kirigami.Units.gridUnit * 8
        spacing: Kirigami.Units.largeSpacing

        Image {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: Kirigami.Units.iconSizes.huge
            Layout.preferredHeight: Kirigami.Units.iconSizes.huge
            source: Qt.resolvedUrl("../images/wom." + root.level + ".png")
            fillMode: Image.PreserveAspectFit
            smooth: false
        }

        PlasmaComponents.Label {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            text: root.status
        }
    }
}
