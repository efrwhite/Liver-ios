//
//  DonorKidneyImmuneView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Kidney, Immune and Infection

struct DonorKidneyImmuneView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Kidney, immune and infection")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Renal disease",
                        options: answerOptions,
                        selection: $formData.renalDisease,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Family history of renal disease",
                        options: answerOptions,
                        selection: $formData.familyHistoryRenalDisease,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Lupus",
                        options: answerOptions,
                        selection: $formData.lupus,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Family history of lupus",
                        options: answerOptions,
                        selection: $formData.familyHistoryLupus,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "TB",
                        options: answerOptions,
                        selection: $formData.tuberculosis,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "HIV",
                        options: answerOptions,
                        selection: $formData.hiv,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to nervous system
            DonorFormContinueLink(
                destination: DonorNervousSystemView()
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
    DonorKidneyImmuneView()
        .environmentObject(DonorFormData())
}
