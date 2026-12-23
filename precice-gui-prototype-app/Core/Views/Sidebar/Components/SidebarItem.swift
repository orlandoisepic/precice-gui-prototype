//
//  SidebarItem.swift
//  case-generate-app
//
//  Created by Orlando Ackermann on 05.02.26.
//

#if os(macOS)
import SwiftUI
#elseif os(Linux)
import SwiftOpenUI
import Foundation
#endif

enum SidebarItem: Hashable {
    case project(String)
    case file(project: String, path: String)
}
