//
//  like_animationApp.swift
//  like_animation
//
//  Created by Sasha Myshkina on 06/05/2024.
//

import SwiftUI

@main
struct like_animationApp: App {
    var body: some Scene {
        WindowGroup {
            FeedView(viewModel: FeedViewModel())
        }
    }
}
