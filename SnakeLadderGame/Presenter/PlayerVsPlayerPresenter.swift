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
            let id = PlayerId.allCases[ind]
            view?.readPlayerName(id: id)
        }
    }
    
    override func execute() {
        super.execute()
        executeGameLoop(isVsComputer: false)
        sortWinnersUseCase()
        quit()
    }
}
