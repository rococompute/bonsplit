import AppKit
import SwiftUI

/// c12: Phosphor icons (phosphoricons.com, MIT) in place of SF Symbols.
///
/// Call sites keep naming SF Symbols, through `Image(c12Symbol:)`,
/// `Label(_:c12Symbol:)` and `NSImage.c12Symbol(_:accessibilityDescription:)`.
/// A mapped name draws the bundled Phosphor custom symbol instead; anything
/// unmapped (an agent's `set-status --icon sparkle`, say) draws the SF Symbol
/// as before.
///
/// The symbols live in the app's asset catalog (`Assets.xcassets/Phosphor`,
/// `ph.<name>` and `ph.<name>-fill`), generated from Phosphor's SVGs as
/// custom symbols, so they size with `.font(...)` and sit on the text
/// baseline exactly like SF Symbols. A host without them (a test bundle)
/// falls back to SF.
public enum C12Icon {
    /// SF Symbol name -> Phosphor custom symbol asset name.
    public static let phosphorBySFName: [String: String] = [
        "a.circle": "ph.robot",
        "applelogo": "ph.apple-logo-fill",
        "arrow.clockwise": "ph.arrow-clockwise",
        "arrow.down.circle": "ph.arrow-circle-down",
        "arrow.left": "ph.arrow-left",
        "arrow.right": "ph.arrow-right",
        "arrow.triangle.2.circlepath": "ph.arrows-clockwise",
        "arrow.turn.down.right": "ph.arrow-bend-down-right",
        "arrow.up.left.and.arrow.down.right": "ph.arrows-out-simple",
        "arrow.up.right": "ph.arrow-up-right",
        "arrow.up.right.square": "ph.arrow-square-out",
        "arrowtriangle.right.fill": "ph.play-fill",
        "bell": "ph.bell",
        "bell.fill": "ph.bell-fill",
        "bell.slash": "ph.bell-slash",
        "bolt.fill": "ph.lightning-fill",
        "bubble.left.and.text.bubble.right": "ph.chats",
        "checkmark": "ph.check",
        "checkmark.circle": "ph.check-circle",
        "checkmark.circle.fill": "ph.check-circle-fill",
        "checkmark.square.fill": "ph.check-square-fill",
        "chevron.backward": "ph.caret-left",
        "chevron.down": "ph.caret-down",
        "chevron.forward": "ph.caret-right",
        "chevron.left": "ph.caret-left",
        "chevron.left.forwardslash.chevron.right": "ph.code",
        "chevron.left.slash.chevron.right": "ph.code-simple",
        "chevron.right": "ph.caret-right",
        "chevron.up": "ph.caret-up",
        "circle": "ph.circle",
        "circle.fill": "ph.circle-fill",
        "circle.lefthalf.filled": "ph.circle-half-fill",
        "curlybraces": "ph.brackets-curly",
        "curlybraces.square": "ph.brackets-curly-fill",
        "cursorarrow.click.2": "ph.cursor-click",
        "diamond.fill": "ph.diamond-fill",
        "doc": "ph.file",
        "doc.questionmark": "ph.file-dashed",
        "doc.richtext": "ph.article",
        "doc.text": "ph.file-text",
        "ellipsis": "ph.dots-three",
        "envelope": "ph.envelope-simple",
        "envelope.fill": "ph.envelope-simple-fill",
        "exclamationmark.circle": "ph.warning-circle",
        "exclamationmark.triangle.fill": "ph.warning-fill",
        "flag": "ph.flag",
        "flag.fill": "ph.flag-fill",
        "folder": "ph.folder",
        "folder.badge.plus": "ph.folder-plus",
        "folder.fill": "ph.folder-fill",
        "gearshape": "ph.gear",
        "gearshape.fill": "ph.gear-fill",
        "globe": "ph.globe",
        "globe.americas.fill": "ph.globe-hemisphere-west-fill",
        "hammer": "ph.hammer",
        "hammer.circle": "ph.hammer-fill",
        "info.circle": "ph.info",
        "keyboard": "ph.keyboard",
        "keyboard.badge.ellipsis": "ph.keyboard-fill",
        "ladybug": "ph.bug",
        "ladybug.fill": "ph.bug-fill",
        "list.bullet": "ph.list-bullets",
        "list.bullet.clipboard": "ph.clipboard-text",
        "lock": "ph.lock",
        "lock.fill": "ph.lock-fill",
        "lock.shield": "ph.shield-check",
        "magnifyingglass": "ph.magnifying-glass",
        "moon": "ph.moon",
        "moon.stars": "ph.moon-stars",
        "network.slash": "ph.wifi-slash",
        "p.circle": "ph.letter-circle-p",
        "paintpalette": "ph.palette",
        "paperclip": "ph.paperclip",
        "paperplane.fill": "ph.paper-plane-tilt-fill",
        "pause.circle.fill": "ph.pause-circle-fill",
        "pencil": "ph.pencil-simple",
        "person.crop.circle": "ph.user-circle",
        "photo": "ph.image",
        "pin": "ph.push-pin",
        "pin.fill": "ph.push-pin-fill",
        "play.fill": "ph.play-fill",
        "plus": "ph.plus",
        "point.3.connected.trianglepath.dotted": "ph.graph",
        "power.circle": "ph.power",
        "questionmark.circle": "ph.question",
        "questionmark.square.dashed": "ph.question-mark",
        "rectangle.bottomhalf.inset.filled": "ph.square-split-vertical",
        "rectangle.on.rectangle": "ph.browsers",
        "rectangle.righthalf.inset.filled": "ph.square-split-horizontal",
        "scope": "ph.crosshair",
        "shippingbox": "ph.package",
        "shippingbox.fill": "ph.package-fill",
        "sidebar.left": "ph.sidebar-simple",
        "slider.horizontal.3": "ph.sliders-horizontal",
        "sparkles": "ph.sparkle",
        "square": "ph.square",
        "square.and.arrow.down.on.square": "ph.download-simple",
        "star": "ph.star",
        "star.fill": "ph.star-fill",
        "sun.max": "ph.sun",
        "terminal": "ph.terminal-window",
        "terminal.fill": "ph.terminal-window-fill",
        "text.cursor": "ph.cursor-text",
        "trash": "ph.trash",
        "tray.and.arrow.down": "ph.tray-arrow-down",
        "wrench.and.screwdriver": "ph.wrench",
        "wrench.and.screwdriver.fill": "ph.wrench-fill",
        "xmark": "ph.x",
        "xmark.circle": "ph.x-circle",
        "xmark.circle.fill": "ph.x-circle-fill",
    ]

