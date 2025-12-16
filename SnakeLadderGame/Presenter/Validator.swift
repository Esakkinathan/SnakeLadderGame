//
//  Validator.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 14/12/25.
//

import Foundation


enum GameError: Error, LocalizedError {
    case nonNumericInput
    case valueOutOfRange
    case emptyInput
    case usernameMustStartWithLetter
    case usernameTooLong
    case usernameTooShort
    case invalidChoice
    
    var errorDescription: String? {
        var text: String = ""
        switch self{
        case .emptyInput:
            text = "Please Enter a Value"
        case .nonNumericInput:
            text = "Please enter only numbers"
        case .valueOutOfRange:
            text = "Please enter number between 1 - 4"
        case .usernameMustStartWithLetter:
            text = "User name must start with an alphabets"
        case .usernameTooShort:
            text = "User name requires minimum of length 4"
        case .usernameTooLong:
            text = "User name requires maximum of length 8"
        case .invalidChoice:
            text = "Please enter choice between 1 - 3"
//        default :
//            text = "An error Occured, Please try again....!"
        }
        return text
    }
}

class BaseValidator {

    func trimmed(_ input: String) throws -> String {
        let value = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else {
            throw GameError.emptyInput
        }
        return value
    }

    func integer(from input: String) throws -> Int {
        let value = try trimmed(input)
        guard let number = Int(value) else {
            throw GameError.nonNumericInput
        }
        return number
    }
}

final class CountValidator: BaseValidator {

    func validate(_ input: String) throws -> Int {
        let count = try integer(from: input)
        if count < 1 || count > 4 {
            throw GameError.valueOutOfRange
        }
        return count
    }
}


final class ChoiceValidator: BaseValidator {

    func validate(_ input: String) throws -> Int {
        let choice = try integer(from: input)
        if choice < 1 || choice > 1 {
            throw GameError.invalidChoice
        }
        return choice
    }
}

final class NameValidator: BaseValidator {

    func validate(_ input: String) throws -> String {
        let name = try trimmed(input)

        guard (4...8).contains(name.count) else {
            throw name.count < 4
                ? GameError.usernameTooShort
                : GameError.usernameTooLong
        }

        guard let firstChar = name.first, firstChar.isLetter else {
            throw GameError.usernameMustStartWithLetter
        }

        return name
    }
}
