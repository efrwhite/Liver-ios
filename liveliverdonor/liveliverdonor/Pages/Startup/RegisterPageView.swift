//
//  RegisterPageView.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import CoreData
import SwiftUI
import Combine

struct RegisterPageView: View {
    @Environment(\.managedObjectContext) var viewContext
    @EnvironmentObject var accountManager: AccountManager
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var email: String = ""
    @State private var emailIsValid: Bool = true
    @State private var password: String = ""
    @State private var passwordIsValid: Bool = true
    @State private var passwordIsSame: Bool = true
    @State private var passwordConfirm: String = ""
    @FetchRequest(entity: Account.entity(), sortDescriptors: []) private var accounts: FetchedResults<Account>
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all);
            ScrollView {
                VStack(spacing: AppConfiguration.largeSpace) {
                    Text(NSLocalizedString("register", comment: "")).font(.title).fontWeight(.bold)
                    VStack(
                        alignment: .leading,
                        spacing: AppConfiguration.mediumSpace
                    ) {
                        HStack {
                            VStack(
                                alignment: .leading,
                                spacing: AppConfiguration.smallSpace
                            ) {
                                Text(NSLocalizedString("firstName", comment: ""))
                                TextField(
                                    text: $firstName, label: {
                                        Text(NSLocalizedString("firstNamePlaceholder", comment: "")).foregroundColor(Color.disabled)
                                    }
                                ) .textFieldStyle(OutlinedTextFieldStyle())
                            }
                            VStack(
                                alignment: .leading,
                                spacing: AppConfiguration.smallSpace
                            ) {
                                Text(NSLocalizedString("lastName", comment: ""))
                                TextField(
                                    text: $lastName, label: {
                                        Text(NSLocalizedString("lastNamePlaceholder", comment: "")).foregroundColor(Color.disabled)
                                    }
                                ) .textFieldStyle(OutlinedTextFieldStyle())
                            }
                        }
                        VStack(
                            alignment: .leading,
                            spacing: AppConfiguration.smallSpace
                        ) {
                            Text(NSLocalizedString("email", comment: ""))
                            TextField(
                                text: $email, label: {
                                    Text(NSLocalizedString("enterEmailHint", comment: "")).foregroundColor(Color.disabled)
                                }
                            ).textInputAutocapitalization(.never).disableAutocorrection(true)
                                .onChange(of: email) {
                                    emailIsValid = email.isValidEmail
                                }
                                .textFieldStyle( OutlinedTextFieldStyle(outlineColor: emailIsValid ? Color.disabled : Color.error ))
                            if (!emailIsValid) {
                                Text(NSLocalizedString("emailValidationError", comment: "")).foregroundStyle(Color.error)
                            }
                        }
                        VStack(
                            alignment: .leading,
                            spacing: AppConfiguration.smallSpace
                        ) {
                            Text(NSLocalizedString("password", comment: ""))
                            SecureField(
                                text: $password, label: {
                                    Text(NSLocalizedString("enterPasswordHint", comment: "")).foregroundColor(Color.disabled)
                                }
                            ).textInputAutocapitalization(.never).disableAutocorrection(true)
                                .onChange(of: password) {
                                    passwordIsValid = password.isValidPassword
                                    if (!passwordConfirm.isEmpty) {
                                        passwordIsSame = password == passwordConfirm
                                    }
                                }
                                .textFieldStyle(passwordIsValid ?  OutlinedTextFieldStyle() :
                                                    OutlinedTextFieldStyle(outlineColor: Color.error))
                            if (!passwordIsValid) {
                                Text(NSLocalizedString("passwordValidationError", comment: "")).foregroundStyle(Color.error)
                            }
                        }
                        VStack(
                            alignment: .leading,
                            spacing: AppConfiguration.smallSpace
                        ) {
                            Text(NSLocalizedString("confirmPassword", comment: ""))
                            SecureField(
                                text: $passwordConfirm, label: {
                                    Text(NSLocalizedString("enterPasswordHint", comment: "")).foregroundColor(Color.disabled)
                                }
                            )
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                            .onChange(of: passwordConfirm) {
                                passwordIsSame = password == passwordConfirm
                            }
                            .textFieldStyle(passwordIsSame ?  OutlinedTextFieldStyle() :
                                                OutlinedTextFieldStyle(outlineColor: Color.error))
                            if (!passwordIsSame) {
                                Text(NSLocalizedString("passwordMatchError", comment: "")).foregroundStyle(Color.error)
                            }
                        }
                    }
                    VStack(spacing: AppConfiguration.mediumSpace){
                        Button(action: register, label: {
                            Text(NSLocalizedString("createAccount", comment: ""))
                        })
                        .buttonStyle(ButtonStyleFilled())
                        Text(LocalizedStringKey(NSLocalizedString("termsAndPolicy", comment: ""))).fixedSize(horizontal: false, vertical: true)
                    }
                }.padding(AppConfiguration.largeSpace)
            }.foregroundColor(Color.onBackground)
        }
    }
    
    func register() {
        emailIsValid = email.isValidEmail
        passwordIsValid = password.isValidPassword
        passwordIsSame = password == passwordConfirm
        // Check if inputs are valid for account creation
        if !emailIsValid || !passwordIsValid || !passwordIsSame {
            return
        }
        
        let account = Account(context: viewContext)
        if !firstName.isEmpty && !lastName.isEmpty {
            account.fullName =  firstName + " " + lastName
        }
        else if !firstName.isEmpty {
            account.fullName =  firstName
        }
        else if !lastName.isEmpty {
            account.fullName =  lastName
        }
        
        let hash = hashAccount(email: email, password: password)
        account.hashID = hash
        
        do {
            try viewContext.save()
            accountManager.login(id: hash)
        } catch {
            print("Registration error, please try again")
        }
    }
}

#Preview {
    RegisterPageView()
}
