//
//  TextFieldWithWarning.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class TextFieldWithWarning: UIView {
    
    let titleLabel = UILabel()
    let textField = InsetTextField()
    let warningLabel = UILabel()
    let stackView = UIStackView()
    
    init(title: String, warning: String) {
        self.titleLabel.text = title
        self.warningLabel.text = warning
        self.warningLabel.isHidden = true
        super.init(frame: .zero)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func update(_ state: ValidationState) {
        switch state {
        case .idle, .valid:
            warningLabel.isHidden = true
        case .invalid:
            warningLabel.isHidden = false
        }
    }
    
    private func setupViews() {
        titleLabel.setContentHuggingPriority(.required, for: .vertical)
        titleLabel.font = .systemFont(ofSize: 13)
        
        warningLabel.font = .systemFont(ofSize: 11)
        warningLabel.textColor = .red
        warningLabel.numberOfLines = 0
        warningLabel.lineBreakMode = .byCharWrapping
        
        stackView.axis = .vertical
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        textField.snp.makeConstraints { make in
            make.height.equalTo(30)
        }
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(textField)
        stackView.addArrangedSubview(warningLabel)
        
        stackView.setCustomSpacing(5, after: titleLabel)
        stackView.setCustomSpacing(3, after: textField)
    }
}
