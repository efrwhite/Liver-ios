//
//  FormInputView.swift
//  liveliverdonor
//
//  Created by Kel Raphael on 12/22/26.
//

import SwiftUI
import CoreData
import CryptoKit

struct FormInputView: View {
    @Environment(\.managedObjectContext) var viewContext
    @State var formData: DonorFormData
    @FetchRequest var fetchRequest: FetchedResults<Account>
    @State var category: Int
    @State var filter: String
    @State var showRequirementsPrompt: Bool = false

    init(formData: DonorFormData, filter: String, category: Int) {
        _fetchRequest = FetchRequest<Account>(sortDescriptors: [], predicate: NSPredicate(format: "hashID == %@", filter))
        self.formData = formData
        self.filter = filter
        self.category = category
    }
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            VStack() {
                ZStack {
                    Color(Color.backgroundSecondary)
                        .edgesIgnoringSafeArea(.all)
                        .frame(maxHeight: 50)
                    Text(getCategory().label).font(.headline)
                }
                
                ScrollView {
                    
                    ScrollViewReader { reader in
                        
                        // Adjust spacing between form fields here.
                        VStack(alignment: .leading, spacing: AppConfiguration.smallSpace) {
                            
                            EmptyView().id(0)
                            
                            if getCategory().isSkippable {
                                Text(NSLocalizedString("skippableLabel", comment: "")).multilineTextAlignment(.center)
                                    .fixedSize(horizontal: false, vertical: true).modifier(PanelStyleFilled())
                            }
                            if showRequirementsPrompt {
                                Text("Fill in all required fields to continue.").modifier(PanelStyleOutlined(outlineColor: Color.error))
                            }
                            
                            ForEach(getCategory().keys, id: \.self) { key in
                                if let field = formData.fields[key] {
                                    if !field.label.isEmpty {
                                        Text(field.label + (field.isRequired ? " (required)" : "")).padding([.top], AppConfiguration.smallSpace)
                                    }
                                    if let options = field.options {
                                        DonorFormDropdown(options: options, selection: Binding<String>(
                                            get: { field.value },
                                            set: { formData.fields[key]!.value = $0}))
                                    } else {
                                        TextField(text: Binding<String>(
                                            get: { formData.fields[key]!.value },
                                            set: { formData.fields[key]!.value = $0}), label: { Text(field.placeholder)
                                                    .foregroundColor(Color.disabled)
                                            }
                                        )
                                        .keyboardType(field.keyboardType)
                                        .textFieldStyle( OutlinedTextFieldStyle(outlineColor: field.isRequired && showRequirementsPrompt && field.value.isEmpty ? Color.error : Color.disabled ))
                                    }
                                }
                            }
                            
                            VStack(content: {
                                HStack(content: {
                                    if category != 0 {
                                        Button(action: {
                                            withAnimation(nil) {category = category - 1
                                            }}, label:{ Text("Previous")}).buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                                    }
                                    if getCategory().isFinalPage {
                                        NavigationLink("Submit", destination: FilledPDFView(formData: formData)).buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                                    } else {
                                        Button(action: {
                                            withAnimation(nil) {
                                                if requirementsNotMet() {
                                                    showRequirementsPrompt = true
                                                    reader.scrollTo(0, anchor: .top)
                                                }
                                                else {
                                                    showRequirementsPrompt = false
                                                    savePage()
                                                    category = category + 1
                                                    reader.scrollTo(0, anchor: .top)
                                                    retrieveDonorInfo()
                                                }
                                            }
                                        }, label:{ Text(
                                            category != 0 ? "Next" : "Get started")
                                        }).buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                                    }
                                })
                                if getCategory().isSkippable {
                                    Button(action: {
                                        category = category + 1
                                        reader.scrollTo(0, anchor: .top)
                                        retrieveDonorInfo()
                                    }, label:{ Text("Skip")}).buttonStyle(ButtonStyleOutlined())
                                    
                                }
                            }).padding([.top], AppConfiguration.mediumSpace)
                            
                        }.foregroundColor(Color.onBackground).padding(AppConfiguration.largeSpace);
                    }
                }
                .scrollDismissesKeyboard(.interactively)
                .navigationBarBackButtonHidden(category != 0)
                .background(Color.backgroundPrimary)
            }
        }
    }
    
    func retrieveDonorInfo() {
        if fetchRequest.isEmpty {
            print("Error: No account found when retrieving form data")
        }
        else {
            let account = fetchRequest.first!
            for key in getCategory().keys {
                if formData.fields[key] == nil {
                    print("Error: field for \(key) does not exist")
                }
                else {
                    formData.fields[key]!.value = account.value(forKey: key) as? String ?? ""
                }
            }
        }
    }
    
    func savePage() {
        if let account = fetchRequest.first
        {
            for key in getCategory().keys {
                let value = formData.fields[key]?.value
                // Remove saved data if user deletes it
                account.setValue((value?.isEmpty ?? true) ? nil : value, forKey: key)
            }
            
            do {
                try viewContext.save()
            } catch {
                print("Error: Failed to save form data")
            }
        }
        else {
            print("Error: No account found when saving form data")
        }
    }
    
    func getCategory() -> Category {
        return formData.categories[category]!
    }
    
    func requirementsNotMet() -> Bool {
        for key in getCategory().keys {
            if let field = formData.fields[key] {
                if field.isRequired && field.value.isEmpty {
                    return true
                }
            }
        }
        return false
    }
}
