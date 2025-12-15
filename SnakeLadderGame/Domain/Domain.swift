//
//  Domain.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 14/12/25.
//

import Foundation


protocol DomainDelegate: AnyObject {
    func didRollDice(player: Player, value: Int)
    func didHitSnake(player: Player, from: Position, to: Position)
    func didClimbLadder(player: Player, from: Position, to: Position)
    func didSkipTurn(reason: String)
    func didMovePlayer(player: Player, to: Position)
    func didSortWinners(players: [Player])
}

class Domain: PresenterDomainProtocol {
    
    var game: GameProtocol
    var dice: Dice
    weak var delegate: DomainDelegate?
    var addPlayerUseCase: AddPlayerUseCase
    var movePlayerUseCase: MovePlayerUseCase
    var sortWinnersUseCase: SortWinnersUseCase
    
    init(dice: Dice ,game: GameProtocol, delegate: DomainDelegate? = nil) {
        self.game = game
        self.dice = dice
        self.delegate = delegate
        self.addPlayerUseCase = AddPlayerUseCase(game: game)
        self.movePlayerUseCase = MovePlayerUseCase(game: game, delegate: delegate)
        self.sortWinnersUseCase = SortWinnersUseCase(game: game, delegate: delegate)
    }
    func setDelegate(delegate: DomainDelegate?) {
        self.delegate = delegate
        self.movePlayerUseCase.delegate = delegate
        self.sortWinnersUseCase.delegate = delegate
    }
    
    func rollDice(for player: Player) -> Int {
        let value = dice.roll()
        delegate?.didRollDice(player: player, value: value)
        return value
        
    }
    
    func getPlayers() -> [Player] {
        return game.players
    }
    
    func getSnakes() -> PositionMap {
        return game.snakes
    }
    
    func getLadders() -> PositionMap {
        return game.ladders
    }
    
}
