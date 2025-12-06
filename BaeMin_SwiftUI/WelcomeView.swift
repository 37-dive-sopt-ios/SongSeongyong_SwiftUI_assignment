//
//  WelcomeView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/6/25.
//

import SwiftUI

struct WelcomeView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            WelcomeNavigationBar()
                .padding(.top, 12)
            
            WelcomeImage()
                .padding(.top, 18)
            
            WelcomeText()
                .padding(.top, 24)
            
            UserNameText()
                .padding(.top, 16)
            
            Spacer()
            
            BackButton {
                dismiss()
            }
        }
    }
}

struct WelcomeNavigationBar: View {
    var body: some View {
        Text("대체 뼈짐 누가 시켰어??")
            .title_sb_18()
            .foregroundStyle(.baeminBlack)
    }
}

struct WelcomeImage: View {
    var body: some View {
        Image(.welcome)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity)
    }
}

struct WelcomeText: View {
    var body: some View {
        Text("환영합니다")
            .head_b_24()
            .foregroundStyle(.baeminBlack)
    }
}

struct UserNameText: View {
    var body: some View {
        Text("ㅇㅇ님 반가워요!")
            .title_sb_18()
            .foregroundStyle(.baeminBlack)
    }
}

struct BackButton: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("뒤로가기")
                .head_b_18()
                .foregroundColor(.baeminWhite)
                .frame(width: 343, height: 46)
                .background(.baeminMint500)
                .cornerRadius(4)
        }
    }
}

#Preview {
    WelcomeView()
}
