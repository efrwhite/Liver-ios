//
//  WelcomePageView.swift
//  liveliverdonor
//
//  Created by Kel on 11/7/26.
//

import CoreData
import SwiftUI

struct WelcomePageView: View {
    @FetchRequest var fetchRequest: FetchedResults<Account>
    
    init(filter: String) {
        _fetchRequest = FetchRequest<Account>(sortDescriptors: [], predicate: NSPredicate(format: "hashID == %@", filter))
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color(Color.backgroundPrimary)
                    .edgesIgnoringSafeArea(.all)
                VStack(spacing: 0) {
                    ZStack {
                        Color(Color.backgroundSecondary)
                            .edgesIgnoringSafeArea(.all)
                            .frame(maxHeight: AppConfiguration.headHeight)
                        VStack(
                            alignment: .leading,
                            spacing: AppConfiguration.mediumSpace,
                        ) {
                            Text(NSLocalizedString("welcome", comment: "")).font(.headline)
                            if let name = fetchRequest.first?.fullName {
                                Text(name).font(.title)
                            }
                        }.foregroundStyle(Color.backgroundTertiary)
                            .padding([.leading, .trailing], AppConfiguration.mediumSpace)
                            .frame(maxWidth: .infinity, maxHeight: AppConfiguration.headHeight, alignment: .leading)
                    }
                    
                    ScrollView {
                        VStack(spacing: AppConfiguration.mediumSpace) {
                            VStack(alignment: .leading, spacing: AppConfiguration.smallSpace) {
                                Text(NSLocalizedString("whyDonate", comment: "")).font(.headline)
                                Text(NSLocalizedString("whyDonateExplanation", comment: "")).fixedSize(horizontal: false, vertical: true)
                            }
                            VStack(spacing: AppConfiguration.smallSpace) {
                                HStack {
                                    Spacer().frame(width: AppConfiguration.largeIcon)
                                    Text(NSLocalizedString("everyDonorCompletes", comment: "")).fixedSize(horizontal: false, vertical: true)
                                }.modifier(PanelStyleOutlined(padding: AppConfiguration.smallSpace))
                                HStack {
                                    Image("Robot").resizable().aspectRatio(contentMode: .fit).frame(width: AppConfiguration.largeIcon)
                                    Text(NSLocalizedString("roboticSurgery", comment: "")).fixedSize(horizontal: false, vertical: true)
                                }.modifier(PanelStyleOutlined(padding: AppConfiguration.smallSpace))
                            }
                            
                            VStack(spacing: AppConfiguration.smallSpace) {
                                NavigationLink(destination:
                                                WaysToDonatePageView()
                                ) {
                                    
                                    Text(NSLocalizedString("learnAbout", comment: ""))
                                }.buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                                NavigationLink(destination: PhasesPageView()) {
                                    Text(NSLocalizedString("checkEligibility", comment: ""))
                                }.buttonStyle(ButtonStyleOutlined(outlineColor: Color.accent))
                            }
                            Spacer()
                        }.padding(AppConfiguration.largeSpace);
                    }
                }.foregroundColor(Color.onBackground).navigationBarBackButtonHidden(true)
            }
        }
    }
}
