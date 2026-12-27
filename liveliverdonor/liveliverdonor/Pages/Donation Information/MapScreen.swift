//
//  MapScreen.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 11/6/26.
//

import SwiftUI
import MapKit

struct MapScreen: View {
    @EnvironmentObject var accountManager: AccountManager
    
    private let location = CLLocationCoordinate2D(
        latitude: 37.5407,
        longitude: -77.4290
    )
    private let teamPhoneNumber = "123456789"
    
    
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 37.5407,
                longitude: -77.4290
            ),
            span: MKCoordinateSpan(
                latitudeDelta: 0.012,
                longitudeDelta: 0.012
            )
        )
    )
    
    var body: some View {
        ZStack {
            Color(Color.backgroundPrimary)
                .edgesIgnoringSafeArea(.all)
            VStack(spacing: 0) {
                Color(Color.backgroundSecondary)
                        .edgesIgnoringSafeArea(.all)
                        .frame(maxHeight: 40)
                
                ScrollView {
                    VStack(spacing: AppConfiguration.largeSpace) {
                        Map(position: $cameraPosition) {
                            Marker(
                                "Hume-Lee Transplant Center",
                                coordinate: location
                            )
                        }
                        .frame(height: 230)
                        
                        VStack(alignment: .leading, spacing: AppConfiguration.mediumSpace) {
                            Text("Hume-Lee Transplant Center")
                                .font(.system(size: 20))
                            
                            Text("VCU Health’s Hume-Lee Transplant Center is a leading transplant center with a rich history dating back to 1957, known for its innovative research, expert medical team, excellent patient care, and 569 organ transplants performed in 2025.")
                                .font(.system(size: 16))
                                .foregroundStyle(Color.backgroundSecondary)
                        }.modifier(PanelStyleOutlined())
                        
                        VStack(spacing: AppConfiguration.smallSpace) {
                            
                            HStack(spacing: AppConfiguration.smallSpace) {
                                Button("Call team") {
                                    // TODO: Add phone functionality
                                }.buttonStyle(ButtonStyleFilled())
                                
                                Button("Message") {
                                    // TODO: add messaging
                                }.buttonStyle(ButtonStyleOutlined())
                            }
                            
                            NavigationLink(destination: DonorFormView(
                            )) {
                                Text("Fill out secure form")
                            }.buttonStyle(ButtonStyleFilled(backgroundColor: Color.accent))
                        }
                    }.padding(AppConfiguration.largeSpace).foregroundStyle(Color.onBackground)
                }
            }
        }
    }
}

#Preview {
    MapScreen()
}
