//
//  StockListHeaderView.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

import UIKit
import SnapKit

final class StockListHeaderView: UICollectionReusableView {
    static let reuseIdentifier = String(describing: StockListHeaderView.self)
    
    private let stackView = UIStackView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(title: String, subtitle: String) {
        titleLabel.text = title
        subtitleLabel.addLineSpacing(spacing: 4, text: subtitle)
    }
    
    private func setupViews() {
        titleLabel.font = .systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = .white
        
        subtitleLabel.font = .systemFont(ofSize: 17, weight: .light)
        subtitleLabel.numberOfLines = 2
        subtitleLabel.textColor = .white
        
        stackView.axis = .vertical
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(subtitleLabel)
        stackView.spacing = 12
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(25)
            make.verticalEdges.equalToSuperview().inset(13)
        }
    }
}
