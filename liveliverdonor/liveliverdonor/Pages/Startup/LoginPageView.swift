//
//  LoginPageView.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import CoreData
import SwiftUI

struct LoginPageView: View {
    @EnvironmentObject var accountManager: AccountManager
    @State private var email: String = ""
    @State private var emailIsValid: Bool = true
    @State private var password: String = ""
    @State private var hidePassword: Bool = true
    @State private var failedAttempt: Bool = false
    @FetchRequest(entity: Account.entity(), sortDescriptors: []) private var accounts: FetchedResults<Account>
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            ScrollView {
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
                                text: $email, label: {
                                    Text(NSLocalizedString("enterEmailHint", comment: "")).foregroundColor(Color.disabled)
                                }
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
                                text: $password, label: {
                                    Text(NSLocalizedString("enterPasswordHint", comment: "")).foregroundColor(Color.disabled)
                                }
                            ).textInputAutocapitalization(.never).disableAutocorrection(true).textFieldStyle(OutlinedTextFieldStyle())
                            HStack {
                                Spacer()
                                Text(NSLocalizedString("forgotPassword", comment: ""))
                            }
                        }
                        
                        if failedAttempt {
                            Text("Incorrect email or password").modifier(PanelStyleOutlined(outlineColor: Color.error))
                        }
                        
                        Button(action: login, label: {
                            Text(NSLocalizedString("login", comment: ""))
                        })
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
    }
    
    func login() {
        let hash = hashAccount(email: email, password: password)
        for account in accounts {
            if hash == account.hashID {
                accountManager.login(id: hash)
                return
            }
        }
        failedAttempt = true
    }
}

#Preview {
    LoginPageView()
}
