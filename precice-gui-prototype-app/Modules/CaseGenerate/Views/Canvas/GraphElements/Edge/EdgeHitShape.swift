    //
    //  EdgeHitShape.swift
    //  case-generate-app
    //
    //  Created by Orlando Ackermann on 08.02.26.
    //

#if os(macOS)
import SwiftUI
#elseif os(Linux)
import SwiftOpenUI
import Foundation
#endif

struct EdgeHitShape: Shape {
    var start: CGPoint
    var end: CGPoint
    var control: CGPoint
    
#if os(macOS)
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
        var path = Path()
        path.move(to: start)
        path.addQuadCurve(to: end, control: control)
        return path
    }
    
#if os(Linux)
    var body: some View {
        Color.clear
    }
#endif
}
