//
//  PasswordValidator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

struct PasswordValidator {
    func validate(_ password: String) -> ValidationState {
        guard password.isEmpty == false else { return .idle }
        
        if password.count >= 10,
           let _ = password.first(where: { $0.isUpperCaseEnglishAlphabet }),
           let _ = password.first(where: { $0.isLowerCaseEnglishAlphabet }),
           let _ = password.first(where: { $0.isWholeNumber }),
           let _ = password.first(where: { $0.isSpecialCharacter }) {
            return .valid
        } else {
            return .invalid
        }
    }
}
