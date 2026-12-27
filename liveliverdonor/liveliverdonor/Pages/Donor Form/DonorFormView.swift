//
//  DonorFormView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI
import CoreData

struct DonorFormView: View {
    @EnvironmentObject var accountManager: AccountManager
    
    var body: some View {
        // Start with the donor and recipient information screen.
        // Pass the shared responses to the form views.
        FormInputView(formData: DonorFormData(), filter: accountManager.id!, category: 0)
        
    }
}
