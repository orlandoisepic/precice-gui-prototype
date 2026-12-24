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
#endif
