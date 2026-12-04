//
//  DonorMedicationsView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Medications

struct DonorMedicationsView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Medications")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Prescriptions, over-the-counter, herbs",
                        options: answerOptions,
                        selection: $formData.prescriptionsAndSupplements,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Aspirin (ASA)",
                        options: answerOptions,
                        selection: $formData.aspirin,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Birth control pills",
                        options: answerOptions,
                        selection: $formData.birthControlPills,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Hormone replacement therapy",
                        options: answerOptions,
                        selection: $formData.hormoneReplacementTherapy
                    )

                    DonorFormDropdown(
                        title: "NSAIDs",
                        options: answerOptions,
                        selection: $formData.nsaids,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Bodybuilding supplements",
                        options: answerOptions,
                        selection: $formData.bodybuildingSupplements,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Ephedra (Ma-Huang)",
                        options: answerOptions,
                        selection: $formData.ephedra,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Kava kava",
                        options: answerOptions,
                        selection: $formData.kavaKava,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Steroids",
                        options: answerOptions,
                        selection: $formData.steroids,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to surgical history
            DonorFormContinueLink(
                destination: DonorSurgicalHistoryView()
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
    DonorMedicationsView()
        .environmentObject(DonorFormData())
}
