//
//  File.swift
//  DynamicSheet
//
//  Created by Yasin Erdemli on 01.10.2025.
//

import SwiftUI

public extension View {
    func dynamicSheet<Content: View>(isPresented: Binding<Bool>, animation: Animation? = nil, content: @escaping () -> Content) -> some View {
        self
            .sheet(isPresented: isPresented) {
                DynamicSheet(content: content)
                    .setAnimation(animation ?? .default)
            }
    }
}
