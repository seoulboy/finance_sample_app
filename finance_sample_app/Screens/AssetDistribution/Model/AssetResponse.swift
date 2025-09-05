//
//  Asset.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

// MARK: - Main
struct AssetResponse: Codable {
    let result: Result?
    let data: DataResult?
}

// MARK: - DataClass
struct DataResult: Codable {
    let assetList: [AssetItem]?

    enum CodingKeys: String, CodingKey {
        case assetList = "asset_list"
    }
}

// MARK: - AssetItem
struct AssetItem: Codable {
    let securitySymbol: String?
    let type: String?
    let securityDescription: String?
    let quantity: Int?
    let ratio: Double?
    let securityName: String?
    let description: String?

    enum CodingKeys: String, CodingKey {
        case securitySymbol = "security_symbol"
        case type
        case securityDescription = "security_description"
        case quantity, ratio
        case securityName = "security_name"
        case description
    }
}

// MARK: - Result
struct Result: Codable {
    let message: String?
    let code: Int?
}
