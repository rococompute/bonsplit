import SwiftUI

/// Which top corners of a pane's content area are rounded: those where the
/// pane rule under the tab bar reaches the side, so the outline turns down
/// the side on a curve of `Appearance.paneCornerRadius`. A corner the
/// selected tab sits on stays square, because the tab's own side continues
/// straight into the content's side there. Hosts that draw the content's
/// border or clip its corners read this from the environment.
public struct PaneTopCorners: Equatable, Sendable {
    public var leading: Bool
    public var trailing: Bool

    public init(leading: Bool, trailing: Bool) {
        self.leading = leading
        self.trailing = trailing
    }

    public static let square = PaneTopCorners(leading: false, trailing: false)
}

private struct PaneTopCornersKey: EnvironmentKey {
    static let defaultValue = PaneTopCorners.square
}

public extension EnvironmentValues {
    /// Set on each pane's content by Bonsplit.
    var bonsplitPaneTopCorners: PaneTopCorners {
        get { self[PaneTopCornersKey.self] }
        set { self[PaneTopCornersKey.self] = newValue }
    }
}

struct PaneTopCornersPreferenceKey: PreferenceKey {
    static let defaultValue = PaneTopCorners.square

    static func reduce(value: inout PaneTopCorners, nextValue: () -> PaneTopCorners) {
        value = nextValue()
    }
}

/// A rectangle with only its top corners rounded, for tab fills.
struct TopRoundedRectangle: Shape {
    var radius: CGFloat

    func path(in rect: CGRect) -> Path {
        UnevenRoundedRectangle(
            topLeadingRadius: min(radius, rect.width / 2, rect.height),
            bottomLeadingRadius: 0,
            bottomTrailingRadius: 0,
            topTrailingRadius: min(radius, rect.width / 2, rect.height),
            style: .circular
        ).path(in: rect)
    }
}
