//
//  DonorHeartLungsView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Heart, Lungs and Blood

struct DonorHeartLungsView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Heart, lungs and blood")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Angina or coronary artery disease",
                        options: answerOptions,
                        selection: $formData.coronaryArteryDisease,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Pulmonary embolus",
                        options: answerOptions,
                        selection: $formData.pulmonaryEmbolus,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Pulmonary disease",
                        options: answerOptions,
                        selection: $formData.pulmonaryDisease,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "DVT",
                        options: answerOptions,
                        selection: $formData.dvt,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "High blood pressure",
                        options: answerOptions,
                        selection: $formData.highBloodPressure,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to kidney, immune and infection
            DonorFormContinueLink(
                destination: DonorKidneyImmuneView()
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
    DonorHeartLungsView()
        .environmentObject(DonorFormData())
}
