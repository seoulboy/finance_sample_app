//
//  PasswordConfirmValidator.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

struct PasswordConfirmValidator {
    func validate(_ first: String, _ second: String) -> ValidationState {
        guard second.isEmpty == false else { return .idle }
        return first == second ? .valid : .invalid
    }
}
