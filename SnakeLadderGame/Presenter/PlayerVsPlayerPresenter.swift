//
//  PlayerVsPlayerPresenter.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 14/12/25.
//

import Foundation


class PlayerVsPlayerPresenter: BasePresenter {
    
    override func initialize() {
        super.initialize()
        view?.readNumberOfPlayers()
        for ind in 0..<playerCount {
            let id = PlayerIds.allCases[ind]
            view?.readPlayerName(id: id)
        }
    }
    
    override func start() {
        let gameLoop = GameLoop(domain: domain, view: view ?? nil , isVsComputer: false, playerCount: playerCount)
        gameLoop.run()
        domain.sortWinnersUseCase.execute()
        quit()
    }
}
