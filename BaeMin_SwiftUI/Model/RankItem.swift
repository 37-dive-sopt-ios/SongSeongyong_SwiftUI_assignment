//
//  RankItem.swift
//  BaeMin_SwiftUI
//
//  Created by Antigravity on 12/12/25.
//

import Foundation

struct RankItem: Identifiable {
    let id = UUID()
    let storeName: String
    let rating: String
    let reviewCount: String
    let menuName: String
    let discountPercent: String
    let discountedPrice: String
    let originalPrice: String
    let minOrderInfo: String
    
    static let sampleData: [RankItem] = [
        RankItem(storeName: "짱맛보쌈집", rating: "5.0", reviewCount: "(1973)", menuName: "[든든한 한끼] 보쌈 막국수", discountPercent: "25%", discountedPrice: "12000원", originalPrice: "16,000원", minOrderInfo: "최소주문금액 없음"),
        RankItem(storeName: "맛있는족발", rating: "4.9", reviewCount: "(2341)", menuName: "[인기메뉴] 족발 세트", discountPercent: "20%", discountedPrice: "18000원", originalPrice: "22,500원", minOrderInfo: "최소주문금액 없음"),
        RankItem(storeName: "황금짜장", rating: "4.8", reviewCount: "(1523)", menuName: "[대표메뉴] 짜장면", discountPercent: "15%", discountedPrice: "6800원", originalPrice: "8,000원", minOrderInfo: "최소주문금액 12,000원"),
        RankItem(storeName: "치킨매니아", rating: "4.9", reviewCount: "(3892)", menuName: "[베스트] 후라이드 치킨", discountPercent: "30%", discountedPrice: "14000원", originalPrice: "20,000원", minOrderInfo: "최소주문금액 없음"),
        RankItem(storeName: "피자헛", rating: "4.7", reviewCount: "(2156)", menuName: "[추천] 페퍼로니 피자", discountPercent: "10%", discountedPrice: "18000원", originalPrice: "20,000원", minOrderInfo: "최소주문금액 15,000원"),
        RankItem(storeName: "명동교자", rating: "4.8", reviewCount: "(1789)", menuName: "[시그니처] 칼국수", discountPercent: "0%", discountedPrice: "9000원", originalPrice: "9,000원", minOrderInfo: "최소주문금액 없음"),
        RankItem(storeName: "한솥도시락", rating: "4.6", reviewCount: "(945)", menuName: "[인기] 제육볶음 도시락", discountPercent: "5%", discountedPrice: "7600원", originalPrice: "8,000원", minOrderInfo: "최소주문금액 없음")
    ]
}
