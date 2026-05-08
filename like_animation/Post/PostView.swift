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

    @State private var heartFrame: CGRect = .zero
    
    @State private var likeAnimationTrigger: Bool = false
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            authorView
            imageView
            descriptionView
        }
        .coordinateSpace(name: "post_view")
        .onPreferenceChange(FramePreferenceKey.self) { value in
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
            .overlay {
                GeometryReader { geometryReader in
                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture(count: 2) { point in
                            guard viewModel.finishedAnimation else {
                                return
                            }
                            // Compute offset relative to heart button frame
                            let newX = point.x - heartFrame.midX
                            let newY = point.y - heartFrame.midY
                            
                            viewModel.onDoubleTap(offset: CGSize(width: newX, height: newY))
                            likeAnimationTrigger.toggle()
                        }
                }
            }
    }
    
    private var animatableLikeImageView: some View {
        Image(systemName: "heart.fill")
            .resizable()
            .frame(width: 28, height: 24)
            .foregroundStyle(LinearGradient(colors: [.pink, .purple], startPoint: UnitPoint(x: 1, y: 1), endPoint: UnitPoint(x: 0, y: 0)))
            .keyframeAnimator(initialValue: viewModel.animationValues, trigger: likeAnimationTrigger) { content, value in
                /// in this closure content is a proxy for the modified view
                content
                    .rotationEffect(value.angle)
                    .scaleEffect(value.scale)
                    .offset(value.offset)
                    .opacity(value.opacity)

            } keyframes: { values in
                KeyframeTrack(\.scale) {
                    SpringKeyframe(4.0, duration: 0.2, spring: .bouncy)
                    SpringKeyframe(3.0, duration: 0.2, spring: .bouncy)
                    LinearKeyframe(2.0, duration: 0.2)
                    LinearKeyframe(1.0, duration: 0.4)
                }

                KeyframeTrack(\.offset) {
                    LinearKeyframe(values.offset, duration: 0.9)
                    LinearKeyframe(.zero, duration: 0.1)
                }
                
                KeyframeTrack(\.opacity) {
                    LinearKeyframe(1, duration: 0.1)
                    LinearKeyframe(1, duration: 0.9)
                    LinearKeyframe(0, duration: 0.1)
                }

                KeyframeTrack(\.angle) {
                    SpringKeyframe(.degrees(0), duration: 0.4, spring: .smooth)
                    LinearKeyframe(.degrees(-20), duration: 0.2)
                    SpringKeyframe(.degrees(20), duration: 0.2, spring: .smooth)
                    LinearKeyframe(.degrees(0), duration: 0.2)
                }
            }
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
            animatableLikeImageView
            
            Button(action: viewModel.onLikeButtonTapped) {
                Image(systemName: viewModel.likeButtonImageName)
                    .resizable()
                    .foregroundColor(viewModel.likeButtonColor)
            }
            .frame(width: 28, height: 24)
            .modifier(FrameModifier())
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
        .frame(width: 35, height: 35)
        .clipShape(Circle())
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
