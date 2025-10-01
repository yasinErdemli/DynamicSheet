// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI

public struct DynamicSheet<Content: View>: View {
    @ViewBuilder var content: Content
    @State var sheetHeight: CGFloat
    var animation: Animation

    public init(content: () -> Content) {
        self.content = content()
        self.sheetHeight = .zero
        self.animation = .default
    }
    public var body: some View {
        ZStack {
            content
                .fixedSize(horizontal: false, vertical: true)
                .onGeometryChange(for: CGSize.self) { proxy in
                    proxy.size
                } action: { newValue in
                    if sheetHeight == .zero {
                        sheetHeight = min(newValue.height, maxHeight)
                    } else {
                        withAnimation(animation) {
                            sheetHeight = min(newValue.height, maxHeight)
                        }
                    }
                }
        }
        .modifier(SheetHeightModifier(height: sheetHeight))
    }

    var maxHeight: CGFloat {
        let scenes = UIApplication.shared.connectedScenes
        let windowScene = scenes.first as? UIWindowScene
        guard let size = windowScene?.screen.bounds.size else { return .zero }
        let maxHeight = size.height - 110
        return maxHeight
    }

    public func setAnimation(_ animation: Animation) -> Self {
        var view = self
        view.animation = animation
        return view
    }
}
