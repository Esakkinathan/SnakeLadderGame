//
//  addPlayerUseCase.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 13/12/25.
//

extension BasePresenter {
    
    func movePlayerUseCase(player: Player, rolledValue: Int) {
        player.rolledTimes += 1
        
        if !player.hasStarted {
            if rolledValue != 1 {
                view?.printMessage(player.description + "needs value 1 to start the game")
                return
            }
        }
        
        var movedPosition = player.currentPosition + rolledValue
        
        if movedPosition == game.cellCount {
            player.winningOrder = 0
            player.currentPosition = movedPosition
            return
        }
        
        if movedPosition > game.cellCount{
            movedPosition = (game.cellCount * 2) - movedPosition
        }
        
        let isSnake = game.checkPositionOfSnakeOrLadder(of: movedPosition, Symbol.snake)
        let isLadder = game.checkPositionOfSnakeOrLadder(of: movedPosition, Symbol.ladder)
        
        if isSnake || isLadder{
            movedPosition = movePlayerPosition(player: player, fromPosition: movedPosition, symbol: isSnake ? Symbol.snake : Symbol.ladder)
        }

        player.currentPosition = movedPosition
        view?.printMessage(player.description + "moved to \(player.currentPosition)")
    }
    
    private func movePlayerPosition(player: Player, fromPosition: Position, symbol: Symbol) -> Position {
        var toPosition: Position?
        
        switch symbol {
        case .snake:
            toPosition = getSnakes()[fromPosition]!
        case .ladder:
            toPosition = getLadders()[fromPosition]!
        }
        
        view?.printMessage(player.description + symbol.getMessage + " from \(fromPosition) to \(toPosition!) \n")
        return toPosition!
    }
    
    func sortWinnersUseCase() {
        game.players.sort { $0.winningOrder! < $1.winningOrder! }
        view?.printWinners(winners: getPlayers())
    }
}
