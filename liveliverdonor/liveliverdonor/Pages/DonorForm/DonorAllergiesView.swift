//
//  DonorAllergiesView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI

// MARK: - Allergies and Exposures

struct DonorAllergiesView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Allergies and exposures")

            // Scrollable form content
            ScrollView {

                // Adjust spacing between dropdowns here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "IV contrast: exposed",
                        options: answerOptions,
                        selection: $formData.ivContrastExposed
                    )

                    DonorFormDropdown(
                        title: "IV contrast: allergic",
                        options: answerOptions,
                        selection: $formData.ivContrastAllergic
                    )

                    DonorFormDropdown(
                        title: "Betadine: exposed",
                        options: answerOptions,
                        selection: $formData.betadineExposed
                    )

                    DonorFormDropdown(
                        title: "Betadine: allergic",
                        options: answerOptions,
                        selection: $formData.betadineAllergic
                    )

                    DonorFormDropdown(
                        title: "Shellfish: exposed",
                        options: answerOptions,
                        selection: $formData.shellfishExposed
                    )

                    DonorFormDropdown(
                        title: "Shellfish: allergic",
                        options: answerOptions,
                        selection: $formData.shellfishAllergic
                    )

                    DonorFormDropdown(
                        title: "Claustrophobic",
                        options: answerOptions,
                        selection: $formData.claustrophobic
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to lifestyle
            DonorFormContinueLink(
                destination: DonorLifestyleView()
                    .environmentObject(formData)
            )
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .background(DonorFormColors.cream)
    }
}

// MARK: - Preview

#Preview {
    DonorAllergiesView()
        .environmentObject(DonorFormData())
}

