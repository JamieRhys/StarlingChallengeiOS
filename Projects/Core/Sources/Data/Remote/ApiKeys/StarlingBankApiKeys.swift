//
//  StarlingBankApiKeys.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import Foundation

/// Requests the keys from the `Info.plist` file and then provides it for ingestion within the appropriate service.
enum StarlingBankApiKeys {
    /// The base URL to make the requests. Additional resource paths can be appended onto the end of this.
    static var baseUrl: URL = URL(string: "https://api-sandbox.starlingbank.com/api/v2/")!
    
    /// The access token to request protected information from the API. 
    static var accessToken: String = ""
}
