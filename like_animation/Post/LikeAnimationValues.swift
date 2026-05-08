//
//  LikeAnimationValues.swift
//  like_animation
//
//  Created by Sasha Myshkina on 07/05/2024.
//

import SwiftUI

struct LikeAnimationValues {
    
    var scale = 1.0
    
    var offset = CGSize.zero
    
    var angle = Angle.zero
    
    var opacity = 0.0

    init(offset: CGSize = CGSize.zero) {
        self.offset = offset
    }
}
