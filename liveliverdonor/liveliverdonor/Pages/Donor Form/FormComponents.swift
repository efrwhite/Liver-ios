//
//  DonorFormComponents.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/2/26.
//

import SwiftUI

struct DonorFormDropdown: View {
    let options: [String]
    @Binding var selection: String
    @State var selected: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {

            // Updates the selected answer when an option is tapped.
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection = option
                        selected = option
                    }
                }
            } label: {
                ZStack(alignment: .trailing) {

                    // Dropdown text, color, and alignment
                    Text(selected ?? (selection.isEmpty ? "Select" : selection))
                        .font(.body)
                        .foregroundStyle(
                            selection.isEmpty && selected == nil ? Color.disabled : Color.black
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
                .background(Color.backgroundTertiary)
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Dropdown border color and thickness
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.disabled, lineWidth: 1)
                }
            }
        }
    }
}

