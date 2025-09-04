//
//  DoughnutChartView.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit

// Reference: https://medium.com/@ipak.tulane/creating-custom-charts-in-ios-using-swift-959551e1f7eb

final class DoughnutChartCircular: UIView {
    private var percentages: [Double]
    private var colors: [UIColor]
    private var lineWidth: CGFloat
    
    public init(percentages: [Double], colors: [UIColor], lineWidth: CGFloat = 20.0) {
        self.percentages = percentages
        self.colors = colors
        self.lineWidth = lineWidth
        super.init(frame: CGRect.zero)
        self.backgroundColor = .clear
        self.clipsToBounds = false
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerRadius = min(rect.width, rect.height) / 2 - lineWidth / 2
        let innerRadius = outerRadius * 0.5
        
        var startAngle: CGFloat = -CGFloat.pi / 2
        
        for i in 0..<percentages.count {
            let endAngle = startAngle + CGFloat(percentages[i] / 100.0) * 2 * CGFloat.pi
            
            let path = UIBezierPath()
            path.move(to: CGPoint(x: center.x + outerRadius * cos(startAngle), y: center.y + outerRadius * sin(startAngle)))
            path.addArc(withCenter: center, radius: outerRadius, startAngle: startAngle, endAngle: endAngle, clockwise: true)
            path.addLine(to: CGPoint(x: center.x + innerRadius * cos(endAngle), y: center.y + innerRadius * sin(endAngle)))
            path.addArc(withCenter: center, radius: innerRadius, startAngle: endAngle, endAngle: startAngle, clockwise: false)
            path.close()
            
            let shapeLayer = CAShapeLayer()
            shapeLayer.fillColor = colors[i].cgColor
            shapeLayer.path = path.cgPath
            layer.addSublayer(shapeLayer)
            
            startAngle = endAngle
        }
    }
}
