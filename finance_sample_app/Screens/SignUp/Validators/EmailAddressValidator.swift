//
//  EmailAddressValidator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

struct EmailAddressValidator {
    func validate(_ email: String) -> ValidationState {
        guard email.isEmpty == false else { return .idle }
        
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        
        if emailPred.evaluate(with: email) {
            return .valid
        } else {
            return .invalid
        }
    }
}
