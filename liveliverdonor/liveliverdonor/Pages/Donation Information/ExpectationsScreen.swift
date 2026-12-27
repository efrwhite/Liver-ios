
import SwiftUI

struct ExpectationsScreen: View {
    
    var body: some View {
        
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            VStack() {
                ZStack {
                    Color(Color.backgroundSecondary)
                        .edgesIgnoringSafeArea(.all)
                        .frame(maxHeight: AppConfiguration.headHeight)
                    VStack(
                        spacing: AppConfiguration.smallSpace,
                    ) {
                        Text("Once you are medically cleared, here is what to expect, from scheduling your surgery through long-term recovery.")
                    }.foregroundStyle(Color.backgroundTertiary)
                        .padding([.leading, .trailing], AppConfiguration.smallSpace)
                        .frame(maxWidth: .infinity, maxHeight: AppConfiguration.headHeight)
                }
                
                ScrollView {
                    VStack(spacing: AppConfiguration.mediumSpace) {
                        
                        // Timeline labels
                        HStack(spacing: AppConfiguration.smallSpace) {
                            timelineLabel("OR Date")
                            timelineLabel("In the OR")
                            timelineLabel("Waking up")
                            timelineLabel("Discharge")
                        }
                        
                        VStack(spacing: AppConfiguration.smallSpace) {
                            informationCard(
                                title: "In the operating room",
                                description: "Surgery typically runs 4–6 hours, timed closely with the recipient's procedure. Robotic Technique is used when appropriate to minimize incisions.",
                                borderColor: Color.error
                            )
                            
                            informationCard(
                                title: "Waking up & early recovery",
                                description: "Pain is managed with medication and typically improves day by day. Most donors are walking within 24 hours and go home in 5–7 days.",
                                borderColor: Color.backgroundSecondary
                            )
                            
                            informationCard(
                                title: "How is the recipient doing?",
                                description: "Your coordinator can share general updates on the recipient's recovery, within the limits of their privacy.",
                                borderColor: Color.error
                            )
                            
                            informationCard(
                                title: "Long-term outlook",
                                description: "Your liver regrows to near-full size within a few months. Most donors return to full activity, with periodic follow-up visits.",
                                borderColor: Color.backgroundSecondary
                            )
                        }
                        
                        NavigationLink(destination: PrivacyScreen2()) {
                            Text("Next : Privacy and confidentiality")
                        }.buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                    }.padding(AppConfiguration.largeSpace)
                }
            }
            .background(Color.backgroundPrimary)
            .foregroundStyle(Color.onBackground)
        }
    }

    private func timelineLabel(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 13))
            .frame(maxWidth: .infinity)
            .frame(height: 88, alignment: .bottom)
            .padding(.bottom, 8)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .overlay {
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.disabled, lineWidth: 1)
            }
    }

    private func informationCard(
        title: String,
        description: String,
        borderColor: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 17, weight: .medium))

            Text(description)
                .font(.system(size: 16))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(borderColor, lineWidth: 1)
        }
    }
        
}

#Preview {
        ExpectationsScreen()
}
