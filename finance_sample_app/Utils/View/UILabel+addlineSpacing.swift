//
//  UILabel+addlineSpacing.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/5/25.
//

import UIKit

extension UILabel {
    func addLineSpacing(spacing: CGFloat, text: String?) {
        guard let text else { return }
        let attrString = NSMutableAttributedString(string: text)
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = spacing
        attrString.addAttribute(.paragraphStyle,
                                value: paragraphStyle,
                                range: NSRange(location: 0, length: attrString.length))
        self.attributedText = attrString
    }
}
