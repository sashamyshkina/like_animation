//
//  FeedViewModel.swift
//  like_animation
//
//  Created by Sasha Myshkina on 06/05/2024.
//

import SwiftUI

fileprivate let dummyData: [PostViewModel] = [
    PostViewModel(isLiked: false, imageName: "image_1", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "Just now", likesCount: 140, commentsCount: 5, repostsCount: 3, sharesCount: 21, description: "Who doesn't like a good matcha?"),
    PostViewModel(isLiked: false, imageName: "image_2", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "50 minutes ago", likesCount: 122, commentsCount: 64, repostsCount: 1, sharesCount: 29, description: "Another overpriced avocado tost"),
    PostViewModel(isLiked: false, imageName: "image_3", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "A day ago", likesCount: 89, commentsCount: 52, repostsCount: 4, sharesCount: 2, description: "Love you so matcha"),
    PostViewModel(isLiked: false, imageName: "image_4", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "45 minutes ago", likesCount: 42, commentsCount: 1, repostsCount: 20, sharesCount: 7, description: "Milk bar today!")
]

@Observable
final class FeedViewModel {
    
    // MARK: - Properties

    var postViewModels: [PostViewModel]
    
    // MARK: - Life cycle
    
    init(postViewModels: [PostViewModel] = dummyData) {
        self.postViewModels = postViewModels
    }
}
