//
//  SignUpViewController.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit
import SnapKit

final class SignUpViewController: UIViewController {
    
    private var viewModel: SignUpViewModelInterface
    
    private lazy var idField = TextFieldWithWarning(title: viewModel.config.idFieldTitle,
                                                    warning: viewModel.config.idFieldWarning)
    private lazy var passwordField = TextFieldWithWarning(title: viewModel.config.passwordFieldTitle,
                                                          warning: viewModel.config.passwordFieldWarning)
    
    private lazy var passwordConfirmField = TextFieldWithWarning(title: viewModel.config.passwordConfirmFieldTitle,
                                                                 warning: viewModel.config.passwordConfirmFieldWarning)
    
    private lazy var phoneField = TextFieldWithWarning(title: viewModel.config.phoneFieldTitle,
                                                       warning: viewModel.config.phoneFieldWarning)
    private lazy var emailField = TextFieldWithWarning(title: viewModel.config.emailFieldTitle,
                                                       warning: viewModel.config.emailFieldWarning)
    
    private let submitButton = UIButton(type: .system)
    
    let stackView = UIStackView()
    
    init(viewModel: SignUpViewModelInterface) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = "회원가입"
        addTargetsViewsWithAction()
        bindOutputs()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
    }
    
    private func addTargetsViewsWithAction() {
        idField.textField.addTarget(self, action: #selector(idFieldDidChange(_:)), for: .editingChanged)
        passwordField.textField.addTarget(self, action: #selector(passwordFieldDidChange(_:)), for: .editingChanged)
        passwordConfirmField.textField.addTarget(self, action: #selector(passwordConfirmFieldDidChange(_:)), for: .editingChanged)
        phoneField.textField.addTarget(self, action: #selector(phoneFieldDidChange(_:)), for: .editingChanged)
        emailField.textField.addTarget(self, action: #selector(emailFieldDidChange(_:)), for: .editingChanged)
        submitButton.addTarget(self, action: #selector(tappedSubmit(_:)), for: .touchUpInside)
    }
    
    private func bindOutputs() {
        viewModel.onIdFieldState = { [weak self] state in
            self?.idField.update(state)
        }
        
        viewModel.onPasswordFieldState = { [weak self] state in
            self?.passwordField.update(state)
        }
        
        viewModel.onPasswordConfirmFieldState = { [weak self] state in
            self?.passwordConfirmField.update(state)
        }
        
        viewModel.onPhoneFieldState = { [weak self] state in
            self?.phoneField.update(state)
        }

        viewModel.onEmailFieldState = { [weak self] state in
            self?.emailField.update(state)
        }
        
        viewModel.onSubmitEnabled = { [weak self] isEnabled in
            self?.submitButton.isEnabled = isEnabled
        }
    }
    
    private func setupViews() {
        stackView.axis = .vertical
        stackView.spacing = 15
        
        [idField, passwordField, passwordConfirmField, phoneField, emailField]
            .forEach {
                stackView.addArrangedSubview($0)
            }
        
        stackView.addArrangedSubview(UIView())
        
        view.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.horizontalEdges.equalToSuperview().inset(20)
        }
        
        submitButton.setTitle(viewModel.config.pageTitle, for: .normal)
        submitButton.isEnabled = false
        
        view.addSubview(submitButton)
        submitButton.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
    }
    
    @objc func idFieldDidChange(_ textField: UITextField) {
        viewModel.updatedIdField(textField.text ?? "")
    }
    
    @objc func passwordFieldDidChange(_ textField: UITextField) {
        viewModel.updatedPasswordField(textField.text ?? "")
    }
    
    @objc func passwordConfirmFieldDidChange(_ textField: UITextField) {
        viewModel.updatedPasswordConfirmField(textField.text ?? "")
    }

    @objc func emailFieldDidChange(_ textField: UITextField) {
        viewModel.updatedEmailField(textField.text ?? "")
    }
    
    @objc func phoneFieldDidChange(_ textField: UITextField) {
        viewModel.updatedPhoneField(textField.text ?? "")
    }
    
    @objc func tappedSubmit(_ button: UIButton) {
        viewModel.tappedSubmit()
    }
}
