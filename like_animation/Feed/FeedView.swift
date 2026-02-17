//
//  FeedView.swift
//  like_animation
//
//  Created by Sasha Myshkina on 06/05/2024.
//

import SwiftUI

struct FeedView: View {
    
    // MARK: - Properties
    
    @State var viewModel: FeedViewModel
    
    // MARK: - Body
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 30) {
                ForEach(viewModel.postViewModels) { viewModel in
                    PostView(viewModel: viewModel)
                }
            }
        }
    }
}


// MARK: - Previews
#Preview {
    FeedView(viewModel: FeedViewModel())
}
