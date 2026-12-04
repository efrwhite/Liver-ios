//
//  DonorFormData.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI
import Combine

// MARK: - Shared Donor Form Data

// Temporarily holds responses from all donor form screens.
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

    // MARK: - Heart, Lungs and Blood

    @Published var coronaryArteryDisease = ""
    @Published var pulmonaryEmbolus = ""
    @Published var pulmonaryDisease = ""
    @Published var dvt = ""
    @Published var highBloodPressure = ""

    // MARK: - Kidney, Immune and Infection

    @Published var renalDisease = ""
    @Published var familyHistoryRenalDisease = ""
    @Published var lupus = ""
    @Published var familyHistoryLupus = ""
    @Published var tuberculosis = ""
    @Published var hiv = ""

    // MARK: - Nervous System, Cancer, Mental Health and Work

    @Published var seizures = ""
    @Published var cancer = ""
    @Published var familyHistoryCancer = ""
    @Published var psychiatricHistory = ""
    @Published var occupationalInjuries = ""

    // MARK: - HIV Risk

    @Published var transfusions = ""
    @Published var sexualRiskFactors = ""
    @Published var tattoosOrPiercings = ""
    @Published var ivDrugUse = ""

    // MARK: - Medications

    @Published var prescriptionsAndSupplements = ""
    @Published var aspirin = ""
    @Published var birthControlPills = ""
    @Published var hormoneReplacementTherapy = ""
    @Published var nsaids = ""
    @Published var bodybuildingSupplements = ""
    @Published var ephedra = ""
    @Published var kavaKava = ""
    @Published var steroids = ""

    // MARK: - Surgical History

    @Published var upperAbdominalSurgery = ""
    @Published var lowerAbdominalSurgery = ""
    @Published var otherSurgeries = ""

    // MARK: - Optional Pregnancy History and Screening

    @Published var menopausalStatus = ""
    @Published var pregnancyHighBloodPressure = ""
    @Published var pregnancyHighBloodSugar = ""
    @Published var pregnancyProteinInUrine = ""
    @Published var abnormalPaps = ""
    @Published var abnormalMammograms = ""
    @Published var birthControlMethod = ""

    // MARK: - Additional Medical History

    @Published var otherHospitalAdmissions = ""
    @Published var otherMedicalIssues = ""
    @Published var reasonsForDonation = ""

    // MARK: - Information Explained

    @Published var donorCriteriaExplained = ""
    @Published var requiredTestingExplained = ""
    @Published var admissionForSurgeryExplained = ""
    @Published var procedureAndRisksExplained = ""
    @Published var hospitalStayExplained = ""
    @Published var followUpAppointmentsExplained = ""
    @Published var timeOffWorkExplained = ""
}
