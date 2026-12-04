//
//  DonorAdditionalHistoryView.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//

import SwiftUI

// MARK: - Additional Medical History and Submission

struct DonorAdditionalHistoryView: View {

    // Shared responses for the whole donor form.
    @EnvironmentObject var formData: DonorFormData

    // Preliminary dropdown options for team review.
    private let answerOptions = ["Yes", "No"]

    var body: some View {
        VStack(spacing: 0) {

            DonorFormHeader(title: "Surgical history")

            // Allows scrolling on smaller screens.
            ScrollView {

                // Adjust spacing between form fields here.
                VStack(alignment: .leading, spacing: 15) {

                    DonorFormTextField(
                        title: "Other hospital admissions",
                        text: $formData.otherHospitalAdmissions
                    )

                    multilineField(
                        title: "Other medical issues",
                        text: $formData.otherMedicalIssues
                    )

                    multilineField(
                        title: "Reasons for wanting to donate",
                        text: $formData.reasonsForDonation
                    )

                    // Information explained subsection heading.
                    Text("Information we've explained")
                        .font(.subheadline)
                        .foregroundStyle(DonorFormColors.green)
                        .padding(.top, 8)

                    // Compact dropdown rows.
                    informationRow(
                        title: "Donor criteria",
                        selection: $formData.donorCriteriaExplained,
                        isRequired: true
                    )

                    informationRow(
                        title: "Required testing",
                        selection: $formData.requiredTestingExplained,
                        isRequired: true
                    )

                    informationRow(
                        title: "Admission for surgery",
                        selection: $formData.admissionForSurgeryExplained
                    )

                    informationRow(
                        title: "Procedure and risks",
                        selection: $formData.procedureAndRisksExplained,
                        isRequired: true
                    )

                    informationRow(
                        title: "Hospital stay",
                        selection: $formData.hospitalStayExplained,
                        isRequired: true
                    )

                    informationRow(
                        title: "Follow-up appointments",
                        selection: $formData.followUpAppointmentsExplained,
                        isRequired: true
                    )

                    informationRow(
                        title: "Time off from work",
                        selection: $formData.timeOffWorkExplained,
                        isRequired: true
                    )
                }

                // Form margins
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)

            // Submit button placement and styling.
            Button {
                // Submission functionality will be integrated later.
            } label: {
                Text("Submit")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(minWidth: 180, minHeight: 50)
                    .padding(.horizontal, 12)
                    .background(DonorFormColors.orange)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 10)
                    )
            }
            .buttonStyle(.plain)
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .background(DonorFormColors.cream)
    }

    // MARK: - Multiline Text Field

    private func multilineField(
        title: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {

            Text(title)
                .font(.subheadline)
                .foregroundStyle(.black)

            // Adjust text area height and appearance here.
            TextEditor(text: text)
                .font(.body)
                .foregroundStyle(.black)
                .scrollContentBackground(.hidden)
                .padding(8)
                .frame(height: 110)
                .background(DonorFormColors.fieldBackground)
                .clipShape(
                    RoundedRectangle(cornerRadius: 10)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.6), lineWidth: 1)
                )
                .accessibilityLabel(title)
        }
    }

    // MARK: - Compact Information Dropdown

    private func informationRow(
        title: String,
        selection: Binding<String>,
        isRequired: Bool = false
    ) -> some View {
        HStack(spacing: 12) {

            Text(isRequired ? "\(title) *" : title)
                .font(.subheadline)
                .foregroundStyle(.black)

            Spacer(minLength: 8)

            Menu {
                ForEach(answerOptions, id: \.self) { option in
                    Button(option) {
                        selection.wrappedValue = option
                    }
                }
            } label: {
                HStack {

                    Spacer(minLength: 0)

                    Text(
                        selection.wrappedValue.isEmpty
                        ? "Select"
                        : selection.wrappedValue
                    )
                    .foregroundStyle(
                        selection.wrappedValue.isEmpty
                        ? Color.gray
                        : Color.black
                    )

                    Spacer(minLength: 0)

                    Image(systemName: "chevron.down")
                        .font(.system(size: 12))
                        .foregroundStyle(.black)
                }

                // Adjust compact dropdown dimensions here.
                .font(.subheadline)
                .padding(.horizontal, 12)
                .frame(width: 120, height: 44)
                .background(DonorFormColors.fieldBackground)
                .clipShape(
                    RoundedRectangle(cornerRadius: 10)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.6), lineWidth: 1)
                )
            }
            .accessibilityLabel(title)
            .accessibilityValue(
                selection.wrappedValue.isEmpty
                ? "Not selected"
                : selection.wrappedValue
            )
            .accessibilityHint(isRequired ? "Required" : "")
        }
    }
}

// MARK: - Preview

#Preview {
    DonorAdditionalHistoryView()
        .environmentObject(DonorFormData())
}
