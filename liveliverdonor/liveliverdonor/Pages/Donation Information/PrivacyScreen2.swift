
import CoreData
import SwiftUI

struct PrivacyScreen2: View {
    @State private var understandsPrivacy = false
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            VStack() {
                ZStack {
                    Color(Color.backgroundSecondary)
                        .edgesIgnoringSafeArea(.all)
                        .frame(maxHeight: 140)
                    VStack(
                        spacing: AppConfiguration.smallSpace,
                    ) {
                        Image(systemName: "lock")
                            .font(.system(size: AppConfiguration.largeIcon)).modifier(PanelStyleFilledCircle(size: AppConfiguration.largeIcon,
                                                                                                             backgroundColor: Color.accent))
                        Text("Privacy, first and always").font(.system(size: 20, weight: .semibold))
                        Text("Your entire Evaluation is 100% confidential").font(.system(size: 14))
                    }.foregroundStyle(Color.backgroundTertiary)
                        .padding([.leading, .trailing], AppConfiguration.smallSpace)
                        .frame(maxWidth: .infinity, maxHeight: 140)
                }
                ScrollView {
                    VStack(spacing: AppConfiguration.largeSpace) {
                        VStack(spacing: AppConfiguration.smallSpace) {
                            privacyCard(
                                icon: "eye.slash",
                                description: "The recipient will never see your medical results or test details.",
                                borderColor: Color.error,
                                iconColor: Color.backgroundSecondary
                            )
                            
                            privacyCard(
                                icon: "arrow.uturn.backward.circle",
                                description: "You can step away at any time, for any reason. The recipient will not be told why or that you withdrew.",
                                borderColor: Color.backgroundSecondary,
                                iconColor: Color.accent
                            )
                            
                            privacyCard(
                                icon: "square.and.arrow.up",
                                description: "If you want the recipient to know something, that's always your choice to share. We won't disclose it on your behalf.",
                                borderColor: Color.error,
                                iconColor: Color.backgroundSecondary
                            )
                        }
                        Button {
                            understandsPrivacy.toggle()
                        } label: {
                            HStack(spacing: 14) {
                                Image(systemName: understandsPrivacy
                                      ? "checkmark.square.fill"
                                      : "square")
                                .font(.system(size: 22))
                                
                                Text("I understand my evaluation is confidential.")
                                    .font(.system(size: 13))
                                
                                Spacer(minLength: 0)
                            }
                            .foregroundStyle(.black)
                            .padding(.horizontal, 16)
                            .frame(height: 42)
                            .background(Color.backgroundTertiary)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .overlay {
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.backgroundSecondary, lineWidth: 1)
                            }
                        }
                        
                        NavigationLink(destination: MapScreen()) {
                            Text("Continue to contact the team")
                        }.buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent)).opacity(understandsPrivacy ? 1.0 : 0.5)
                        .disabled(!understandsPrivacy)
                    }.padding(AppConfiguration.largeSpace);
                }.foregroundColor(Color.onBackground)
            }
        }
    }

    private func privacyCard(
        icon: String,
        description: String,
        borderColor: Color,
        iconColor: Color
    ) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 26, weight: .medium))
                .foregroundStyle(iconColor)
                .frame(width: 40)

            Text(description)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.black)

            Spacer(minLength: 0)
        }.modifier(PanelStyleOutlined(outlineColor: borderColor))
    }
}
#Preview {
    PrivacyScreen2()
}
