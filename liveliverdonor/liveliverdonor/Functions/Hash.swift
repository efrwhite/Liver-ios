//
//  Hash.swift
//  liveliverdonor
//
//  Created by Kel on 12/18/26.
//

import CryptoKit
import SwiftUI

// Hash email and password to represent account
func hashAccount(email: String, password: String) -> String {
    let salt = "Liver donation"
    // Trim whitespace from start/end of email string
    let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
    let inputString = password + trimmedEmail + salt
    let inputData = Data(inputString.utf8)
    let hashed = SHA256.hash(data: inputData)
    return hashed.compactMap { String(format: "%02x", $0) }.joined()
}
