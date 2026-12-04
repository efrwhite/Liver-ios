//
//  DonorFormData.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI
import Combine
// MARK: - Shared Donor Form Data

// Temporarily holds responses from all four donor form screens.
// Database integration will be handled separately.

class DonorFormData: ObservableObject {

    // MARK: - Donor and Recipient Information

    @Published var fullName = ""
    @Published var donorMRN = ""
    @Published var donorBloodType = ""
    @Published var recipientName = ""
    @Published var recipientMRN = ""
    @Published var recipientBloodType = ""
    @Published var relationship = ""

    // MARK: - Personal Information

    @Published var address = ""
    @Published var cellPhone = ""
    @Published var socialSecurityNumber = ""
    @Published var height = ""
    @Published var weight = ""
    @Published var maritalStatus = ""
    @Published var dateOfBirth = ""
    @Published var race = ""
    @Published var occupation = ""
    @Published var jobLifting = ""

    // MARK: - Allergies and Exposures

    @Published var ivContrastExposed = ""
    @Published var ivContrastAllergic = ""
    @Published var betadineExposed = ""
    @Published var betadineAllergic = ""
    @Published var shellfishExposed = ""
    @Published var shellfishAllergic = ""
    @Published var claustrophobic = ""

    // MARK: - Lifestyle and Liver

    @Published var diabetes = ""
    @Published var familyHistoryDiabetes = ""
    @Published var tobacco = ""
    @Published var alcohol = ""
    @Published var recreationalDrugs = ""
    @Published var hepatitis = ""
    @Published var familyHistoryLiverDisease = ""
}
