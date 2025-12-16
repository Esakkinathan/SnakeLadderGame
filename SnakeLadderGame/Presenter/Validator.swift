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

protocol Validator {
    associatedtype Item
    func validateStringIsEmpty(input: String) throws -> Item
}



class BaseValidator: Validator{
    typealias Item = String
    
    func validateStringIsEmpty(input: String) throws -> Item {
        let data = input.trimmingCharacters(in: .whitespaces)
        if data.isEmpty {
            throw GameError.emptyInput
        }
        return data
    }
    func validateIsInteger(input: String) throws -> Int{
        let data = try validateStringIsEmpty(input: input)
        guard let number = Int(data) else {
           throw GameError.nonNumericInput
       }
        return number
    }
}

class CountValidator: BaseValidator {
    
    func validateCount(input: String)throws -> Int {
        let count = try super.validateIsInteger(input: input)
        if count > 4 || count < 1  {
            throw GameError.valueOutOfRange
        }
        return count
    }
}

class ChoiceValidator: BaseValidator {
    func validateChoice(input: String) throws -> Int{
        let choice = try super.validateIsInteger(input: input)
        if choice < 1 || choice > 3{
            throw GameError.invalidChoice
        }
        return choice
    }
}

class NameValidator: BaseValidator {
    func validateName(input: String) throws -> String {
        let name = try super.validateStringIsEmpty(input: input)
        guard name.count > 4 else {
            throw GameError.usernameTooShort
        }
        guard name.count < 8 else {
            throw GameError.usernameTooLong
        }
        guard name.first!.isLetter else {
            throw GameError.usernameMustStartWithLetter
        }
        return name
    }
}
