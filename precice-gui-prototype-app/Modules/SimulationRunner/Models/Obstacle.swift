//
//  Obstacle.swift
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

struct Obstacle: Identifiable {
        let id = UUID()
        var x: CGFloat
        
        let heightFactor: CGFloat
        let widthFactor: CGFloat
        let tipOffset: CGFloat
    }
