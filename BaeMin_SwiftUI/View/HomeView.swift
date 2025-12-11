//
//  HomeView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/6/25.
//

import SwiftUI

struct HomeView: View {
    @State private var oldYOffset: CGFloat = 0
    @State private var isUpScroll: Bool = false
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                HomeNavigation(isUpScroll: $isUpScroll)
                    .padding(.top, 9)
                
                SearchTextField()
                    .padding(.top, 10)
                    .padding(.bottom, 6)
            }
            .background(Color(.baeminWhite))
            
            ScrollView {
                VStack(spacing: 0) {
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
                    
                    MartGrid()
                        .padding(.top, 21)
                        .padding(.leading, 16)
                    
                    ColorBannerView()
                        .padding(.top, 16)
                    
                    RankGrid()
                        .padding(.top, 10)
                    
                    RecentGrid()
                }
            }
            .onScrollPhaseChange { _, newPhase, context in
                let currentYOffset = context.geometry.contentOffset.y
                
                if currentYOffset > oldYOffset && newPhase != .idle {
                    self.isUpScroll = true
                } else if currentYOffset < oldYOffset && newPhase != .idle {
                    self.isUpScroll = false
                }
                self.oldYOffset = currentYOffset
            }
            .scrollBounceBehavior(.basedOnSize)
        }
    }
}


struct HomeNavigation: View {
    @Binding var isUpScroll: Bool
    @State private var barHeight: CGFloat = 26
    @State private var opacity: Double = 1.0
    
    private let originalHeight: CGFloat = 26
    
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
        .frame(height: barHeight)
        .opacity(opacity)
        .clipped()
        .onChange(of: isUpScroll) { _, newValue in
            withAnimation(.easeInOut(duration: 0.1)) {
                barHeight = newValue ? 0 : originalHeight
                opacity = newValue ? 0.0 : 1.0
            }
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
            
            Divider()
                .padding(.horizontal, 16)
            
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

struct MartGrid: View {
    let rows = [
        GridItem(.fixed(74))
    ]

    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: rows, spacing: 9) {
                ForEach(0...6, id: \.self) { _ in
                    VStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(.baeminBackgroundWhite))
                            .frame(width: 58, height: 58)
                        
                        Text("이마트")
                            .caption_r_14()
                    }           .foregroundColor(.baeminBlack)
                }
            }
        }
    }
}

struct ColorBannerView: View {
    let bannerColors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]
    
    var body: some View {
        TabView {
            ForEach(bannerColors, id: \.self) { color in
                Rectangle()
                    .fill(color)
                    .frame(height: 114)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .frame(height: 114)
    }
}


struct RankGrid: View {
    let rows = [
        GridItem(.fixed(280))
    ]
    
    let items: [RankItem] = RankItem.sampleData

    var body: some View {
        ZStack(alignment: .top) {
            
            LinearGradient(
                colors: [Color(.baeminWhite), Color(.baeminGradientPurple)],
                startPoint: UnitPoint(x: 0.5, y: 0.3),
                endPoint: .top
            )
            
            
            VStack(spacing: 0) {
                HStack {
                    Text("우리 동네 한그릇 인기 랭킹")
                        .title_sb_18()
                        .foregroundStyle(.baeminWhite)
                    
                    Image(.info)
                        .resizable()
                        .frame(width: 16, height: 16)

                    
                    Spacer()
                    
                    Text("전체보기")
                        .body_r_14()
                        .foregroundStyle(.baeminWhite)
                        .padding(.trailing, -5)
                    
                    Image(.chevronRight)
                    
                }
                .padding(.top, 20)
                .padding(.leading, 16)
                .padding(.trailing, 16)
                
                ScrollView(.horizontal) {
                    LazyHGrid(rows: rows, spacing: 10) {
                        ForEach(items) { item in
                            RankItemView(item: item)
                        }
                    }
                }
            }
        }
    }
}

struct RankItemView: View {
    let item: RankItem
    
    var body: some View {
        VStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.baeminBackgroundWhite))
                .frame(width: 145, height: 145)
            
            HStack(spacing: 4) {
                Text(item.storeName)
                    .body_r_14()
                    .foregroundStyle(.baeminGray600)
                
                Image(.star)
                
                Text(item.rating)
                    .body_r_14()
                    .foregroundStyle(.baeminGray600)
                
                Text(item.reviewCount)
                    .body_r_14()
                    .foregroundStyle(.baeminGray600)
            }
            
            Text(item.menuName)
                .body_r_14()

            HStack {
                Text(item.discountPercent)
                    .head_b_14()
                    .foregroundStyle(.baeminRed)
                
                Text(item.discountedPrice)
                    .head_b_14()
            }
            
            Text(item.originalPrice)
                .body_r_14()
                .foregroundStyle(.baeminGray600)
                .strikethrough(true, color: .gray)
            
            Text(item.minOrderInfo)
                .head_b_14()
                .foregroundStyle(.baeminPurple)
        }
        .padding(.leading, 16)
        .foregroundColor(.baeminBlack)
    }
}


struct RecentGrid: View {
    let rows = [
        GridItem(.fixed(280))
    ]
    
    let items: [RecentItem] = RecentItem.sampleData

    var body: some View {
        VStack(spacing: -20) {
            HStack {
                Text("최근에 주문했어요")
                    .title_sb_18()
                
                Image(.info)
                    .resizable()
                    .frame(width: 16, height: 16)
                
                Spacer()
                
                Text("전체보기")
                    .body_r_14()
                    .padding(.trailing, -5)
                
                Image(.chevronRight)
                
            }
            .padding(.top, 20)
            .padding(.leading, 16)
            .padding(.trailing, 16)
            
            ScrollView(.horizontal) {
                LazyHGrid(rows: rows, spacing: 10) {
                    ForEach(items) { item in
                        RecentItemView(item: item)
                    }
                }
            }
        }
    }
}

struct RecentItemView: View {
    let item: RecentItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.baeminBackgroundWhite))
                .frame(width: 188, height: 126)
            
            Image(.resent)
                .padding(.top, 10)

            HStack {
                Text(item.storeName)
                    .head_b_14()
                
                Image(.star)
                
                Text(item.rating)
                    .body_r_14()
                    .foregroundStyle(.baeminGray600)
            }
            
            HStack(spacing: 0) {
                Image(.baeminMoney)
                    .resizable()
                    .frame(width: 13, height: 13)
                    .padding(.trailing, 2)
                
                Text(item.deliveryTime)
                    .body_r_14()
                
                if item.isFreeDelivery {
                    Image(.baminClub)
                        .padding(.leading, 6)
                    
                    Text("무료배달")
                        .head_b_14()
                        .foregroundStyle(.baeminPurple)
                        .padding(.leading, 1)
                }
            }
            
            HStack {
                Image(.baeminClub)
                    .resizable()
                    .frame(width: 56, height: 16)
                
                Image(.pickup)
            }
        }
        .padding(.leading, 16)
        .foregroundColor(.baeminBlack)
    }
}


#Preview {
    HomeView()
}
