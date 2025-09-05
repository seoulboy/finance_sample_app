//
//  BarChartView.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import UIKit
import SnapKit

final class BarChartView: UIView {
    
    private let backgroundBar = UIView()
    private let coloredBar = UIView()
    
    var color: UIColor = .clear {
        didSet {
            coloredBar.backgroundColor = color
        }
    }
    
    var ratio: Double = 0 {
        didSet {
            coloredBar.snp.remakeConstraints { make in
                make.verticalEdges.equalToSuperview()
                make.leading.equalToSuperview()
                make.width.equalTo(backgroundBar.snp.width).multipliedBy(CGFloat(ratio/100))
            }
        }
    }
    
    init() {
        backgroundBar.backgroundColor = UIColor(rgb: 0x242B35)
        super.init(frame: .zero)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        addSubview(backgroundBar)
        backgroundBar.addSubview(coloredBar)
        
        backgroundBar.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.equalTo(5)
        }
        
        backgroundBar.layer.cornerRadius = 2.5
        backgroundBar.clipsToBounds = true
        backgroundBar.layer.cornerCurve = .continuous
        
        coloredBar.layer.cornerRadius = 2.5
        coloredBar.clipsToBounds = true
        coloredBar.layer.cornerCurve = .continuous
        
    }
}
