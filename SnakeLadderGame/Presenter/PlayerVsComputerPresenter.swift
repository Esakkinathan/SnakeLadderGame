//
//  P.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 14/12/25.
//
import Foundation

class PlayerVsComputerPresenter: BasePresenter {

    override func initialize() {
        super.initialize()
        let id = PlayerId.getDefaultPlayerID()
        view?.readPlayerName(id: id)
        game.addPlayer(of: Player(playerId: PlayerId.getBotId(), playerName: GameData.botName))
    }
        
    override func execute() {
        super.execute()
        executeGameLoop(isVsComputer: true)
        let players = getPlayers()
        let winner = players[0].hasWon ? players[0] : players[1]
        let loser = players[1].hasWon ? players[0] : players[1]
        view?.printPlayerVsComputer(winner: winner, loser: loser)
        quit()
    }
    
}
