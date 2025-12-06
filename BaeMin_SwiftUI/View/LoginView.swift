//
//  LoginView.swift
//  BaeMin_SwiftUI
//
//  Created by 송성용 on 12/1/25.
//

import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isLoggedIn: Bool = false

    
    private var isLoginEnabled: Bool {
        !email.isEmpty && !password.isEmpty
    }
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 0) {
                LoginNavigationBar()
                    .padding(.top, 12)
                    .padding(.bottom, 36)
                
                EmailTextField(email: $email)
                    .padding(.bottom, 12)
                PasswordTextField(password: $password)
                
                LoginButton(isEnabled: isLoginEnabled) {
                    isLoggedIn = true
                }
                    .padding(.top, 20)
                
                FindAccount()
                    .padding(.top, 32)
                Spacer()
            }
            .navigationDestination(isPresented: $isLoggedIn) {
                WelcomeView()
        }
            .onChange(of: isLoggedIn) { oldValue, newValue in
                if newValue == false {
                    email = ""
                    password = ""
                }
            }
        }
    }
}


struct LoginNavigationBar: View {
    var body: some View {
        Text("이메일 또는 아이디로 계속")
            .title_sb_18()
            .foregroundStyle(.baeminBlack)
    }
}


struct EmailTextField: View {
    @Binding var email: String
    @FocusState private var emailFieldIsFocused: Bool

    var body: some View {
        HStack {
            TextField("이메일 또는 아이디를 입력해주세요", text: $email)
                .body_r_14()
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
            
            if !email.isEmpty {
                Button(action: { email = "" }) {
                    Image(.cancle)
                }
            }
        }
        .focused($emailFieldIsFocused)
        .padding(.horizontal, 10)
        .frame(width: 343, height: 46)
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(emailFieldIsFocused ? Color.baeminBlack : Color.baeminGray200, lineWidth: 1)
        )
    }
}

struct PasswordTextField: View {
    @Binding var password: String
    @State private var isSecure: Bool = true
    @FocusState private var passwordFieldIsFocused: Bool

    var body: some View {
        HStack {
            if isSecure {
                SecureField("비밀번호", text: $password)
                    .body_r_14()
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
            } else {
                TextField("비밀번호", text: $password)
                    .body_r_14()
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
            }
            
            if !password.isEmpty {
                Button(action: { password = "" }) {
                    Image(.cancle)
                }
                
                Button(action: { isSecure.toggle() }) {
                    Image(.eyeSlash)
                }
            }
        }
        .focused($passwordFieldIsFocused)
        .padding(.horizontal, 10)
        .frame(width: 343, height: 46)
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(passwordFieldIsFocused ? Color.baeminBlack : Color.baeminGray200, lineWidth: 1)
        )
    }
}

struct LoginButton: View {
    var isEnabled: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("로그인")
                .head_b_18()
                .foregroundColor(.baeminWhite)
                .frame(width: 343, height: 46)
                .background(isEnabled ? Color(.baeminMint500) : Color(.baeminGray200))
                .cornerRadius(4)
        }
        .disabled(!isEnabled)
    }
}

struct FindAccount: View {
    var body: some View {
        HStack(spacing: 0) {
            Text("계정 찾기")
                .body_r_14()
                .foregroundStyle(.baeminBlack)
                .padding(.trailing, 4)
            
            Image(.chevronRight)
        }
    }
}


#Preview {
    LoginView()
}
