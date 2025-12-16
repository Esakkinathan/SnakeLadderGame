//
//  main.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//

import Foundation

protocol ControllerViewProtocol: AnyObject {
    func printMessage(_ message: String)
    func getChoice()
}

protocol MainPresenterProtocol {
    func didRequestChoice(input: String)
}

class ControllerView: ControllerViewProtocol {
    var delegate: MainPresenterProtocol
    
    init(delegate: MainPresenterProtocol) {
        self.delegate = delegate
    }
    
    func printMessage(_ message: String) {
        print(message)
    }
    
    func getChoice() {
        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines){
            delegate.didRequestChoice(input: input)
        }
    }
    
}


class Introduction{
    static let shared = Introduction()
    
    private init() {
        
    }
    func getIntroduceMessage() -> String{
    return """
        -------Snake and Ladders-------\n
        Game Modes:
        1. 1 Player vs Computer
        2. Player only (Maximum 4 player allowed
        3. Exit
        """
    }
}

class MainPresenter: MainPresenterProtocol {
    weak var controllerView: ControllerViewProtocol?
    var game: GameProtocol = Game()
    var userChoice: Int = 0
    
    func didRequestChoice(input: String) {
        do{
            let choice = try ChoiceValidator().validate(input)
            userChoice = choice
        } catch {
            print("Error Occured: \(error.localizedDescription)\n Restart the game")
            exit(0)
        }
    }
    
    func start() {
        controllerView?.printMessage(Introduction.shared.getIntroduceMessage())
        controllerView?.getChoice()
        var presenter: BasePresenter?
        switch userChoice{
        case 1:
            presenter = PlayerVsComputerPresenter(game: game)
        case 2:
            presenter = PlayerVsPlayerPresenter(game: game)
        default:
            print("Exiting....!")
            return
        }
        run(presenter: presenter!)
    }
    func run(presenter: BasePresenter) {
        let consoleView = ConsoleView(delegate: presenter)
        presenter.view = consoleView
        presenter.initialize()
        presenter.execute()
    }

}

var mainPresenter = MainPresenter()
var controllerView = ControllerView(delegate: mainPresenter)

mainPresenter.controllerView = controllerView
mainPresenter.start()
