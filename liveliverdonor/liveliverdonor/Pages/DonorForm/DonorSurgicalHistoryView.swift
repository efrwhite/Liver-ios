//
//  DonorSurgicalHistoryView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Surgical History

struct DonorSurgicalHistoryView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Surgical history")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Previous upper abdominal surgery",
                        options: answerOptions,
                        selection: $formData.upperAbdominalSurgery,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Previous lower abdominal surgery",
                        options: answerOptions,
                        selection: $formData.lowerAbdominalSurgery,
                        isRequired: true
                    )

                    DonorFormTextField(
                        title: "Other surgeries",
                        text: $formData.otherSurgeries,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to optional screening
            DonorFormContinueLink(
                destination: DonorPregnancyScreeningView()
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
    DonorSurgicalHistoryView()
        .environmentObject(DonorFormData())
}
