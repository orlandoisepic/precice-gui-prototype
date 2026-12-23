//
//  ParticipantContextMenu.swift
//  case-generate-app
//
//  Created by Orlando Ackermann on 07.02.26.
//


#if os(macOS)
import SwiftUI
#elseif os(Linux)
import SwiftOpenUI
import Foundation
#endif

struct ParticipantContextMenu: View {
    let currentDimensionality: ParticipantDimensionality?
    
    // Actions passed from parent
    var onAddLocationNode: () -> Void
    var onUpdateDimension: (ParticipantDimensionality?) -> Void
    var onDelete: () -> Void
    
    var body: some View {
        Button("Add location") {
            onAddLocationNode()
        }
        
        Divider()
        
        Menu {
            Button("2D") {onUpdateDimension(.twoD)}
            Button("3D") {onUpdateDimension(.threeD)}
            Divider()
            Button("Default") {onUpdateDimension(nil)}
        } label: {
            Label("Set dimensionality", systemImage: "square.and.pencil")
        }
        
        Divider()

        Button(role: .destructive) {
            onDelete()
        } label: {
            Label("Remove participant", systemImage: "trash")
        }
    }
}
