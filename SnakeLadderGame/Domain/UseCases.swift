//
//  addPlayerUseCase.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 13/12/25.
//

struct AddPlayerUseCase {
    var game: GameProtocol
    init(game: GameProtocol){
        self.game = game
    }
    func execute(playerId id: PlayerIds, playerName name: String){
        game.addPlayer(playerId: id, playerName: name)
    }
}

struct MovePlayerUseCase {
    var game: GameProtocol
    weak var delegate: DomainDelegate?
    init(game: GameProtocol, delegate: DomainDelegate?){
        self.game = game
        self.delegate = delegate
    }
    
    func execute(player: Player, steps: Int) {
        player.rolledTimes += 1
        
        if !player.hasStarted {
            if steps != 1 {
                delegate?.didSkipTurn(reason: player.description + "needs value 1 to start the game")
                return
            }
        }
        var movedPosition = player.currentPosition + steps
        
        if movedPosition == GameData.cellCount {
            player.winningOrder = 0
            player.currentPosition = movedPosition
            return
        }
        
        if movedPosition > GameData.cellCount{
            movedPosition = (GameData.cellCount * 2) - movedPosition
        }
        movedPosition = applySnakeOrLadder(player: player, position: movedPosition)
        player.currentPosition = movedPosition
        delegate?.didMovePlayer(player: player, to: movedPosition)
    }
    
    private func applySnakeOrLadder(player: Player, position: Position) -> Position {
        var currentPosition = position
        if let toPosition = game.checkForSnakeOrLadder(positionMap: game.snakes, position: currentPosition) {
            delegate?.didHitSnake(player: player, from: currentPosition, to: toPosition)
            currentPosition = toPosition
        }
        else if let toPosition = game.checkForSnakeOrLadder(positionMap: game.ladders, position: currentPosition) {
            delegate?.didClimbLadder(player: player, from: currentPosition, to: toPosition)
            currentPosition = toPosition
        }
        return currentPosition
    }
}


struct SortWinnersUseCase {
    private let game: GameProtocol
    weak var delegate: DomainDelegate?
    
    init(game: GameProtocol, delegate: DomainDelegate?) {
        self.game = game
        self.delegate = delegate
    }
    
    func execute() {
        game.players.sort { $0.winningOrder! < $1.winningOrder! }
        delegate?.didSortWinners(players: game.players)
    }
}
