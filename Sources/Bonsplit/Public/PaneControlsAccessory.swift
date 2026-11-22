import SwiftUI

/// A host control drawn among a pane's tab controls, just before close-pane:
/// in the tab bar, in the narrow tier's sheet and in the rail. The host gets
/// the pane and draws what belongs to it (c12 draws its mailbox envelope).
public typealias BonsplitPaneControlsAccessory = (PaneID) -> AnyView

private struct PaneControlsAccessoryKey: EnvironmentKey {
    static let defaultValue: BonsplitPaneControlsAccessory? = nil
}

extension EnvironmentValues {
    public var bonsplitPaneControlsAccessory: BonsplitPaneControlsAccessory? {
        get { self[PaneControlsAccessoryKey.self] }
        set { self[PaneControlsAccessoryKey.self] = newValue }
    }
}

extension View {
    /// Draws `content` among each pane's tab controls, just before close-pane.
    public func paneControlsAccessory<Accessory: View>(
        @ViewBuilder _ content: @escaping (PaneID) -> Accessory
    ) -> some View {
        environment(\.bonsplitPaneControlsAccessory, { AnyView(content($0)) })
    }
}
