//
//  PhoneNumberValidator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

struct PhoneValidator {
    func validate(_ phone: String) -> ValidationState {
        guard phone.isEmpty == false else { return .idle }
        
        let phoneRegEx = "^010(-[0-9]{4}){2}"
        let phonePred = NSPredicate(format:"SELF MATCHES %@", phoneRegEx)
        
        if phonePred.evaluate(with: phone) {
            return .valid
        } else {
            return .invalid
        }
    }
}
