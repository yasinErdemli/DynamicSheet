//
//  File.swift
//  ResizableSheet
//
//  Created by Yasin Erdemli on 01.10.2025.
//

import SwiftUI

struct SheetHeightModifier: ViewModifier, @MainActor Animatable {
    var height: CGFloat

    var animatableData: CGFloat {
        get { height }
        set { height = newValue }
    }
    
    func body(content: Content) -> some View {
        content
            .presentationDetents(height == .zero ? [.medium] : [.height(height)])
    }
}

