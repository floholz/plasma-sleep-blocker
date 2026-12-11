import QtQuick
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.workspace.dbus as DBus

PlasmoidItem {
    id: root

    property bool blocked: false
    // Cookies returned by the two inhibit calls; 0 = not held
    property int sleepCookie: 0
    property int screenCookie: 0
    readonly property string reason: "Manually blocked via Sleep Blocker"

    readonly property string iconName: blocked ? "system-suspend-inhibited" : "system-suspend-uninhibited"
    Plasmoid.icon: iconName
    Plasmoid.status: blocked ? PlasmaCore.Types.ActiveStatus : PlasmaCore.Types.PassiveStatus
    toolTipMainText: "Sleep Blocker"
    toolTipSubText: blocked ? "Sleep and screen locking are blocked\nClick to allow"
                            : "Sleep and screen locking are allowed\nClick to block"

    fullRepresentation: PlasmaComponents.Switch {
        text: "Block sleep and screen locking"
        checked: root.blocked
        onToggled: root.toggle()
    }

    compactRepresentation: Kirigami.Icon {
        source: root.iconName
        active: mouseArea.containsMouse
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked: root.toggle()
        }
    }

    function call(service, path, iface, member, args, signature, onValue) {
        const reply = DBus.SessionBus.asyncCall({
            service: service, path: path, iface: iface, member: member,
            arguments: args, signature: signature
        });
        reply.finished.connect(() => {
            if (reply.isError) {
                console.warn("SleepBlocker:", member, "failed:", reply.error.message);
            } else if (onValue) {
                onValue(reply.value);
            }
        });
    }

    function block() {
        call("org.freedesktop.PowerManagement.Inhibit", "/org/freedesktop/PowerManagement/Inhibit",
             "org.freedesktop.PowerManagement.Inhibit", "Inhibit",
             ["Sleep Blocker", reason], "(ss)", v => sleepCookie = Number(v.value));
        call("org.freedesktop.ScreenSaver", "/org/freedesktop/ScreenSaver",
             "org.freedesktop.ScreenSaver", "Inhibit",
             ["Sleep Blocker", reason], "(ss)", v => screenCookie = Number(v.value));
        blocked = true;
    }

    function unblock() {
        if (sleepCookie) {
            call("org.freedesktop.PowerManagement.Inhibit", "/org/freedesktop/PowerManagement/Inhibit",
                 "org.freedesktop.PowerManagement.Inhibit", "UnInhibit",
                 [new DBus.uint32(sleepCookie)], "(u)");
        }
        if (screenCookie) {
            call("org.freedesktop.ScreenSaver", "/org/freedesktop/ScreenSaver",
                 "org.freedesktop.ScreenSaver", "UnInhibit",
                 [new DBus.uint32(screenCookie)], "(u)");
        }
        sleepCookie = 0;
        screenCookie = 0;
        blocked = false;
    }

    function toggle() {
        blocked ? unblock() : block();
    }

    Plasmoid.contextualActions: [
        PlasmaCore.Action {
            text: root.blocked ? "Allow sleep and screen locking" : "Block sleep and screen locking"
            icon.name: root.blocked ? "system-suspend-uninhibited" : "system-suspend-inhibited"
            onTriggered: root.toggle()
        }
    ]
}
