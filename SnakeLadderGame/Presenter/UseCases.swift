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
    func execute(of player: Player){
        game.addPlayer(of: player )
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
        
        var isSnake = game.checkPositionOfSnakeOrLadder(position: movedPosition, symbol: Symbol.snake)
        var isLadder = game.checkPositionOfSnakeOrLadder(position: movedPosition, symbol: Symbol.ladder)
        
        if isSnake || isLadder{
            movedPosition = movedPlayerPosition(player: player, position: movedPosition, symbol: isSnake ? Symbol.snake : Symbol.ladder)
        }

        player.currentPosition = movedPosition
        delegate?.didMovePlayer(player: player, to: movedPosition)
    }
    
    private func movedPlayerPosition(player: Player, position: Position, symbol: Symbol) -> Position{
        switch symbol{
        case .snake:
            return game.snakes[position]!
        case .ladder:
            return game.ladders[position]!
        }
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
