//
//  Domain.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//

class GameLoop {
    private let domain: PresenterDomainProtocol
    private weak var view: ViewProtocol?
    private let isVsComputer: Bool
    private var playersWon: Int = 0
    private let playerCount: Int
    
    init(domain: PresenterDomainProtocol, view: ViewProtocol? = nil, isVsComputer: Bool, playerCount: Int) {
        self.domain = domain
        self.view = view
        self.isVsComputer = isVsComputer
        self.playerCount = playerCount
    }
    
    func run() {
        let players = domain.getPlayers()
        while playersWon <  playerCount {
            for player in players {
                if player.hasWon {
                    if isVsComputer {
                        return
                    }
                    continue
                }
                
                if !isVsComputer && player.id != PlayerIds.BOT {
                    view?.askRollDice(player: player)
                }                 
                let rolledValue = domain.rollDice(for: player)
                domain.movePlayerUseCase.execute(player: player, steps: rolledValue)
                
                if player.hasWon {
                    if isVsComputer {
                        return
                    }

                    player.winningOrder = playersWon + 1
                    playersWon += 1
                    continue
                }
                
                if rolledValue == 6 {
                    view?.printMessage("\(player.description) gets another chance to roll the \(Symbols.dice)")
                    extraTurn(for: player, count: 1)
                }
            }
            view?.printPlayers(players: players)
            view?.printBoard(snakes: domain.getSnakes(), ladders: domain.getLadders(), players: players)
        }
    }
        
    func extraTurn(for player: Player, count: Int) {
        if count >= 3 {
            return
        }
        if !isVsComputer && player.id != PlayerIds.BOT {
            view?.askRollDice(player: player)
        }

        let rolledValue = domain.rollDice(for: player)
        
        domain.movePlayerUseCase.execute(player: player, steps: rolledValue)
        
        if player.hasWon {
            if isVsComputer {
                return
            }
            player.winningOrder = playersWon + 1
            playersWon += 1
            return
        }
        
        if rolledValue == 6 {
            view?.printMessage("\(player.description) gets another chance to roll the \(Symbols.dice)")
            extraTurn(for: player, count: count+1)
        }
    }
    
}
