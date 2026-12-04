//
//  DonorInformationView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Donor and Recipient Information

struct DonorInformationView: View {

    // Shared responses for the whole donor form.
    // Created once at the form's entry point and passed down.
    @EnvironmentObject var formData: DonorFormData

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Donation form")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormTextField(
                        title: "Full Name",
                        text: $formData.fullName,
                        contentType: .name
                    )

                    DonorFormTextField(
                        title: "Your MRN",
                        text: $formData.donorMRN,
                        keyboardType: .numberPad
                    )

                    DonorFormTextField(
                        title: "Your blood type",
                        text: $formData.donorBloodType
                    )

                    // Non-directed donor section note
                    Text("Skipped for non-directed donors:")
                        .font(.subheadline)
                        .foregroundStyle(.black)
                        .padding(.top, 8)

                    DonorFormTextField(
                        title: "Recipient's name",
                        text: $formData.recipientName
                    )

                    DonorFormTextField(
                        title: "Recipient's MRN",
                        text: $formData.recipientMRN,
                        keyboardType: .numberPad
                    )

                    DonorFormTextField(
                        title: "Recipient's blood type",
                        text: $formData.recipientBloodType
                    )

                    DonorFormTextField(
                        title: "Relationship to recipient",
                        text: $formData.relationship
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to personal information
            DonorFormContinueLink(
                destination: DonorPersonalInfoView()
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
    DonorInformationView()
        .environmentObject(DonorFormData())
}

