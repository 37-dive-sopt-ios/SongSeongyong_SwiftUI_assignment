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




#Preview {
    HomeView()
}
