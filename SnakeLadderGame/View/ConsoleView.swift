//
//  View.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//

protocol PresenterProtocol: AnyObject {
    func didRequestPlayerName(for id: PlayerIds, playerName name: String)
    func didRequestPlayersCount(_ input: String)
    func didRequestRollDice(for player: Player)
    func didRequestQuit()
    
}

import Foundation

class ConsoleView: ViewProtocol {
    var delegate: PresenterProtocol
    
    init(delegate: PresenterProtocol) {
        self.delegate = delegate
    }
    
    func printMessage(_ message: String){
        print(message)
    }
        
    func printBoard(snakes: PositionMap, ladders: PositionMap, players: [Player]) {

        let cellWidth = 7
        let boardSize = GameData.boardSize

        var playerSymbolsAtPosition: [Int: String] = [:]

        for player in players where !player.hasWon {
            let pos = player.currentPosition
            playerSymbolsAtPosition[pos, default: ""] += player.id.rawValue + " "
        }

        for row in (0..<boardSize).reversed() {

            var cells: [String] = []

            for col in 0..<boardSize {

                let position = row * boardSize + col + 1
                let cellSymbol: String

                if let to = snakes[position] {
                    cellSymbol = Symbols.snake + "->" + "\(to)"
                }
                else if let to = ladders[position] {
                    cellSymbol = Symbols.ladder + "->" + "\(to)"
                }
                else if let playerSymbol = playerSymbolsAtPosition[position] {
                    cellSymbol = playerSymbol
                }
                else {
                    cellSymbol = Symbols.empty
                }

                cells.append(cellSymbol.padding(toLength: cellWidth, withPad: " ", startingAt: 0))
            }
            if row % 2 != 0 {
                cells.reverse()
            }
            print(cells.joined())
            print()
        }
    }

    func printPlayers(players: [Player]) {
        print("\n----Summary----")
        for player in players{
            var text = player.description
            text += player.hasStarted && player.hasWon ? "finished the game...!" : "currently at: \(player.currentPosition)"
            print(text)
        }
        print("\n")
    }
    
    
    func printPlayerVsComputer(winner: Player, loser: Player) {
        print("\n-----Result-----")
        print(winner.description + "Won the Game...! rolled \(Symbols.dice) for \(winner.rolledTimes) times.")
        print(loser.description + "Loss the Game...! rolled \(Symbols.dice) for \(loser.rolledTimes) times.")
    }
    
    func printWinners(winners: [Player]) {
        print("----Winners----")
        winners.forEach{
            print($0.description + "rolled \(Symbols.dice) for \($0.rolledTimes) times, secured position: \($0.winningOrder!) ")
        }
    }
    
    func readNumberOfPlayers() {
        print("Enter Number Players (Max: 4)")
        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) {
            delegate.didRequestPlayersCount(input)
        }
        
    }
    
    func readPlayerName(id: PlayerIds) {
        print("Enter Player \(id.rawValue) Name: ")
        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) {
            delegate.didRequestPlayerName(for: id, playerName: input)
        }
    }
    
    func askRollDice(player: Player) {
        print("\(player.description) press enter to roll the \(Symbols.dice)! or press \'Q\' and enter to quit")
//        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines).uppercased() {
//            if input == "Q" {
//                delegate.didRequestQuit()
//            } else if input.isEmpty {
                delegate.didRequestRollDice(for: player)
//            }
//        }
    }
    

}
