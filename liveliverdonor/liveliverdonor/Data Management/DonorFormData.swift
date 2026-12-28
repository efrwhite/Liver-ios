//
//  DonorFormData.swift
//  liveliverdonor
//
//  Created by Ritha Bobby Khleang on 12/4/26.
//


import SwiftUI
import Combine
import CoreData

// MARK: - Shared Donor Form Data

// Temporarily holds responses from all donor form screens.
// Database integration will be handled separately.

// Store the value of each field, and its location on the PDF form
struct Field {
    var label: String
    var value: String
    var isRequired: Bool = false
    var placeholder: String = ""
    var keyboardType: UIKeyboardType = .default
    var options: [String]?
    var circlePositions: [Position]?
    var textPosition: Position?
}

struct Position {
    let x: Int
    let y: Int
    var height: Int?
    var width: Int?
    let page: Int
}

struct Category {
    let label: String
    let keys: [String]
    var isSkippable: Bool = false
    var isFinalPage: Bool = false
}

class DonorFormData: ObservableObject {
    var categories: [Int: Category] = [
        0:Category(label: "Donor information form", keys: []),
        1: Category(label: "Donor records", keys: ["fullName", "donorMRN", "donorBloodType"]),
        2: Category(label: "Directed donation", keys: ["recipientName", "recipientMRN", "recipientBloodType", "relationship"], isSkippable: true),
        3: Category(label: "Donor personal information", keys: ["address", "homePhone", "workPhone", "cellPhone", "socialSecurityNumber", "maritalStatus", "spouseName", "dateOfBirth", "age", "heightFt", "heightIn", "weight", "race", "childrenAges", "jobLifting"]),
        4: Category(label: "Allergies", keys: ["ivContrastExposed", "ivContrastAllergic", "betadineExposed", "betadineAllergic", "shellfishExposed", "shellfishAllergic", "claustrophobic"]),
        5: Category(label: "Medical history", keys: ["diabetesYN", "diabetes", "familyHistoryDiabetesYN", "familyHistoryDiabetes", "tobaccoYN", "tobacco", "alcoholYN", "alcohol", "recreationalDrugsYN", "recreationalDrugs", "hepatitisYN", "hepatitis", "familyHistoryLiverDiseaseYN", "familyHistoryLiverDisease", "coronaryArteryDiseaseYN", "coronaryArteryDisease", "hivYN", "hiv", "pulmonaryEmbolusYN", "pulmonaryEmbolus", "pulmonaryDiseaseYN", "pulmonaryDisease", "renalDiseaseYN", "renalDisease", "familyHistoryRenalDiseaseYN", "familyHistoryRenalDisease", "highBloodPressureYN", "highBloodPressure", "lupusYN", "lupus", "familyHistoryLupusYN", "familyHistoryLupus", "tuberculosisYN", "tuberculosis", "deepVeinThrombosisYN", "deepVeinThrombosis", "seizuresYN", "seizures", "cancerYN", "cancer", "familyHistoryCancerYN", "familyHistoryCancer", "psychiatricHistoryYN", "psychiatricHistory", "occupationalInjuriesYN", "occupationalInjuries"]),
        6: Category(label: "HIV risk", keys: [ "transfusions", "sexualRiskFactors", "tattoosOrPiercings", "ivDrugUse"]),
        7: Category(label: "Medications", keys: ["prescriptionsAndSupplements", "aspirin", "birthControlPills", "hormoneReplacementTherapy", "nsaids", "bodybuildingSupplements", "ephedra", "kavaKava", "steroids"]),
        8: Category(label: "Surgical history", keys: ["upperAbdominalSurgeryYN", "upperAbdominalSurgery", "lowerAbdominalSurgeryYN", "lowerAbdominalSurgery", "otherSurgeriesYN", "otherSurgeries"]),
        9: Category(label: "Female screening", keys: ["menopausalStatus", "pregnancyHighBloodPressure", "pregnancyHighBloodSugar", "pregnancyProteinInUrine", "abnormalPaps", "abnormalMammograms", "birthControlMethod"], isSkippable: true),
        10: Category(label: "Additional history", keys: ["otherHospitalAdmissions", "otherMedicalIssues", "reasonsForDonation"]),
        11: Category(label: "All done!", keys: [], isFinalPage: true)
    ]
    
    
    @Published var fields: [String: Field] = [
        "fullName": Field(label: "Full name", value: "", isRequired: true,  textPosition: Position(x: 85, y: 650, width: 180, page: 0)),
        "donorMRN": Field(label: "Donor medical record number (MRN)", value: "", textPosition: Position(x: 112, y: 633, width: 163, page: 0)),
        "donorBloodType": Field(label: "Donor blood type", value: "", textPosition: Position(x: 356, y: 633, width: 97, page: 0)),
        
        "recipientName": Field(label: "Recipient name", value: "", textPosition: Position(x: 102, y: 598, width: 174, page: 0)),
        "recipientMRN": Field(label: "Recipient medical record number (MRN)", value: "", textPosition: Position(x: 110, y: 580, width: 164, page: 0)),
        "recipientBloodType": Field(label: "Recipient blood type", value: "", textPosition: Position(x: 357, y: 580, width: 95, page: 0)),
        "relationship": Field(label: "Relationship", value: "", textPosition: Position(x: 197, y: 546, width: 255, page: 0)),
        
        "address": Field(label: "Address", value: "", textPosition: Position(x: 93, y: 474, height: 40, width: 355, page: 0)),
        "homePhone": Field(label: "Home phone number", value: "", placeholder: "(555) 555-5555", keyboardType: .phonePad, textPosition: Position(x: 133, y: 448, width: 100, page: 0)),
        "workPhone": Field(label: "Work phone number", value: "", placeholder: "(555) 555-5555", keyboardType: .phonePad, textPosition: Position(x: 267, y: 448, width: 105, page: 0)),
        "cellPhone": Field(label: "Cell phone number", value: "", placeholder: "(555) 555-5555", keyboardType: .phonePad, textPosition: Position(x: 400, y: 448, width: 90, page: 0)),
        "socialSecurityNumber": Field(label: "Social security number", value: "", keyboardType: .numberPad, textPosition: Position(x: 89, y: 425, width: 150, page: 0)),
        "maritalStatus": Field(label: "Marital status", value: "", options: ["Single", "Married", "Divorced", "Widowed"], circlePositions: [Position(x: 122, y: 404, page: 0), Position(x: 159, y: 404, page: 0), Position(x: 194, y: 404, page: 0), Position(x: 231, y: 404, page: 0)]),
        "spouseName": Field(label: "Spouse name", value: "", textPosition: Position(x: 197, y: 380, width: 290, page: 0)),
        "dateOfBirth": Field(label: "Date of birth", value: "", isRequired: true, placeholder: "MM/DD/YYYY", textPosition: Position(x: 80, y: 356, width: 80, page: 0)),
        "age": Field(label: "Age", value: "", keyboardType: .numberPad, textPosition: Position(x: 182, y: 356, width: 55, page: 0)),
        "heightFt": Field(label: "Height (feet, inches)", value: "", isRequired: true, placeholder: "Feet", keyboardType: .numberPad, textPosition: Position(x: 248, y: 356, width: 15, page: 0)),
        "heightIn": Field(label: "", value: "", isRequired: true, placeholder: "Inches", keyboardType: .numberPad, textPosition: Position(x: 278, y: 356, width: 15, page: 0)),
        "weight": Field(label: "Weight (pounds)", value: "", isRequired: true, keyboardType: .numberPad, textPosition: Position(x: 319, y: 356, width: 45, page: 0)),
        "race": Field(label: "Race", value: "", textPosition: Position(x: 475, y: 356, width: 50, page: 0)),
        "childrenAges": Field(label: "Ages of children (if any)", value: "", textPosition: Position(x: 127, y: 333, width: 400, page: 0)),
        "jobLifting": Field(label: "Does your job involve lifting? ", value: "", textPosition: Position(x: 132, y: 315, width: 395, page: 0)),
        
        "ivContrastExposed": Field(label: "IV contrast exposure", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 267, page: 0), Position(x: 230, y: 267, page: 0)]),
        "ivContrastAllergic": Field(label: "IV contrast allergies", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 373, y: 267, page: 0), Position(x: 410, y: 267, page: 0)]),
        "betadineExposed": Field(label: "Betadine exposure", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 253, page: 0), Position(x: 230, y: 253, page: 0)]),
        "betadineAllergic": Field(label: "Betadine allergies", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 373, y: 253, page: 0), Position(x: 410, y: 253, page: 0)]),
        "shellfishExposed": Field(label: "Shellfish exposure", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 240, page: 0), Position(x: 230, y: 240, page: 0)]),
        "shellfishAllergic": Field(label: "Shellfish allergies", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 373, y: 240, page: 0), Position(x: 410, y: 240, page: 0)]),
        "claustrophobic": Field(label: "Claustrophobia", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 122, y: 218, page: 0), Position(x: 158, y: 218, page: 0)]),
        
        "diabetesYN": Field(label: "Diabetes", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 168, page: 0), Position(x: 195, y: 167, page: 0)]),
        "diabetes": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 167, width: 325, page: 0)),
        "familyHistoryDiabetesYN": Field(label: "Family history of diabetes mellitus", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 150, page: 0), Position(x: 195, y: 150, page: 0)]),
        "familyHistoryDiabetes": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 150, width: 325, page: 0)),
        "tobaccoYN": Field(label: "Tobacco use", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 133, page: 0), Position(x: 195, y: 133, page: 0)]),
        "tobacco": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 133, width: 325, page: 0)),
        "alcoholYN": Field(label: "Alcohol use", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 115, page: 0), Position(x: 195, y: 115, page: 0)]),
        "alcohol": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 115, width: 325, page: 0)),
        "recreationalDrugsYN": Field(label: "Recreational drug use", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 97, page: 0), Position(x: 195, y: 97, page: 0)]),
        "recreationalDrugs": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 97, width: 325, page: 0)),
        "hepatitisYN": Field(label: "Hepatitis", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 80, page: 0), Position(x: 195, y: 80, page: 0)]),
        "hepatitis": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 80, width: 325, page: 0)),
        "familyHistoryLiverDiseaseYN": Field(label: "Family history of liver disease", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 64, page: 0), Position(x: 195, y: 64, page: 0)]),
        "familyHistoryLiverDisease": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 64, width: 325, page: 0)),
        "coronaryArteryDiseaseYN": Field(label: "Angina or Coronary artery disease", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 717, page: 1), Position(x: 195, y: 717, page: 1)]),
        "coronaryArteryDisease": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 717, width: 325, page: 1)),
        "hivYN": Field(label: "HIV", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 698, page: 1), Position(x: 195, y: 698, page: 1)]),
        "hiv": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 698, width: 325, page: 1)),
        "pulmonaryEmbolusYN": Field(label: "Pulmonary embolus", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 682, page: 1), Position(x: 195, y: 682, page: 1)]),
        "pulmonaryEmbolus": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 682, width: 325, page: 1)),
        "pulmonaryDiseaseYN": Field(label: "Pulmonary disease", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 665, page: 1), Position(x: 195, y: 665, page: 1)]),
        "pulmonaryDisease": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 665, width: 325, page: 1)),
        "renalDiseaseYN": Field(label: "Renal disease", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 648, page: 1), Position(x: 195, y: 648, page: 1)]),
        "renalDisease": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 648, width: 325, page: 1)),
        "familyHistoryRenalDiseaseYN": Field(label: "Family history of renal disease", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 630, page: 1), Position(x: 195, y: 630, page: 1)]),
        "familyHistoryRenalDisease": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 630, width: 325, page: 1)),
        "highBloodPressureYN": Field(label: "Hypertension or high blood pressure", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 611, page: 1), Position(x: 195, y: 611, page: 1)]),
        "highBloodPressure": Field(label: "", value: "", isRequired: true, placeholder: "Describe (if applicable)",  textPosition: Position(x: 233, y: 611, width: 325, page: 1)),
        "lupusYN": Field(label: "Lupus", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 594, page: 1), Position(x: 195, y: 594 , page: 1)]),
        "lupus": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 594, width: 325, page: 1)),
        "familyHistoryLupusYN": Field(label: "Family history of lupus", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 578, page: 1), Position(x: 195, y: 578, page: 1)]),
        "familyHistoryLupus": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 578, width: 325, page: 1)),
        "tuberculosisYN": Field(label: "Tuberculosis", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 560, page: 1), Position(x: 195, y: 560, page: 1)]),
        "tuberculosis": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 560, width: 325, page: 1)),
        "deepVeinThrombosisYN": Field(label: "Deep vein thrombosis (DVT)", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 544, page: 1), Position(x: 195, y: 544, page: 1)]),
        "deepVeinThrombosis": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 544, width: 325, page: 1)),
        "seizuresYN": Field(label: "Seizures", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 527, page: 1), Position(x: 195, y: 527, page: 1)]),
        "seizures": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 527, width: 325, page: 1)),
        "cancerYN": Field(label: "Cancer", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 508, page: 1), Position(x: 195, y: 508, page: 1)]),
        "cancer": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 508, width: 325, page: 1)),
        "familyHistoryCancerYN": Field(label: "Family history of cancer", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 492, page: 1), Position(x: 195, y: 492, page: 1)]),
        "familyHistoryCancer": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 492, width: 325, page: 1)),
        "psychiatricHistoryYN": Field(label: "Depression or other psychiatric history", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 474, page: 1), Position(x: 195, y: 474, page: 1)]),
        "psychiatricHistory": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 474, width: 325, page: 1)),
        "occupationalInjuriesYN": Field(label: "Occupational injuries", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 457, page: 1), Position(x: 195, y: 457, page: 1)]),
        "occupationalInjuries": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 233, y: 457, width: 325, page: 1)),
        
        "transfusions": Field(label: "Transfusions", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 400, page: 1), Position(x: 195, y: 400, page: 1)]),
        "sexualRiskFactors": Field(label: "Sexual risk factors", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 373, y: 400, page: 1), Position(x: 410, y: 400, page: 1)]),
        "tattoosOrPiercings": Field(label: "Tattoos or piercings", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 158, y: 387, page: 1), Position(x: 195, y: 387, page: 1)]),
        "ivDrugUse": Field(label: "IV drug use", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 373, y: 387, page: 1), Position(x: 410, y: 387, page: 1)]),
        
        "prescriptionsAndSupplements": Field(label: "Prescriptions, over the counter medications, and herbs", value: "", textPosition: Position(x: 50, y: 301, height: 60, width: 510, page: 1)),
        "aspirin": Field(label: "Aspirin", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 273, page: 1), Position(x: 230, y: 273, page: 1)]),
        "birthControlPills": Field(label: "Birth control pills", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 261, page: 1), Position(x: 230, y: 261, page: 1)]),
        "hormoneReplacementTherapy": Field(label: "Hormone replacement therapy", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 250, page: 1), Position(x: 230, y: 250, page: 1)]),
        "nsaids": Field(label: "NSAIDS", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 238, page: 1), Position(x: 230, y: 238, page: 1)]),
        "bodybuildingSupplements": Field(label: "Bodybuilding supplements", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 469, y: 273, page: 1), Position(x: 503, y: 273, page: 1)]),
        "ephedra": Field(label: "Ephedra (Ma-Huang)", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 469, y: 261, page: 1), Position(x: 503, y: 261, page: 1)]),
        "kavaKava": Field(label: "Kava Kava", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 469, y: 250, page: 1), Position(x: 503, y: 250, page: 1)]),
        "steroids": Field(label: "Steroids", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 469, y: 238, page: 1), Position(x: 503, y: 238, page: 1)]),
        
        "upperAbdominalSurgeryYN": Field(label: "Previous upper abdominal surgeries", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 187, page: 1), Position(x: 230, y: 187, page: 1)]),
        "upperAbdominalSurgery": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 268, y: 187, width: 290, page: 1)),
        "lowerAbdominalSurgeryYN": Field(label: "Previous Lower abdominal surgeries", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 170, page: 1), Position(x: 230, y: 170, page: 1)]),
        "lowerAbdominalSurgery": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 268, y: 170, width: 290, page: 1)),
        "otherSurgeriesYN": Field(label: "Other surgeries", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 153, page: 1), Position(x: 230, y: 153, page: 1)]),
        "otherSurgeries": Field(label: "", value: "", placeholder: "Describe (if applicable)", textPosition: Position(x: 268, y: 153, width: 290, page: 1)),
        
        "menopausalStatus": Field(label: "Menopausal status", value: "", options: ["Pre-menopause", "Post-menopause"], circlePositions: [Position(x: 47, y: 106, width: 30, page: 1), Position(x: 120, y: 106, width: 30, page: 1)]),
        "pregnancyHighBloodPressure": Field(label: "Pregnancy - high blood pressure", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 95, page: 1), Position(x: 230, y: 95, page: 1)]),
        "pregnancyHighBloodSugar": Field(label: "Pregnancy - high blood sugar", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 82, page: 1), Position(x: 230, y: 82, page: 1)]),
        "pregnancyProteinInUrine": Field(label: "Pregnancy - protein in urine", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 70, page: 1), Position(x: 230, y: 70, page: 1)]),
        "abnormalPaps": Field(label: "Abnormal paps", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 194, y: 58, page: 1), Position(x: 230, y: 58, page: 1)]),
        "abnormalMammograms": Field(label: "Abnormal mammograms", value: "", options: ["Yes", "No"], circlePositions: [Position(x: 469, y: 106, page: 1), Position(x: 505, y: 106, page: 1)]),
        "birthControlMethod": Field(label: "Birth control methods", value: "", textPosition: Position(x: 327, y: 73, height: 30, width: 220, page: 1)),
        
        "otherHospitalAdmissions": Field(label: "Other hospital admissions", value: "", textPosition: Position(x: 53, y: 668, height: 50, width: 510, page: 2)),
        "otherMedicalIssues": Field(label: "Other medical issues", value: "", textPosition: Position(x: 53, y: 587, height: 40, width: 510, page: 2)),
        "reasonsForDonation": Field(label: "Reasons for wanting to donate", value: "", textPosition: Position(x: 53, y: 512, height: 40, width: 510, page: 2)),
        
        // Used to fill PDF without being edited by user
        "date": Field(label: "", value: "", textPosition: Position(x: 77, y: 684, width: 195, page: 0)),
        "bmi": Field(label: "", value: "", textPosition: Position(x: 400, y: 356, width: 510, page: 0)),
        "heightUnitsFt": Field(label: "", value: "′", textPosition: Position(x: 263, y: 356, width: 10, page: 0)),
        "heightUnitsIn": Field(label: "", value: "″", textPosition: Position(x: 293, y: 356, width: 10, page: 0)),
        "weightUnits": Field(label: "", value: "lbs.", textPosition: Position(x: 354, y: 356, width: 30, page: 0))
    ]
}
