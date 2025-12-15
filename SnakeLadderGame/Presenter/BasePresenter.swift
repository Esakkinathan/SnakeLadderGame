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
    func printBoard(snakes: PositionMap, ladders: PositionMap, players: [Player])
    func printMessage(_ message: String)
    
    func readPlayerName(id: PlayerIds)
    func readNumberOfPlayers()
    func askRollDice(player: Player)

    
}
protocol PresenterDomainProtocol: AnyObject {
    var game: GameProtocol {get}
    var dice: Dice {get}
    var addPlayerUseCase: AddPlayerUseCase {get}
    var movePlayerUseCase: MovePlayerUseCase {get}
    var sortWinnersUseCase: SortWinnersUseCase {get}
    func rollDice(for player: Player) -> Int
    func getPlayers() -> [Player]
    func getSnakes() -> PositionMap
    func getLadders() -> PositionMap
}
protocol Presenter {
    var domain: PresenterDomainProtocol {get}

    func initialize()
    func start()
    func quit()

}

class BasePresenter: Presenter,PresenterProtocol, DomainDelegate {
    
    weak var view: ViewProtocol?
    var domain: PresenterDomainProtocol
    var playerCount: Int = 0
    var playersWon: Int = 0
    init(view: ViewProtocol? = nil, domain: PresenterDomainProtocol) {
        self.view = view
        self.domain = domain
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
    
    func start() {
        view?.printPlayers(players: domain.getPlayers())
    }
    func quit() {
        view?.printMessage("\n-----Game Ends-----\nThank You For Playing")
        exit(0)
    }
    
    // Console View Delegate methods implementations
    func didRequestQuit() {
        quit()
    }
    
    func didRequestPlayersCount(_ input: String) {
        do{
            let count = try CountValidator().validateInteger(input: input)
            playerCount = count
        } catch {
            view?.printMessage("Error Occured: \(error.localizedDescription)\n Restart the game")
            quit()
        }
        
    }

    func didRequestPlayerName(for id: PlayerIds, playerName name: String) {
        do{
            let playerName = try NameValidator().validate(input: name)
            domain.addPlayerUseCase.execute(playerId: id, playerName: playerName)
        } catch {
            view?.printMessage("Error Occured: \(error.localizedDescription)\n Restart the game")
            quit()
        }
    }
    func didRequestRollDice(for player: Player){}

    
    //Domain View Delegate methods implementation
    
    func didRollDice(player: Player, value: Int){
        view?.printMessage(player.description + "rolled \(Symbols.dice): \(value)")
    }
    
    func didHitSnake(player: Player, from: Position, to: Position){
        view?.printMessage(player.description + "hit by snake 🐍 moved from \(from) to \(to) \n")
    }
    
    func didClimbLadder(player: Player, from: Position, to: Position){
        view?.printMessage(player.description + "get a ladder 🪜 moved from \(from) to \(to) \n")
    }
    
    func didSkipTurn( reason: String){
        view?.printMessage(reason)
    }
    
    func didMovePlayer(player: Player, to: Position){
        view?.printMessage(player.description + "moved to \(to)")
    }
    
    func didSortWinners(players: [Player]){
        view?.printWinners(winners: players)
    }

}