    /// Mapped assets present in the main bundle, resolved once.
    private static let bundled: Set<String> = Set(
        phosphorBySFName.values.filter { NSImage(named: $0) != nil }
    )

    /// The Phosphor asset to draw for an SF Symbol name, or nil to keep SF.
    public static func phosphorName(for sfName: String) -> String? {
        guard let name = phosphorBySFName[sfName], bundled.contains(name) else { return nil }
        return name
    }
}

extension Image {
    /// c12: an SF Symbol name, drawn as its Phosphor replacement when mapped.
    public init(c12Symbol name: String) {
        if let phosphor = C12Icon.phosphorName(for: name) {
            self.init(phosphor, bundle: .main)
        } else {
            self.init(systemName: name)
        }
    }
}

extension NSImage {
    /// c12: `NSImage(systemSymbolName:accessibilityDescription:)`, drawn as
    /// the Phosphor replacement when mapped.
    public static func c12Symbol(_ name: String, accessibilityDescription: String?) -> NSImage? {
        guard let phosphor = C12Icon.phosphorName(for: name),
              let image = NSImage(named: phosphor)?.copy() as? NSImage else {
            return NSImage(systemSymbolName: name, accessibilityDescription: accessibilityDescription)
        }
        image.accessibilityDescription = accessibilityDescription
        return image
    }
}

extension Label where Title == Text, Icon == Image {
    /// c12: `Label(_:systemImage:)` with the Phosphor replacement.
    public init<S: StringProtocol>(_ title: S, c12Symbol name: String) {
        self.init { Text(title) } icon: { Image(c12Symbol: name) }
    }

    /// c12: `Label(_:systemImage:)` with the Phosphor replacement.
    public init(_ titleKey: LocalizedStringKey, c12Symbol name: String) {
        self.init { Text(titleKey) } icon: { Image(c12Symbol: name) }
    }
}
