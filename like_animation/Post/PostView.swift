//
//  PostView.swift
//  like_animation
//
//  Created by Sasha Myshkina on 06/05/2024.
//

import SwiftUI

struct PostView: View {
    
    // MARK: - Properties
    
    let viewModel: PostViewModel
    
    @State var heartOffset: CGSize = .zero

    @State private var heartFrame: CGRect = .zero
    
    @State private var isLikeAnimating: Bool = false
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            authorView
            imageView
            descriptionView
        }
        .overlay {
            GeometryReader { geometryReader in
                Color.clear
                    .contentShape(Rectangle())
                    .onTapGesture(count: 2) { point in
                        // Compute offset relative to heart button frame
                        let newX = point.x - heartFrame.midX
                        let newY = point.y - heartFrame.midY
                        
                        withAnimation(.spring()) {
                            heartOffset = CGSize(width: newX, height: newY)
                        } completion: {
                            isLikeAnimating = true
                        }
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                            withAnimation(.spring()) {
                                heartOffset = .zero
                            } completion: {
                                isLikeAnimating = false
                            }
                        }
                    }
            }
        }
        .coordinateSpace(name: "post_view")
        .onPreferenceChange(FramePreferenceKey.self) { value in
            print("HERE value", value)
            heartFrame = value
        }
    }
    
    // MARK: - Views
    
    private var imageView: some View {
        Image(viewModel.imageName)
            .resizable()
            .scaledToFill()
            .frame(height: 400)
            .clipped()
    }
    
    private var animatableLikeImageView: some View {
        Image(systemName: "heart.fill")
            .resizable()
            .animation(.spring(), value: heartOffset)
            .modifier(FrameModifier())
            .frame(width: 28, height: 24)
            .offset(heartOffset)
            .opacity(isLikeAnimating ? 1 : 0)
    }
    
    private var likeView: some View {
        HStack {
            likeButton
            Text(viewModel.likesCountDescription)
                .font(.body)
        }
    }
    
    private var likeButton: some View {
        ZStack {
            Button {
                withAnimation {
                    viewModel.markAsLiked()
                }
            } label: {
                Image(systemName: viewModel.likeButtonImageName)
                    .resizable()
                    .foregroundColor(viewModel.likeButtonColor)
            }
            .frame(width: 28, height: 24)
            
            animatableLikeImageView
        }
    }
    
    private var descriptionView: some View {
        VStack(alignment: .leading, spacing: 20) {
            controlView
            Text(viewModel.postDescription)
                .multilineTextAlignment(.leading)
                .lineLimit(2)
        }
        .padding(.horizontal, 10)
    }
    
    private var controlView: some View {
        HStack(spacing: 15) {
            likeView
            mockButtons
        }
        .foregroundStyle(Color.primary)
    }
    
    private var mockButtons: some View {
        HStack(spacing: 15) {
            Button {} label: {
                HStack {
                    Image(systemName: "message")
                        .resizable()
                        .frame(width: 28, height: 24)
                    
                    Text(viewModel.commentsCountDescription)
                        .font(.body)
                }
            }
            Button {} label: {
                HStack {
                    Image(systemName: "arrow.2.squarepath")
                        .resizable()
                        .frame(width: 28, height: 24)
                    
                    Text(viewModel.repostsCountDescription)
                        .font(.body)
                }
            }
            Button {} label: {
                HStack {
                    Image(systemName: "paperplane")
                        .resizable()
                        .frame(width: 28, height: 24)
                    
                    
                    Text(viewModel.sharesCountDescription)
                        .font(.body)
                }
            }
            Spacer()
            Button {} label: {
                Image(systemName: "bookmark")
                    .resizable()
                    .frame(width: 22, height: 24)
            }
        }
    }
    
    private var authorView: some View {
        HStack(spacing: 10) {
            authorImageView
            
            Text(viewModel.authorName)
                .font(.subheadline)
                .bold()
            
            Spacer()
            
            Image(systemName: "ellipsis")
                .font(.title3)
        }
        .padding(.horizontal, 10)
    }
    
    private var authorImageView: some View {
        ZStack {
            LinearGradient(colors: [.yellow, .red, .blue], startPoint: UnitPoint(x: 0, y: 1), endPoint: UnitPoint(x: 1, y: 0))
            
            Image(viewModel.authorImageName)
                .resizable()
                .frame(width: 30, height: 30)
                .clipShape(Circle())
        }
        .onTapGesture {
            viewModel.authorImageAnimationTrigger.toggle()
        }
        .frame(width: 35, height: 35)
        .clipShape(Circle())
        .phaseAnimator([false, true], trigger: viewModel.authorImageAnimationTrigger) { content, phase in
            content
                .scaleEffect(phase ? 1.1 : 1.0)
        } animation: { phase in
            switch phase {
            case true:
                return .bouncy
                
            case false:
                return .default
            }
        }
    }
}

// MARK: - Previews

#Preview("dark mode") {
    let viewModel = PostViewModel(isLiked: true, imageName: "image_1", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "Just now", likesCount: 10, commentsCount: 5, repostsCount: 3, sharesCount: 21, description: "Who doesn't like a good matcha?")

    PostView(viewModel: viewModel)
        .preferredColorScheme(.dark)
}

#Preview("light mode") {
    let viewModel = PostViewModel(isLiked: true, imageName: "image_1", authorName: "sasha1.username", authorImageName: "image_user", datePosted: "Just now", likesCount: 10, commentsCount: 5, repostsCount: 3, sharesCount: 21, description: "Who doesn't like a good matcha?")

    PostView(viewModel: viewModel)
        .preferredColorScheme(.light)
}

/*
 //            .keyframeAnimator(initialValue: viewModel.animationValues) { content, value in
 //                /// in this closure content is a proxy for the modified view
 //                content
 //                    .rotationEffect(value.angle)
 //                    .scaleEffect(value.scale)
 //                    .position(value.position)
 //                    .opacity(value.opacity)
 //                    /// new way to apply gradient as a background colour! rather than 'masking' a view
 //                    .foregroundStyle(value.backgroundGradint)
 //                    .clipped()
 //
 //            } keyframes: { _ in
 //                KeyframeTrack(\.scale) {
 //                    LinearKeyframe(2.0, duration: 0.2)
 //                    LinearKeyframe(4.0, duration: 0.2)
 //                    SpringKeyframe(6.0, duration: 0.6, spring: .bouncy)
 //                }
 //
 //                KeyframeTrack(\.position) {
 //                    LinearKeyframe(CGPoint(x: 150, y: 0), duration: 0.9)
 //                    LinearKeyframe(CGPoint(x: 200, y: 200), duration: 0.1)
 //                }
 //
 //                KeyframeTrack(\.angle) {
 //                    LinearKeyframe(.degrees(20), duration: 0.4)
 //                    SpringKeyframe(.degrees(-20), duration: 0.6, spring: .smooth)
 //                }
 //            }
 */
