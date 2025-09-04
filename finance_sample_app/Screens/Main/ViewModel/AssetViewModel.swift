//
//  Asset.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

struct AssetViewModel {
    let type: AssetType
    let title: String
    let ratio: Double
    let color: UIColor
    
    func addRatio(_ other: AssetViewModel) -> AssetViewModel {
        AssetViewModel(type: self.type,
                       title: self.title,
                       ratio: self.ratio + other.ratio,
                       color: self.color)
    }
}

struct AssetPropertyMapper {
    func getTitle(for type: AssetType) -> String {
        switch type {
        case .stock: "주식형 자산"
        case .bond: "채권형 자산"
        case .etc: "기타 자산"
        }
    }
    
    func getColor(for type: AssetType) -> UIColor {
        switch type {
        case .stock: UIColor(rgb: 0x4AC9CF)
        case .bond: UIColor(rgb: 0x5779E6)
        case .etc: UIColor(rgb: 0xFFEC9F)
        }
    }
}
