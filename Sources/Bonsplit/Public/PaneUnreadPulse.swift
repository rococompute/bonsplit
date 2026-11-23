import QuartzCore
import SwiftUI

/// The pulse of a pane whose selected tab has an unseen update
/// (`BonsplitController.unreadHighlightTabIds`): its whole outline, the
/// selected tab's and the pane rule here plus the host's panel border, takes
/// `Appearance.unreadHighlightHex` at the focused geometry and breathes
/// between a faint and a fuller opacity. Opacity is a function of
/// `CACurrentMediaTime()`, so every view that samples it, Bonsplit's and the
/// host's, pulses in step.
public enum PaneUnreadPulse {
    public static let period: CFTimeInterval = 2.0
    public static let minimumOpacity: Double = 0.3
    public static let maximumOpacity: Double = 0.8

    public static func opacity(at time: CFTimeInterval) -> Double {
        let phase = time.truncatingRemainder(dividingBy: period) / period
        let wave = 0.5 - 0.5 * cos(2 * Double.pi * phase)
        return minimumOpacity + (maximumOpacity - minimumOpacity) * wave
    }
}

/// Redraws its content at the pulse's current opacity.
struct UnreadPulsing<Content: View>: View {
    @ViewBuilder var content: () -> Content

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30)) { _ in
            content().opacity(PaneUnreadPulse.opacity(at: CACurrentMediaTime()))
        }
    }
}
