//
//  PostViewModel.swift
//  like_animation
//
//  Created by Sasha Myshkina on 06/05/2024.
//

import SwiftUI

@Observable
final class PostViewModel: Identifiable {
    
    // MARK: - Properies
    
    var isLiked: Bool
    
    var animationValues = LikeAnimationValues(offset: .zero)
    
    var finishedAnimation: Bool = true
    
    let imageName: String
    
    let authorName: String
    
    let authorImageName: String
    
    let datePosted: String
    
    var likeButtonImageName: String {
        isLiked ? "heart.fill" : "heart"
    }
    
    var likeButtonColor: Color {
        isLiked ? .red : .primary
    }
    
    var likesCountDescription: String {
        likesCount > 0 ? String(likesCount) : ""
    }
    
    var postDescription: LocalizedStringKey {
        LocalizedStringKey("**\(authorName)** \(description)")
    }
    
    var commentsCountDescription: String {
        commentsCount > 0 ? String(commentsCount) : ""
    }
    
    var repostsCountDescription: String {
        repostsCount > 0 ? String(repostsCount) : ""
    }
    
    var sharesCountDescription: String {
        sharesCount > 0 ? String(sharesCount) : ""
    }
    
    private let commentsCount: Int

    private let repostsCount: Int

    private let sharesCount: Int
    
    private let description: String
    
    private var likesCount: Int

    // MARK: - Life cycle

    init(isLiked: Bool, imageName: String, authorName: String, authorImageName: String, datePosted: String, likesCount: Int, commentsCount: Int, repostsCount: Int, sharesCount: Int, description: String) {
        self.isLiked = isLiked
        self.imageName = imageName
        self.authorName = authorName
        self.authorImageName = authorImageName
        self.datePosted = datePosted
        self.likesCount = likesCount
        self.commentsCount = commentsCount
        self.repostsCount = repostsCount
        self.sharesCount = likesCount
        self.description = description
    }
    
    func onDoubleTap(offset: CGSize) {
        updateLike(isLiked: false)
        animationValues = LikeAnimationValues(offset: offset)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.updateLike(isLiked: true)
        }
    }
    
    func onLikeButtonTapped() {
        updateLike(isLiked: !isLiked)
    }
    
    private func updateLike(isLiked: Bool) {
        self.isLiked = isLiked
        self.likesCount = isLiked ? likesCount + 1 : likesCount - 1
        self.finishedAnimation = isLiked
    }
}
