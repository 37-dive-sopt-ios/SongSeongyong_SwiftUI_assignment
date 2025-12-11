//
//  Font++.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/6/25.
//

import SwiftUI

extension Font {
    
    enum PretendardWeight {
        case regular
        case medium
        case semiBold
        case bold
        case extraBold
        
        var name: String {
            switch self {
            case .regular:   return "Pretendard-Regular"
            case .medium:    return "Pretendard-Medium"
            case .semiBold:  return "Pretendard-SemiBold"
            case .bold:      return "Pretendard-Bold"
            case .extraBold: return "Pretendard-ExtraBold"
            }
        }
    }
    
    static func pretendard(_ weight: PretendardWeight, size: CGFloat) -> Font {
        return .custom(weight.name, size: size)
    }
    
    static let head_b_24: Font = .pretendard(.bold, size: 24)
    static let head_b_18: Font = .pretendard(.bold, size: 18)
    static let head_b_16: Font = .pretendard(.bold, size: 16)
    static let head_b_14: Font = .pretendard(.bold, size: 14)
    static let title_sb_18: Font = .pretendard(.semiBold, size: 18)
    static let body_r_14: Font = .pretendard(.regular, size: 14)
    static let caption_r_14: Font = .pretendard(.regular, size: 14)
    static let caption_r_10: Font = .pretendard(.regular, size: 10)
}

extension View {
    
    func head_b_24() -> some View {
        self.font(.head_b_24)
            .tracking(24 * -0.02)
    }
    
    func head_b_18() -> some View {
        self.font(.head_b_18)
            .tracking(18 * -0.02)
    }
    
    func head_b_16() -> some View {
        self.font(.head_b_16)
            .tracking(16 * -0.02)
    }
    
    func head_b_14() -> some View {
        self.font(.head_b_14)
            .tracking(14 * -0.02)
    }
    
    func title_sb_18() -> some View {
        self.font(.title_sb_18)
            .tracking(18 * -0.03)
    }
    
    func body_r_14() -> some View {
        self.font(.body_r_14)
            .tracking(14 * -0.04)
    }
    
    func caption_r_14() -> some View {
        self.font(.caption_r_14)
            .tracking(14 * -0.04)
    }
    
    func caption_r_10() -> some View {
        self.font(.caption_r_10)
            .tracking(10 * -0.04)
    }
}
