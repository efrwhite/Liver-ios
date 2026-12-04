//
//  DonorHIVRiskView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - HIV Risk

struct DonorHIVRiskView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Shared dropdown options.
    private let answerOptions = ["Yes", "No", "Not sure"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "HIV risk")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormDropdown(
                        title: "Transfusions",
                        options: answerOptions,
                        selection: $formData.transfusions
                    )

                    DonorFormDropdown(
                        title: "Sexual risk factors",
                        options: answerOptions,
                        selection: $formData.sexualRiskFactors,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "Tattoos or body piercing",
                        options: answerOptions,
                        selection: $formData.tattoosOrPiercings,
                        isRequired: true
                    )

                    DonorFormDropdown(
                        title: "IV drug use",
                        options: answerOptions,
                        selection: $formData.ivDrugUse,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to medications
            DonorFormContinueLink(
                destination: DonorMedicationsView()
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
    DonorHIVRiskView()
        .environmentObject(DonorFormData())
}
