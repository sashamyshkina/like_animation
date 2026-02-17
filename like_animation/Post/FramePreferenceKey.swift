//
//  FramePreferenceKey.swift
//  like_animation
//
//  Created by Sasha Myshkina on 13/02/2026.
//

import SwiftUI

struct FramePreferenceKey: PreferenceKey {
    static var defaultValue: CGRect = .zero

    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}

struct FrameModifier: ViewModifier {

    private var frameView: some View {
        GeometryReader { geometry in
            Color.clear.preference(key: FramePreferenceKey.self,
                                   value: geometry.frame(in: .named("post_view")))
        }
    }

    func body(content: Content) -> some View {
        content
            .background(frameView)
    }
}
