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
    
    var opacity: CGFloat = 0
    
    var backgroundGradint: LinearGradient {
        if scale <= 1 {
            return LinearGradient(colors: [.pink, .yellow], startPoint: UnitPoint(x: 0, y: 1), endPoint: UnitPoint(x: 1, y: 0))
        } else if (2...4).contains(scale) {
            return LinearGradient(colors: [.pink, .red], startPoint: UnitPoint(x: 1, y: 0), endPoint: UnitPoint(x: 0.5, y: 0.5))
        } else {
            return LinearGradient(colors: [.pink, .purple], startPoint: UnitPoint(x: 1, y: 1), endPoint: UnitPoint(x: 0, y: 0))
        }
    }
}
