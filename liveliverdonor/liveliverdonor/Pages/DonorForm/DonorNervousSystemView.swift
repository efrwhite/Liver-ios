//
//  DonorNervousSystemView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Nervous System, Cancer, Mental Health and Work

struct DonorNervousSystemView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(
                title: "Nervous system, cancer, mental health, work"
            )

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Seizures",
                        options: answerOptions,
                        selection: $formData.seizures,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Cancer",
                        options: answerOptions,
                        selection: $formData.cancer,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Family history of cancer",
                        options: answerOptions,
                        selection: $formData.familyHistoryCancer,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Depression or psychiatric history",
                        options: answerOptions,
                        selection: $formData.psychiatricHistory
                    )

                    DonorFormDropdown(
                        title: "Occupational injuries",
                        options: answerOptions,
                        selection: $formData.occupationalInjuries,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to HIV risk
            DonorFormContinueLink(
                destination: DonorHIVRiskView()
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
    DonorNervousSystemView()
        .environmentObject(DonorFormData())
}
