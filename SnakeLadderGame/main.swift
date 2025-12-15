//
//  main.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//

import Foundation

struct Introduction {
    
    func introduce() {
        let text = """
            -------Snake and Ladders-------\n
            Game Modes:
            1. 1 Player vs Computer
            2. Player only (Maximum 4 player allowed
            3. Exit
            """
        print(text)
    }
}


struct SnakeAndLadder {
    var game: GameProtocol
    var dice: Dice
    var domain: Domain
    
    init(){
        game = Game()
        dice = GameDice()
        domain = Domain(dice: dice, game: game)
    }
    
    func getInput() -> String{
        return readLine() ?? ""
    }
        
    func start(){
        Introduction().introduce() 
        do{
            let choice = try ChoiceValidator().validateInteger(input: getInput())
            
            switch choice{
            case 1:
                let presenter = PlayerVsComputerPresenter(domain: domain)
                run(presenter: presenter)
            case 2:
                let presenter = PlayerVsPlayerPresenter(domain: domain)
                run(presenter: presenter)
            default:
                print("Exiting....!")
                return
            }
            
        } catch {
            print("Error Occured: \(error.localizedDescription)\n Restart the game")
        }
    }
    
    func run(presenter: BasePresenter) {
        let consoleView = ConsoleView(delegate: presenter)
        presenter.view = consoleView
        domain.setDelegate(delegate: presenter)
        presenter.initialize()
        presenter.start()
    }
}

var snakeAndLadder = SnakeAndLadder()
snakeAndLadder.start()
