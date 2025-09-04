//
//  SignUpViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

protocol SignUpViewModelNavigationDelegate: AnyObject {
    func moveToMainScreen()
}

protocol SignUpViewModelInterface {
    var config: SignUpViewConfig { get }
    
    var onIdFieldState: ((ValidationState) -> Void)? { get set }
    var onPasswordFieldState: ((ValidationState) -> Void)? { get set }
    var onPhoneFieldState: ((ValidationState) -> Void)? { get set }
    var onEmailFieldState: ((ValidationState) -> Void)? { get set }
    var onSubmitEnabled: ((Bool) -> Void)? { get set }

    func updatedIdField(_ text: String)
    func updatedPasswordField(_ text: String)
    func updatedEmailField(_ text: String)
    func updatedPhoneField(_ text: String)
    func tappedSubmit()
}

final class SignUpViewModel: SignUpViewModelInterface {
    
    // MARK: State
    
    private var idFieldText: String = "" { didSet { validateId() } }
    private var passwordFieldText: String = "" { didSet { validatePassword() } }
    private var emailFieldText: String = "" { didSet { validateEmail() } }
    private var phoneFieldText: String = "" { didSet { validatePhone() } }
    
    private var idFieldState: ValidationState = .none { didSet { onIdFieldState?(idFieldState) ; updateSubmit() } }
    private var passwordFieldState: ValidationState = .none { didSet { onPasswordFieldState?(passwordFieldState) ; updateSubmit() } }
    private var emailFieldState: ValidationState = .none { didSet { onEmailFieldState?(emailFieldState) ; updateSubmit() } }
    private var phoneFieldState: ValidationState = .none { didSet { onPhoneFieldState?(phoneFieldState) ; updateSubmit() } }
    
    // MARK: Output
    
    var onIdFieldState: ((ValidationState) -> Void)?
    var onPasswordFieldState: ((ValidationState) -> Void)?
    var onPhoneFieldState: ((ValidationState) -> Void)?
    var onEmailFieldState: ((ValidationState) -> Void)?
    var onSubmitEnabled: ((Bool) -> Void)?
    
    // MARK: Input
    
    func updatedIdField(_ text: String) { idFieldText = text }
    func updatedPasswordField(_ text: String) { passwordFieldText = text }
    func updatedEmailField(_ text: String) { emailFieldText = text }
    func updatedPhoneField(_ text: String) { phoneFieldText = text }
    func tappedSubmit() { saveLoginStatus() ; navigationDelegate?.moveToMainScreen() }
    
    // MARK: Properties
    
    weak var navigationDelegate: SignUpViewModelNavigationDelegate?
    let config = SignUpViewConfig()
    
    // MARK: Constructor
    
    init(navigationDelegate: SignUpViewModelNavigationDelegate) {
        self.navigationDelegate = navigationDelegate
    }
    
    // MARK: Methods
    
    private func validateId() {
        idFieldState = IdValidator().validate(idFieldText)
    }
    
    private func validatePassword() {
        passwordFieldState = PasswordValidator().validate(passwordFieldText)
    }
    
    private func validateEmail() {
        emailFieldState = EmailAddressValidator().validate(emailFieldText)
    }
    
    private func validatePhone() {
        phoneFieldState = PhoneValidator().validate(phoneFieldText)
    }
    
    private func updateSubmit() {
        let isSubmitEnabled = [idFieldState, passwordFieldState, emailFieldState, phoneFieldState].allSatisfy { $0 == .valid }
        onSubmitEnabled?(isSubmitEnabled)
    }
    
    private func saveLoginStatus() {
        UserDefaults.standard.set(true, forKey: "isLoggedIn")
    }
}
