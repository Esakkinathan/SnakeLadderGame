//
//  Domain.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//

extension BasePresenter {
        
    func executeGameLoop(isVsComputer: Bool) {
        let players = getPlayers()

        while game.playersWon < game.playerCount {
            for player in players {
                
                if player.hasWon {
                    continue
                }

                playTurn(for: player, isVsComputer: isVsComputer, extraCount: 0)

                if player.hasWon && isVsComputer {
                    return
                }
            }

            view?.printPlayers(players: players)
            view?.printBoard(snakes: getSnakes(), ladders: getLadders(), players: players, boardSize: game.boardSize)
        }
    }
    
    func checkWin(for player: Player, isVsComputer: Bool) -> Bool {
        guard player.hasWon else { return false }

        if isVsComputer {
            return true
        }

        player.winningOrder = playersWon + 1
        playersWon += 1
        return true
    }
    
    func playTurn(for player: Player, isVsComputer: Bool, extraCount: Int) {

        if extraCount >= 3 { return }

        
        if !isVsComputer && player.id != PlayerId.getBotId() {
            view?.showToRollDiceOrQuit(player: player)
        }
        
        let rolledValue = rollDice()
        
        view?.printMessage(player.description + "rolled \(Symbol.dice): \(rolledValue)")
        
        movePlayerUseCase(player: player, rolledValue: rolledValue)

        if checkWin(for: player, isVsComputer: isVsComputer) {
            return
        }

        if rolledValue == 6 {
            view?.printMessage(
                "\(player.description) gets another chance to roll the \(Symbol.dice)"
            )
            playTurn(for: player, isVsComputer: isVsComputer, extraCount: extraCount + 1)
        }
    }
}
