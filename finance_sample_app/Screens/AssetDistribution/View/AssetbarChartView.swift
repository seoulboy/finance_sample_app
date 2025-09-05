//
//  AssetbarChartView.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

final class AssetBarChartWrapperView: UIView {
    let titleLabel = UILabel()
    let barChartView = BarChartView()
    let ratioLabel = UILabel()
    let stackView = UIStackView()
    
    init(title: String, ratio: Double, color: UIColor) {
        titleLabel.text = title
        titleLabel.textColor = .label
        barChartView.color = color
        barChartView.ratio = ratio
        ratioLabel.text = String(format: "%.2f%%", ratio)
        ratioLabel.textColor = color
        super.init(frame: .zero)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        titleLabel.font = .systemFont(ofSize: 13)
        titleLabel.textColor = .white
        ratioLabel.font = .systemFont(ofSize: 13, weight: .semibold)

        stackView.axis = .horizontal

        [titleLabel, barChartView, ratioLabel].forEach { stackView.addArrangedSubview($0) }
        titleLabel.snp.makeConstraints { make in
            make.width.equalTo(60)
        }
        stackView.setCustomSpacing(20, after: titleLabel)
        stackView.setCustomSpacing(25, after: barChartView)
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}
