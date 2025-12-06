//
//  HomeView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/6/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            HomeNavigation()
                .padding(.top, 9)
            
            SearchTextField()
                .padding(.top, 10)
            
            Spacer()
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







#Preview {
    HomeView()
}
