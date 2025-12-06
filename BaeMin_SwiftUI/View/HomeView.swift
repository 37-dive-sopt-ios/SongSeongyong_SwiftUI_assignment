//
//  HomeView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/6/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                
                    HomeNavigation()
                        .padding(.top, 9)
                    
                    SearchTextField()
                        .padding(.top, 10)
                
                
                ZStack {
                    
                    LinearGradient(
                        colors: [Color(.baeminWhite), Color(.gradient)],
                        startPoint: .top,
                        endPoint: .bottom
                    )

                    HStack {
                        ADView()
                            .padding(.leading, 16)
                            .padding(.top, 24)
                            .padding(.bottom, 40)
                    Spacer()
                    }
                    

                    }
                    .frame(maxWidth: .infinity, maxHeight: 89, alignment: .leading)
                    .padding(.top, 8)
                    .padding(.bottom)
                
                CategoryTabView()
            }
        }
    }
}


struct HomeNavigation: View {
    var body: some View {
        HStack(spacing: 0) {
            Text("우리집")
                .head_b_16()
                .padding(.trailing, 3)
                .padding(.leading, 20)
            Image(.polygon)
            
            Spacer()
            
            Image(.baeminDiscount)
                .padding(.trailing, 12)
            Image(.alarm)
                .padding(.trailing, 12)
            Image(.cart)
                .padding(.trailing, 16)
        }
    }
}

struct SearchTextField: View {
    @State private var search: String = ""

    var body: some View {
        HStack {
            TextField("찾아라! 맛있는 음식과 맛집", text: $search)
                .body_r_14()
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
            
            Image(.search)
            
        }
        .padding(.horizontal, 17)
        .frame(width: 370, height: 46)
        .overlay(
            RoundedRectangle(cornerRadius: 50)
                .stroke(Color.baeminBlack, lineWidth: 1)
        )
    }
}

struct ADView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(.bMart)
            HStack(spacing: 0) {
                Text("전상품 쿠폰팩 + 60%특가")
                    .head_b_16()
                    .padding(.trailing, 2)
                Image(.chevronRight)
            }
        }
    }
}

struct CategoryTabView: View {
    @State private var selectedTab: Int = 0
    @Namespace private var animation
    let tabs = ["음식배달", "픽업", "장보기·쇼핑", "선물하기", "혜택모아보기"]
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 17) {
                    ForEach(0..<tabs.count, id: \.self) { index in
                        VStack(spacing: 8) {
                            Text(tabs[index])
                                .head_b_18()
                                .foregroundColor(selectedTab == index ? .baeminBlack : .baeminGray300)
                            
                            if selectedTab == index {
                                Rectangle()
                                    .fill(Color.baeminBlack)
                                    .frame(height: 3)
                                    .matchedGeometryEffect(id: "underline", in: animation)
                            } else {
                                Rectangle()
                                    .fill(Color.clear)
                                    .frame(height: 3)
                            }
                        }
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                selectedTab = index
                            }
                        }
                    }
                }
                
                .padding(.horizontal, 16)
                
            }
            .clipShape(
                .rect(
                    topLeadingRadius: 16,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: 16))
            
            
            Divider()
            
            TabView(selection: $selectedTab) {
                FoodDeliveryView()
                    .tag(0)
                PickupView()
                    .tag(1)
                ShoppingView()
                    .tag(2)
                GiftView()
                    .tag(3)
                BenefitView()
                    .tag(4)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 250)
        }
        .padding(.top, 7)
        .animation(.easeInOut(duration: 0.25), value: selectedTab)
    }
}

struct FoodDeliveryView: View {
    var body: some View {
        VStack {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                CategoryItem(name: "한그릇")
                CategoryItem(name: "치킨")
                CategoryItem(name: "카페·디저트")
                CategoryItem(name: "피자")
                CategoryItem(name: "분식")
                CategoryItem(name: "고기")
                CategoryItem(name: "찜·탕")
                CategoryItem(name: "야식")
                CategoryItem(name: "패스트푸드")
                CategoryItem(name: "픽업")
            }
            .padding(16)
            
            HStack(spacing: 0) {
                Text("음식배달")
                    .head_b_14()
                Text("에서 더보기")
                    .body_r_14()
                Image(.chevronRight)
            }
        }
    }
}

struct CategoryItem: View {
    let name: String
    
    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.baeminBackgroundWhite))
                .frame(width: 58, height: 58)
            
            Text(name)
                .caption_r_14()
                .foregroundColor(.baeminBlack)
        }
    }
}

struct PickupView: View {
    var body: some View {
        Text("픽업 화면")
    }
}

struct ShoppingView: View {
    var body: some View {
        Text("장보기·쇼핑 화면")
    }
}

struct GiftView: View {
    var body: some View {
        Text("선물하기 화면")
    }
}

struct BenefitView: View {
    var body: some View {
        Text("혜택모아 화면")
    }
}


#Preview {
    HomeView()
}
