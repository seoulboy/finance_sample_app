//
//  SignUpViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

struct SignUpViewConfig {
    let idFieldTitle = "아이디"
    let idFieldWarning = "아이디는 영문 소문자로 7자 이상 입력해주세요"
    let passwordFieldTitle = "패스워드"
    let passwordFieldWarning = "패스워드는 영문 대문자, 소문자, 숫자, 특수문자를 각각 1자 이상 포함해 10자 이상 입력해주세요"
    let emailFieldTitle = "이메일"
    let emailFieldWarning = "이메일은 xxxx@xxxx.xx 형식으로 입력해주세요"
    let phoneFieldTitle = "휴대폰 번호"
    let phoneFieldWarning = "휴대폰 번호는 010-XXXX-XXXX 형식으로 입력해주세요."
}

protocol SignUpViewModelInterface {
    var config: SignUpViewConfig { get }
    
    func updatedIdField(_ text: String)
    func updatedPasswordField(_ text: String)
    func updatedEmailField(_ text: String)
    func updatedPhoneField(_ text: String)
    func tappedSubmit()
    
    var onIdFieldState: ((ValidationState) -> Void)? { get set }
    var onPasswordFieldState: ((ValidationState) -> Void)? { get set }
    var onPhoneFieldState: ((ValidationState) -> Void)? { get set }
    var onEmailFieldState: ((ValidationState) -> Void)? { get set }
    var onSubmitEnabled: ((Bool) -> Void)? { get set }
}

final class SignUpViewModel: SignUpViewModelInterface {
    
    let config = SignUpViewConfig()
    
    // state
    
    private var idFieldText: String = "" { didSet { validateId() } }
    private var passwordFieldText: String = "" { didSet { validatePassword() } }
    private var emailFieldText: String = "" { didSet { validateEmail() } }
    private var phoneFieldText: String = "" { didSet { validatePhone() } }
    
    private var idFieldState: ValidationState = .none { didSet { onIdFieldState?(idFieldState) ; updateSubmit() } }
    private var passwordFieldState: ValidationState = .none { didSet { onPasswordFieldState?(passwordFieldState) ; updateSubmit() } }
    private var emailFieldState: ValidationState = .none { didSet { onEmailFieldState?(emailFieldState) ; updateSubmit() } }
    private var phoneFieldState: ValidationState = .none { didSet { onPhoneFieldState?(phoneFieldState) ; updateSubmit() } }
    
    // output
    
    var onIdFieldState: ((ValidationState) -> Void)?
    var onPasswordFieldState: ((ValidationState) -> Void)?
    var onPhoneFieldState: ((ValidationState) -> Void)?
    var onEmailFieldState: ((ValidationState) -> Void)?
    var onSubmitEnabled: ((Bool) -> Void)?
    
    // input
    
    func updatedIdField(_ text: String) { idFieldText = text }
    func updatedPasswordField(_ text: String) { passwordFieldText = text }
    func updatedEmailField(_ text: String) { emailFieldText = text }
    func updatedPhoneField(_ text: String) { phoneFieldText = text }
    func tappedSubmit() { }
    
    func validateId() {
        idFieldState = IdValidator().validate(idFieldText)
    }
    
    func validatePassword() {
        passwordFieldState = PasswordValidator().validate(passwordFieldText)
    }
    
    func validateEmail() {
        emailFieldState = EmailAddressValidator().validate(emailFieldText)
    }
    
    func validatePhone() {
        phoneFieldState = PhoneValidator().validate(phoneFieldText)
    }
    
    func updateSubmit() {
        let isSubmitEnabled = [idFieldState, passwordFieldState, emailFieldState, phoneFieldState].allSatisfy { $0 == .valid }
        onSubmitEnabled?(isSubmitEnabled)
    }
}
