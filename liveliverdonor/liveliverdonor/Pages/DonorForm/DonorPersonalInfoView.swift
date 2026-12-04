//
//  DonorPersonalInfoView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI

// MARK: - Donor Personal Information

struct DonorPersonalInfoView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Preliminary dropdown options.
    // Options can be updated based on the team's requirements.
    private let maritalOptions = [
        "Single",
        "Married",
        "Divorced",
        "Widowed",
        "Prefer not to answer"
    ]

    private let raceOptions = [
        "American Indian or Alaska Native",
        "Asian",
        "Black or African American",
        "Native Hawaiian or Pacific Islander",
        "White",
        "Multiracial",
        "Other",
        "Prefer not to answer"
    ]

    private let occupationOptions = [
        "Employed full-time",
        "Employed part-time",
        "Self-employed",
        "Student",
        "Unemployed",
        "Retired",
        "Other"
    ]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Donation form")

            // Scrollable form content
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormTextField(
                        title: "Address",
                        text: $formData.address,
                        contentType: .fullStreetAddress
                    )

                    DonorFormTextField(
                        title: "Cell phone",
                        text: $formData.cellPhone,
                        placeholder: "(555) 555-5555",
                        keyboardType: .phonePad,
                        contentType: .telephoneNumber
                    )

                    // Prototype only. Sensitive data handling
                    // must be confirmed before production use.
                    DonorFormTextField(
                        title: "Social Security number",
                        text: $formData.socialSecurityNumber,
                        keyboardType: .numberPad
                    )

                    // Height and weight displayed side by side
                    VStack(alignment: .leading, spacing: 7) {
                        Text("Height and weight")
                            .font(.subheadline)
                            .foregroundStyle(.black)

                        // Adjust spacing between the two fields here.
                        HStack(spacing: 12) {
                            measurementField(
                                placeholder: "Height (in)",
                                text: $formData.height
                            )

                            measurementField(
                                placeholder: "Weight (lbs)",
                                text: $formData.weight
                            )
                        }
                    }

                    DonorFormDropdown(
                        title: "Marital status",
                        options: maritalOptions,
                        selection: $formData.maritalStatus
                    )

                    DonorFormTextField(
                        title: "Date of birth",
                        text: $formData.dateOfBirth,
                        placeholder: "MM/DD/YYYY"
                    )

                    DonorFormDropdown(
                        title: "Race",
                        options: raceOptions,
                        selection: $formData.race
                    )

                    DonorFormDropdown(
                        title: "Occupation",
                        options: occupationOptions,
                        selection: $formData.occupation
                    )

                    DonorFormDropdown(
                        title: "Does your job involve lifting?",
                        options: ["Yes", "No", "Not sure"],
                        selection: $formData.jobLifting
                    )
                }

                // Form margins and spacing
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Continue button placement and navigation to allergies
            DonorFormContinueLink(
                destination: DonorAllergiesView()
                    .environmentObject(formData)
            )
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .background(DonorFormColors.cream)
    }

    // MARK: - Measurement Field

    // Smaller input fields sharing the height and weight label.
    private func measurementField(
        placeholder: String,
        text: Binding<String>
    ) -> some View {
        TextField(
            "",
            text: text,
            prompt: Text(placeholder).foregroundStyle(Color.gray)
        )
        .keyboardType(.decimalPad)
        .font(.body)
        .foregroundStyle(.black)

        // Measurement field styling
        .padding(.horizontal, 12)
        .frame(minHeight: 48)
        .background(DonorFormColors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray, lineWidth: 1)
        }
        .accessibilityLabel(placeholder)
    }
}

// MARK: - Preview

#Preview {
    DonorPersonalInfoView()
        .environmentObject(DonorFormData())
}

