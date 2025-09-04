//
//  Untitled.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit
import SnapKit

final class DoughnutChartWrapperView: UIView {
    
    private var chart: DoughnutChartCircular?
    private let mainTitleLabel = UILabel()
    private let subTitleLabel = UILabel()
    private let stackView = UIStackView()
    
    init(mainTitle: String, subTitle: String) {
        mainTitleLabel.text = mainTitle
        super.init(frame: .zero)
        setupViews()
        setSubtitleAttributedText(with: subTitle)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setChartRatios(_ ratios: [Double], colors: [UIColor]) {
        let view = DoughnutChartCircular(percentages: ratios, colors: colors)
        addSubview(view)
        
        view.snp.makeConstraints { make in
            make.width.height.equalTo(150)
            make.centerY.equalToSuperview()
            make.leading.equalToSuperview().inset(20)
        }
    }
    
    private func setSubtitleAttributedText(with subtitle: String) {
        let attributedString = NSMutableAttributedString(string: subtitle)

        let range = (subtitle as NSString).range(of: "'평생안전 은퇴자금'")
        attributedString.addAttribute(.font,
                                      value: UIFont.systemFont(ofSize: 13, weight: .semibold),
                                      range: range)
        attributedString.addAttribute(.foregroundColor,
                                      value: UIColor.white,
                                      range: range)

        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 4
        attributedString.addAttribute(.paragraphStyle,
                                      value: paragraphStyle,
                                      range: NSRange(location: 0, length: attributedString.length))
        
        subTitleLabel.attributedText = attributedString
    }
    
    private func setupViews() {
        mainTitleLabel.font = .systemFont(ofSize: 20, weight: .bold)
        mainTitleLabel.numberOfLines = 0
        mainTitleLabel.textColor = .white
        subTitleLabel.font = .systemFont(ofSize: 13)
        subTitleLabel.numberOfLines = 0
        subTitleLabel.textColor = UIColor(rgb: 0xB2B8BB)
        
        stackView.axis = .vertical
        stackView.spacing = 15
        
        stackView.addArrangedSubview(mainTitleLabel)
        stackView.addArrangedSubview(subTitleLabel)
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(40)
            make.centerY.equalToSuperview().offset(-15)
            make.width.equalTo(160)
        }
    }
}
