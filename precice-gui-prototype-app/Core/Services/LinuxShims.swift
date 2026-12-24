#if os(Linux)
import SwiftOpenUI
import Foundation

    // Missing from Foundation on Linux
struct CGVector: Equatable {
    var dx: CGFloat
    var dy: CGFloat
    
    static let zero = CGVector(dx: 0, dy: 0)
    
    init(dx: CGFloat, dy: CGFloat) {
        self.dx = dx
        self.dy = dy
    }
}

    // Temporary in-memory shim for @AppStorage so views compile on Linux
@propertyWrapper
struct AppStorage<Value> {
    private var value: Value
    let key: String
    
    init(wrappedValue: Value, _ key: String) {
        self.value = wrappedValue
        self.key = key
    }
    
    var wrappedValue: Value {
        get { value }
        set { value = newValue }
    }
    
    var projectedValue: Binding<Value> {
        Binding(
            get: { self.value },
            set: { _ in }
        )
    }
}

    // No-op for missing View modifiers
extension View {
    func contentShape<S>(_ shape: S) -> some View {
        self
    }
}

    // Missing Animation presets
extension Animation {
    static var snappy: Animation { .default }
}

    // macOS-only AppKit stubs
enum NSWorkspace {
    static let shared = NSWorkspaceImpl()
    struct NSWorkspaceImpl {
        func activateFileViewerSelecting(_ fileURLs: [URL]) {}
        func open(_ url: URL) {}
    }
}

enum NSSound {
    static func beep() {}
}
#endif
