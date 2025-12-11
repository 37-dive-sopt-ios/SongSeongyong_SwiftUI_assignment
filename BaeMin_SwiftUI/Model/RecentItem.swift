//
//  RecentItem.swift
//  BaeMin_SwiftUI
//
//  Created by Antigravity on 12/12/25.
//

import Foundation

struct RecentItem: Identifiable {
    let id = UUID()
    let storeName: String
    let rating: String
    let deliveryTime: String
    let isFreeDelivery: Bool
    
    static let sampleData: [RecentItem] = [
        RecentItem(storeName: "레전드 고기한상", rating: "5.0", deliveryTime: "31~46분", isFreeDelivery: true),
        RecentItem(storeName: "맛있는 김밥집", rating: "4.9", deliveryTime: "20~30분", isFreeDelivery: true),
        RecentItem(storeName: "황금돈까스", rating: "4.8", deliveryTime: "25~35분", isFreeDelivery: false),
        RecentItem(storeName: "엽기떡볶이", rating: "4.7", deliveryTime: "30~40분", isFreeDelivery: true),
        RecentItem(storeName: "새마을식당", rating: "4.9", deliveryTime: "35~50분", isFreeDelivery: false),
        RecentItem(storeName: "교촌치킨", rating: "4.8", deliveryTime: "40~55분", isFreeDelivery: true),
        RecentItem(storeName: "이삭토스트", rating: "4.6", deliveryTime: "15~25분", isFreeDelivery: true)
    ]
}
