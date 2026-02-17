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
    
    var backgroundGradint: LinearGradient {
        if scale > 1 && scale <= 3 {
            return LinearGradient(colors: [.pink, .purple], startPoint: UnitPoint(x: 1, y: 1), endPoint: UnitPoint(x: 0, y: 0))
        } else if scale > 3 {
            return LinearGradient(colors: [.red, .pink, .purple], startPoint: UnitPoint(x: 1, y: 0), endPoint: UnitPoint(x: 0, y: 0))
        } else {
            return LinearGradient(colors: [.pink, .purple], startPoint: UnitPoint(x: 1, y: 1), endPoint: UnitPoint(x: 0, y: 0))
        }
    }
    
    init(offset: CGSize = CGSize.zero) {
        self.offset = offset
    }
}
