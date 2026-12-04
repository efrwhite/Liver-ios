//
//  DonorLifestyleView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI

// MARK: - Lifestyle and Liver

struct DonorLifestyleView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Lifestyle and liver")

            // Scrollable form content
            ScrollView {

                // Adjust spacing between dropdowns here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Diabetes",
                        options: answerOptions,
                        selection: $formData.diabetes,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Family history of diabetes",
                        options: answerOptions,
                        selection: $formData.familyHistoryDiabetes,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Tobacco",
                        options: answerOptions,
                        selection: $formData.tobacco,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Alcohol",
                        options: answerOptions,
                        selection: $formData.alcohol,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Recreational drugs",
                        options: answerOptions,
                        selection: $formData.recreationalDrugs
                    )

                    DonorFormDropdown(
                        title: "Hepatitis",
                        options: answerOptions,
                        selection: $formData.hepatitis,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Family history of liver disease",
                        options: answerOptions,
                        selection: $formData.familyHistoryLiverDisease,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to heart, lungs and blood
            DonorFormContinueLink(
                destination: DonorHeartLungsView()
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
    DonorLifestyleView()
        .environmentObject(DonorFormData())
}
