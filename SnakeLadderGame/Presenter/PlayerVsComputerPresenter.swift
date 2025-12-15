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
        let id = PlayerIds.allCases[0]
        view?.readPlayerName(id: id)
        domain.addPlayerUseCase.execute(playerId: PlayerIds.BOT, playerName: GameData.botName)
        playerCount = 2
    }
        
    override func start() {
        super.start()
        let gameLoop = GameLoop(domain: domain, view: view ?? nil , isVsComputer: true, playerCount: playerCount)
        gameLoop.run()
        
        let players = domain.getPlayers()
        let winner = players[0].hasWon ? players[0] : players[1]
        let loser = players[1].hasWon ? players[0] : players[1]
        view?.printPlayerVsComputer(winner: winner, loser: loser)
        quit()
    }
    
}
