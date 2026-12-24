#if os(macOS)
import SwiftUI
#elseif os(Linux)
import SwiftOpenUI
import Foundation
#endif

    // Draw a path for the given coordinates
struct DrawQuadPath: Shape {
    var start: CGPoint
    var end: CGPoint
    var control: CGPoint
    
#if os(macOS)
        // Allow animations such as spring
    var animatableData: AnimatablePair<CGPoint.AnimatableData, AnimatablePair<CGPoint.AnimatableData, CGPoint.AnimatableData>> {
        get {
            AnimatablePair(start.animatableData, AnimatablePair(end.animatableData, control.animatableData))
        }
        set {
            start.animatableData = newValue.first
            end.animatableData = newValue.second.first
            control.animatableData = newValue.second.second
        }
    }
#endif
    
    func path(in rect: CGRect) -> Path {
        Path { p in p.move(to: start); p.addQuadCurve(to: end, control: control) }
    }
    
#if os(Linux)
    var body: some View {
        Color.clear
    }
#endif
}
