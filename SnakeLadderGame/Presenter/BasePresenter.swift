//
//  BasePresenter.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 14/12/25.
//

import Foundation

protocol ViewProtocol: AnyObject {
    func printPlayers(players: [Player])
    func printWinners(winners: [Player])
    func printPlayerVsComputer(winner: Player, loser: Player)
    func printBoard(snakes: PositionMap, ladders: PositionMap, players: [Player], boardSize: Int)
    func printMessage(_ message: String)
    
    func readPlayerName(id: PlayerId)
    func readNumberOfPlayers()
    func showToRollDiceOrQuit(player: Player)
}

protocol Presenter {
    var game: GameProtocol {get}
    func initialize()
    func execute()
    func quit()

}

class BasePresenter: Presenter {
    weak var view: ViewProtocol?
    var game: GameProtocol
    var playerCount: Int = 0
    var playersWon: Int = 0
    
    init(view: ViewProtocol? = nil, game: GameProtocol) {
        self.view = view
        self.game = game
    }
    
    func initialize() {
        let message = """
            -------Snake and Ladders-------\n
            Game Rules:
            Press \"[Enter]\" to roll dice
            Press Q to quit the game
            Lets play the game....!
            
            """
        view?.printMessage(message)
    }
    
    func execute() {
        view?.printPlayers(players: getPlayers())
    }
    func quit() {
        view?.printMessage("\n-----Game Ends-----\nThank You For Playing")
        exit(0)
    }
}
extension BasePresenter: PresenterProtocol{
    
    func didRequestQuit() {
        quit()
    }
    
    func didRequestPlayersCount(_ input: String) {
        do{
            let count = try CountValidator().validate(input)
            playerCount = count
        } catch {
            view?.printMessage("Error Occured: \(error.localizedDescription)\n Restart the game")
            quit()
        }
        
    }

    func didRequestPlayerName(for id: PlayerId, playerName name: String) {
        do{
            let playerName = try NameValidator().validate(name)
            game.addPlayer(of: Player(playerId: id, playerName: playerName))
        } catch {
            view?.printMessage("Error Occured: \(error.localizedDescription)\n Restart the game")
            quit()
        }
    }
    func didRequestRollDice(for player: Player){}
}


extension BasePresenter{
    func getPlayers() -> [Player] {
        return game.players
    }
    
    func getSnakes() -> PositionMap {
        return game.board.snakes
    }
    
    func getLadders() -> PositionMap {
        return game.board.ladders
    }
    func rollDice() -> Int {
        return game.board.dice.roll()
    }
}
