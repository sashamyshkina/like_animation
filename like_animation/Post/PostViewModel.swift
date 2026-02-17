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
    
    var isLikeActionAnimating: Bool = false
    
    var isLiked: Bool
    
    var animationValues = LikeAnimationValues(offset: .zero)
    
    var authorImageAnimationTrigger: Bool = false
    
    let imageName: String
    
    let authorName: String
    
    let authorImageName: String
    
    let datePosted: String
    
    var likeButtonImageName: String {
        isLiked ? "heart.fill" : "heart"
    }
    
    var likeButtonColor: Color {
        isLiked ? .pink : .primary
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
    
    private var timer: Timer?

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
    
    func markAsLiked(force: Bool = false) {
        /// when 'force', a post is re-liked rather than disliked
        /// Instgram has this behaviour when a like happens via double tap
        if force {
            isLiked = true
            isLikeActionAnimating = true
            timer?.invalidate()
            timer = .scheduledTimer(withTimeInterval: 1.0, repeats: false, block: { [weak self] _ in
                self?.isLikeActionAnimating = false
            })
        } else {
            isLiked = !isLiked
            likesCount = isLiked ? likesCount + 1 : likesCount - 1
            isLikeActionAnimating = isLiked
            if isLiked {
                timer?.invalidate()
                timer = .scheduledTimer(withTimeInterval: 1.0, repeats: false, block: { [weak self] _ in
                    self?.isLikeActionAnimating = false
                })
            }
        }
    }
    
    func onTap(offset: CGSize) {
        animationValues = LikeAnimationValues(offset: offset)
        markAsLiked(force: true)
    }
}
