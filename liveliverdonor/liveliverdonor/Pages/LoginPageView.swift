//
//  LoginPageView.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import CoreData
import SwiftUI

struct LoginPageView: View {    
    @State private var email: String = ""
    @State private var emailIsValid: Bool = true
    @State private var password: String = ""
    @State private var hidePassword: Bool = true
    @FetchRequest(entity: Account.entity(), sortDescriptors: []) private var accounts: FetchedResults<Account>
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            VStack(spacing: AppConfiguration.largeSpace)
            {
                VStack{
                    Text(NSLocalizedString("welcomeBack", comment: "")).font(.headline)
                    Text(NSLocalizedString("signInTo", comment: "")).fixedSize(horizontal: false, vertical: true)
                    Spacer()
                        .frame(height: AppConfiguration.mediumSpace)
                    Text(NSLocalizedString("login", comment: "")).font(.title).fontWeight(.bold)
                }
                VStack(alignment: .leading, spacing: AppConfiguration.mediumSpace) {
                    VStack(alignment: .leading, spacing: AppConfiguration.smallSpace) {
                        Text(NSLocalizedString("email", comment: ""))
                        TextField(
                            NSLocalizedString("enterEmailHint", comment: ""),
                            text: $email
                        ).textInputAutocapitalization(.never).disableAutocorrection(true)
                        .onChange(of: email) {
                            emailIsValid = email.isValidEmail
                        }
                        .textFieldStyle(emailIsValid ?  OutlinedTextFieldStyle() :
                                            OutlinedTextFieldStyle(outlineColor: Color.error))
                        if (!emailIsValid) {
                            Text(NSLocalizedString("emailValidationError", comment: "")).foregroundStyle(Color.error)
                        }
                    }
                    VStack(alignment: .leading, spacing: AppConfiguration.smallSpace) {
                        Text(NSLocalizedString("password", comment: ""))
                        SecureField(
                            NSLocalizedString("enterPasswordHint", comment: ""),
                            text: $password
                        ).textInputAutocapitalization(.never).disableAutocorrection(true).textFieldStyle(OutlinedTextFieldStyle())
                        HStack {
                            Spacer()
                            Text(NSLocalizedString("forgotPassword", comment: ""))
                        }
                    }
                    NavigationLink(destination: WelcomePageView()) {
                        Text(NSLocalizedString("login", comment: ""))
                    }
//                    Only move to next page if login succeeds
                    .disabled(!login())
                    .buttonStyle(ButtonStyleFilled())
                }
                VStack(spacing: AppConfiguration.mediumSpace) {
                    HStack{
                        VStack{
                            Divider().frame(height: 2).overlay(Color.backgroundSecondary)
                        }
                        Text(NSLocalizedString("or", comment: ""))
                        VStack{
                            Divider().frame(height: 2).overlay(Color.backgroundSecondary)
                        }
                    }
                    Button(action: {}) {
                        Text("Continue with Apple")
                    }.buttonStyle(ButtonStyleOutlined())
                    Button(action: {}) {
                        Text("Continue with Google")
                    }.buttonStyle(ButtonStyleOutlined()).buttonStyle(ButtonStyleOutlined())
                    Button(action: {}) {
                        Text("Continue with Facebook")
                    }.buttonStyle(ButtonStyleOutlined())
                }
            }
            .padding(AppConfiguration.largeSpace);
        }.foregroundColor(Color.onBackground)
    }
    
//    TODO: hash password, explanations when login fails
    func login() -> Bool {
        if accounts.isEmpty || !(accounts.first!.email == email) || !(accounts.first!.password == password) {
            return false
        }
        
        return true
    }
}
