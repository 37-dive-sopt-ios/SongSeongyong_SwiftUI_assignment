//
//  MainTabView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/9/25.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            switch selectedTab {
            case 0:
                HomeView()
            case 1:
                ShoppingTabView()
            case 2:
                FavoritesTabView()
            case 3:
                OrderHistoryTabView()
            case 4:
                MyBaeminTabView()
            default:
                HomeView()
            }
            
            Spacer()
            
            // Tab Bar
            Divider()
            HStack {
                TabBarItem(icon: "house.fill", title: "홈", isSelected: selectedTab == 0)
                    .onTapGesture { selectedTab = 0 }
                
                TabBarItem(icon: "bag", title: "장보기·쇼핑", isSelected: selectedTab == 1)
                    .onTapGesture { selectedTab = 1 }
                
                TabBarItem(icon: "heart", title: "찜", isSelected: selectedTab == 2)
                    .onTapGesture { selectedTab = 2 }
                
                TabBarItem(icon: "doc.text", title: "주문내역", isSelected: selectedTab == 3)
                    .onTapGesture { selectedTab = 3 }
                
                TabBarItem(icon: "face.smiling", title: "마이배민", isSelected: selectedTab == 4)
                    .onTapGesture { selectedTab = 4 }
            }
            .padding(.top, 8)
            .padding(.bottom, 20)
            .background(Color.white)
        }
        .ignoresSafeArea(.keyboard)
    }
}

struct TabBarItem: View {
    let icon: String
    let title: String
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(isSelected ? .baeminBlack : .baeminGray300)
            
            Text(title)
                .font(.system(size: 10))
                .foregroundColor(isSelected ? .baeminBlack : .baeminGray300)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ShoppingTabView: View {
    var body: some View {
        Text("장보기·쇼핑")
    }
}

struct FavoritesTabView: View {
    var body: some View {
        Text("찜")
    }
}

struct OrderHistoryTabView: View {
    var body: some View {
        Text("주문내역")
    }
}

struct MyBaeminTabView: View {
    var body: some View {
        Text("마이배민")
    }
}

#Preview {
    MainTabView()
}
