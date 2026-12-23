//
//  AddProjectButton.swift
//  case-generate-app
//
//  Created by Orlando Ackermann on 09.02.26.
//

#if os(macOS)
import SwiftUI
#elseif os(Linux)
import SwiftOpenUI
import Foundation
#endif

struct AddProjectButton: View {
    
    let onCreateProject: () -> Void
    @State private var isHovering = false
    @State private var isPressed = false
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
            // 3. Create Project Button ( stays on RIGHT)
        
        Button(action: onCreateProject) {
            ZStack {
                Image(systemName: "plus")
                    .fontWeight(.bold)
                // Adding a project 
                    .foregroundStyle(.green)
                    .frame(width: 24, height: 24)
                    .contentShape(Rectangle())
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(isHovering ? .primary : .secondary)
            }
                // Shared styling with CopyButton
            .frame(width: 28, height: 28)
            .background(
                Circle()
                    .fill(isHovering ? Color.primary.opacity(0.1) : Color.clear)
            )
            .scaleEffect(isPressed ? 0.8 : 1.0)
        }
        .cornerRadius(14)
        .buttonStyle(.plain)
        .onHover { hover in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovering = hover
            }
        }
        .help("Create new project")
        
    }
}
    
