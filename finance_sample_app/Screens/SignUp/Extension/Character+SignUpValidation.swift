//
//  Character+ContainsEnglishLetters.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

extension Character {
    var isUpperCaseEnglishAlphabet: Bool {
        ("A"..."Z").contains(self)
    }
    
    var isLowerCaseEnglishAlphabet: Bool {
        ("a"..."z").contains(self)
    }
    
    var isNumber: Bool {
        ("0"..."9").contains(self)
    }
    
    var isSpecialCharacter: Bool {
        ("~!@#$%^&*()-_=+/?<>{}()[];:,.|\"'\\").contains(self)
    }
}
