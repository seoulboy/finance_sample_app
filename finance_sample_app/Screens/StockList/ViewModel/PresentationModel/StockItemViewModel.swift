//
//  StockItemViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

struct StockItemViewModel: Hashable {
    let logoImageString: String
    let title: String
    let description: String?
    let quantity: UInt64
    let rateOfReturn: Double
    let todaysRateOfReturn: String
}
