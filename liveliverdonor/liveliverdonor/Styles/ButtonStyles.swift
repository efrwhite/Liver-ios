//
//  ButtonStyles.swift
//  liveliverdonor
//
//  Created by Kel on 9/20/26.
//

import SwiftUI

struct ButtonStyleOutlined: ButtonStyle {
    var outlineColor = Color.backgroundSecondary;
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .padding(10)
            .cornerRadius(.infinity)
            .foregroundStyle(outlineColor)
            .overlay(
                RoundedRectangle(cornerRadius: .infinity)
                    .stroke(
                        outlineColor, lineWidth: 2))
    }
}

struct ButtonStyleFilled: ButtonStyle {
    var backgroundColor = Color.backgroundSecondary;
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(backgroundColor)
            .foregroundColor(Color.backgroundPrimary)
            .cornerRadius(.infinity)
    }
}
