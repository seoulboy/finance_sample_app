//
//  IdValidator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

struct IdValidator {
    func validate(_ id: String) -> ValidationState {
        if id.count >= 7,
           id.allSatisfy({ $0.isLowerCaseEnglishAlphabet }) {
            return .valid
        } else {
            return .invalid
        }
    }
}
