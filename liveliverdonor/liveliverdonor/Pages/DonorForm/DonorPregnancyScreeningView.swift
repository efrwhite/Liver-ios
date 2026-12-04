//
//  DonorPregnancyScreeningView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Optional Pregnancy History and Screening

struct DonorPregnancyScreeningView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Preliminary dropdown options for team review.
    private let answerOptions = ["Yes", "No", "Not sure"]

    private let menopausalOptions = [
        "Premenopausal",
        "Perimenopausal",
        "Postmenopausal",
        "Not sure",
        "Not applicable"
    ]

    private let birthControlOptions = [
        "None",
        "Birth control pills",
        "IUD",
        "Implant",
        "Injection",
        "Barrier method",
        "Other",
        "Not applicable"
    ]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Surgical history")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    // Optional section information box.
                    Text("Answer if this applies to you, or skip the step. Everything here is optional.")
                        .font(.subheadline)
                        .foregroundStyle(DonorFormColors.green)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(
                            Color(red: 0.89, green: 0.98, blue: 0.89)
                        )
                        .clipShape(
                            RoundedRectangle(cornerRadius: 10)
                        )

                    DonorFormDropdown(
                        title: "Menopausal status",
                        options: menopausalOptions,
                        selection: $formData.menopausalStatus
                    )

                    // Pregnancy history subsection heading.
                    Text("Pregnancy history")
                        .font(.subheadline)
                        .foregroundStyle(DonorFormColors.green)
                        .padding(.top, 4)

                    DonorFormDropdown(
                        title: "Raised blood pressure",
                        options: answerOptions,
                        selection: $formData.pregnancyHighBloodPressure
                    )

                    DonorFormDropdown(
                        title: "Raised blood sugar",
                        options: answerOptions,
                        selection: $formData.pregnancyHighBloodSugar
                    )

                    DonorFormDropdown(
                        title: "Protein in urine",
                        options: answerOptions,
                        selection: $formData.pregnancyProteinInUrine
                    )

                    // Screening subsection heading.
                    Text("Screening")
                        .font(.subheadline)
                        .foregroundStyle(DonorFormColors.green)
                        .padding(.top, 4)

                    DonorFormDropdown(
                        title: "Any abnormal Paps?",
                        options: answerOptions,
                        selection: $formData.abnormalPaps
                    )

                    DonorFormDropdown(
                        title: "Any abnormal mammograms?",
                        options: answerOptions,
                        selection: $formData.abnormalMammograms
                    )

                    DonorFormDropdown(
                        title: "Birth control method",
                        options: birthControlOptions,
                        selection: $formData.birthControlMethod
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Side-by-side Continue and Skip buttons.
            // Adjust button spacing, dimensions and colors here.
            // Continue and skip navigation to the final form screen
            HStack(spacing: 16) {

                NavigationLink(
                    destination: DonorAdditionalHistoryView()
                        .environmentObject(formData)
                ) {
                    Text("Continue")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(DonorFormColors.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)

                NavigationLink(
                    destination: DonorAdditionalHistoryView()
                        .environmentObject(formData)
                ) {
                    Text("Skip this step")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(DonorFormColors.green)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 24)
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .background(DonorFormColors.cream)
    }
}

// MARK: - Preview

#Preview {
    DonorPregnancyScreeningView()
        .environmentObject(DonorFormData())
}
