//
//  StockListResponse.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

struct StockListResponse: Codable {
    let stockList: [StockItem]?
    
    enum CodingKeys: String, CodingKey {
        case stockList = "stock_list"
    }
}

struct StockItem: Codable {
    let title: String?
    let description: String?
    let quantity: UInt64?
    let rateOfReturn: Double?
    
    enum CodingKeys: String, CodingKey {
        case title
        case description
        case quantity
        case rateOfReturn = "rate_of_return"
    }
}
