//
//  StockItemCell.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

import UIKit
import SnapKit

final class StockItemCell: UICollectionViewCell {
    static var reuseIdentifier: String = String(describing: StockItemCell.self)
    
    private let outerVerticalStackView = UIStackView()
    private let topHorizontalStackView = UIStackView()
    private let middleHorizontalStackView = UIStackView()
    private let bottomHorizontalStackView = UIStackView()
    private let stockDetailStackView = UIStackView()
    
    private let stockLogo = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let quantityLabel = UILabel()
    private let todaysRateOfReturnLabel = UILabel()
    private let rateOfReturnValuelabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: .zero)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    func configure(with item: StockItemViewModel) {
        stockLogo.image = UIImage(named: item.logoImageString)
        titleLabel.text = item.title
        descriptionLabel.addLineSpacing(spacing: 4, text: item.description)
        quantityLabel.text = "\(item.quantity)주"
        rateOfReturnValuelabel.text = String(format: "%.2f%%", item.rateOfReturn)
        todaysRateOfReturnLabel.text = item.todaysRateOfReturn
    }
    
    private func setupViews() {
        contentView.backgroundColor = .white
        stockLogo.snp.makeConstraints { make in
            make.width.equalTo(60)
            make.height.equalTo(stockLogo.snp.width).dividedBy(2.51)
        }
                
        titleLabel.font = .systemFont(ofSize: 17, weight: .regular)
        titleLabel.setContentHuggingPriority(.defaultHigh, for: .vertical)
        
        descriptionLabel.font = .systemFont(ofSize: 12)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.lineBreakMode = .byCharWrapping
        descriptionLabel.snp.makeConstraints { make in
            make.width.equalTo(240)
        }
        
        quantityLabel.font = .systemFont(ofSize: 26, weight: .semibold)
        quantityLabel.textColor = UIColor(rgb: 0x48C9CF)
        quantityLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        rateOfReturnValuelabel.font = .systemFont(ofSize: 12)
        rateOfReturnValuelabel.textColor = UIColor(rgb: 0x527AFF)
        
        todaysRateOfReturnLabel.font = .systemFont(ofSize: 12)
        todaysRateOfReturnLabel.textColor = .systemGray
        
        topHorizontalStackView.addArrangedSubview(stockLogo)
        topHorizontalStackView.addArrangedSubview(UIView())
        topHorizontalStackView.addArrangedSubview(todaysRateOfReturnLabel)
        
        middleHorizontalStackView.addArrangedSubview(titleLabel)
        
        bottomHorizontalStackView.addArrangedSubview(descriptionLabel)
        bottomHorizontalStackView.addArrangedSubview(UIView())
        bottomHorizontalStackView.addArrangedSubview(stockDetailStackView)
        bottomHorizontalStackView.alignment = .top
        
        stockDetailStackView.axis = .vertical
        stockDetailStackView.alignment = .trailing
        stockDetailStackView.addArrangedSubview(rateOfReturnValuelabel)
        stockDetailStackView.addArrangedSubview(quantityLabel)
        stockDetailStackView.setCustomSpacing(5, after: rateOfReturnValuelabel)

        outerVerticalStackView.axis = .vertical
        outerVerticalStackView.addArrangedSubview(topHorizontalStackView)
        outerVerticalStackView.addArrangedSubview(middleHorizontalStackView)
        outerVerticalStackView.addArrangedSubview(bottomHorizontalStackView)
        outerVerticalStackView.setCustomSpacing(10, after: topHorizontalStackView)
        outerVerticalStackView.setCustomSpacing(10, after: middleHorizontalStackView)
        
        contentView.addSubview(outerVerticalStackView)
        outerVerticalStackView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(25)
            make.verticalEdges.equalToSuperview().inset(15)
        }
        
        contentView.layer.borderColor = UIColor(rgb: 0xEDEDED).cgColor
        contentView.layer.borderWidth = 1
    }
}
