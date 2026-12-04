//
//  DonorFormView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Donor Form Entry Point

struct DonorFormView: View {

    // Creates one shared data object for the entire form.
    // Responses are retained while navigating between screens.
    @StateObject private var formData = DonorFormData()

    var body: some View {

        // Start with the donor and recipient information screen.
        // Pass the shared responses to the form views.
        DonorInformationView()
            .environmentObject(formData)
    }
}

// MARK: - Preview

#Preview {
    NavigationView {
        DonorFormView()
    }
}
