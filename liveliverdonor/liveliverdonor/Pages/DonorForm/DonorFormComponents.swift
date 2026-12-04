//
//  DonorFormComponents.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/2/26.
//

import SwiftUI

// Reusable UI components for the living liver donor screening form.
// Shared styling keeps the screens consistent and makes design updates easier.

// MARK: - Form Colors

// Shared color palette. Update these values to match the final designs.
enum DonorFormColors {
    static let green = Color(red: 0.05, green: 0.42, blue: 0.32)
    static let cream = Color(red: 0.97, green: 0.96, blue: 0.94)
    static let orange = Color(red: 0.86, green: 0.35, blue: 0.19)
    static let fieldBackground = Color(white: 0.95)
}

// MARK: - Form Header

struct DonorFormHeader: View {
    let title: String

    var body: some View {
        // Header font, spacing, and background color
        Text(title)
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 22)
            .padding(.vertical, 18)
            .background(DonorFormColors.green)
    }
}

// MARK: - Field Label

// Shared label for text fields and dropdowns.
private struct DonorFormFieldLabel: View {
    let title: String
    let isRequired: Bool

    var body: some View {
        // Field label font and color
        Text(isRequired ? "\(title) *" : title)
            .font(.subheadline)
            .foregroundStyle(.black)
    }
}

// MARK: - Text Input

struct DonorFormTextField: View {
    let title: String
    @Binding var text: String

    // Displays an asterisk without enforcing validation.
    var isRequired: Bool = false

    // Optional hint displayed inside an empty field.
    var placeholder: String = ""

    var keyboardType: UIKeyboardType = .default
    var contentType: UITextContentType? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            DonorFormFieldLabel(
                title: title,
                isRequired: isRequired
            )

            TextField(
                "",
                text: $text,
                prompt: Text(placeholder).foregroundStyle(Color.gray)
            )
            .keyboardType(keyboardType)
            .textContentType(contentType)

            // Input font and text color
            .font(.body)
            .foregroundStyle(.black)

            // Field spacing, height, background, and rounded corners
            .padding(.horizontal, 12)
            .frame(minHeight: 48)
            .background(DonorFormColors.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Field border color and thickness
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray, lineWidth: 1)
            }
            .accessibilityLabel(title)
            .accessibilityHint(isRequired ? "Required" : "")
        }
    }
}

// MARK: - Dropdown Menu

struct DonorFormDropdown: View {
    let title: String
    let options: [String]
    @Binding var selection: String

    // Displays an asterisk without enforcing validation.
    var isRequired: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            DonorFormFieldLabel(
                title: title,
                isRequired: isRequired
            )

            // Updates the selected answer when an option is tapped.
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection = option
                    }
                }
            } label: {
                ZStack(alignment: .trailing) {

                    // Dropdown text, color, and alignment
                    Text(selection.isEmpty ? "Select" : selection)
                        .font(.body)
                        .foregroundStyle(
                            selection.isEmpty ? Color.gray : Color.black
                        )
                        .frame(maxWidth: .infinity)

                        // Prevents text from overlapping the arrow.
                        .padding(.horizontal, 32)

                    // Dropdown arrow size, color, and position
                    Image(systemName: "chevron.down")
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(.black)
                        .padding(.trailing, 15)
                }

                // Dropdown height, background, and rounded corners
                .frame(minHeight: 48)
                .background(DonorFormColors.fieldBackground)
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Dropdown border color and thickness
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray, lineWidth: 1)
                }
            }
            .accessibilityLabel(title)
            .accessibilityValue(
                selection.isEmpty ? "Unanswered" : selection
            )
            .accessibilityHint(isRequired ? "Required" : "")
        }
    }
}

// MARK: - Continue Button

struct DonorFormContinueButton: View {
    var title: String = "Continue"
    let action: () -> Void

    var body: some View {
        Button(action: action) {

            // Button font, dimensions, color, and rounded corners
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(minWidth: 180, minHeight: 50)
                .padding(.horizontal, 12)
                .background(DonorFormColors.orange)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }
}
// MARK: - Continue Navigation Link

struct DonorFormContinueLink<Destination: View>: View {
    var title: String = "Continue"
    let destination: Destination

    var body: some View {
        NavigationLink(destination: destination) {

            // Match the existing Continue button styling
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(minWidth: 180, minHeight: 50)
                .padding(.horizontal, 12)
                .background(DonorFormColors.orange)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }
}
// MARK: - Component Preview

// Temporary preview for testing the appearance and behavior
// of the reusable form components.

private struct DonorFormComponentsPreview: View {
    @State private var name = ""
    @State private var phone = ""
    @State private var answer = ""

    var body: some View {
        VStack(spacing: 0) {
            DonorFormHeader(title: "Donation form")

            // Spacing between form fields
            VStack(spacing: 15) {
                DonorFormTextField(
                    title: "Full Name",
                    text: $name,
                    contentType: .name
                )

                DonorFormTextField(
                    title: "Cell phone",
                    text: $phone,
                    placeholder: "(555) 555-5555",
                    keyboardType: .phonePad,
                    contentType: .telephoneNumber
                )

                DonorFormDropdown(
                    title: "IV contrast: exposed",
                    options: ["Yes", "No", "Not sure"],
                    selection: $answer,
                    isRequired: true
                )
            }
            .padding(24)

            Spacer()

            DonorFormContinueButton {
                // Preview only. Navigation will be handled by the form views.
            }
            .padding(.bottom, 30)
        }
        .background(DonorFormColors.cream)
    }
}

#Preview {
    DonorFormComponentsPreview()
}
