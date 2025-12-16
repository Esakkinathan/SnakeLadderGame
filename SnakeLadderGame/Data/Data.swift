//
//  Data.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//


struct GameData {
    static let botName = "Bot"
    
}

typealias Position = Int
typealias PositionMap = [Position: Position]

enum Symbol: String {
    case snake = "🐍"
    case ladder = "🪜"
    
    static let empty = "⬜️"
    static let dice = "🎲"
    
    var getMessage: String {
        switch self{
        case .snake:
            return "hit by snake 🐍 moved"
        case .ladder:
            return "get a ladder 🪜 moved from"
        }
    }
}


enum PlayerId: CaseIterable {
    
    case A, B, C, D , X
    
    static func getDefaultPlayerID() -> PlayerId {
        return .A
    }
    static func getBotId() -> PlayerId {
        return .X
    }
}

class Player {
    
    let id: PlayerId
    var name: String
    var currentPosition: Position = 0
    var rolledTimes: Int = 0
    var winningOrder: Int?
    
    var hasWon: Bool {
        return winningOrder != nil
    }
    
    var hasStarted: Bool {
        return currentPosition != 0
    }
    
    var description: String {
        return "Player \(id) -> \(name) "
    }
    
    init(playerId id: PlayerId, playerName name: String) {
        self.id = id
        self.name = name
    }
    
}

protocol Dice {
    var maxValue: Int {get set}
    func roll() -> Int
}

class GameDice: Dice {
    var maxValue = 6
    
    func roll() -> Int{
        return Int.random(in: 1...maxValue)
    }
}
protocol GameProtocol: AnyObject {
    var players: [Player] { get set }
    var board: Board { get }
    var playersWon: Int { get set }
    var playerCount: Int { get }
    var boardSize: Int { get }
    var cellCount: Int { get }
    func addPlayer(of player: Player)
    func checkPositionOfSnakeOrLadder(of position: Position,_ symbol: Symbol) -> Bool
}
class Board {
    let size = 10
    var snakes: PositionMap = [19 : 4, 13 : 7, 48 : 14, 57 : 36, 68 : 49, 83 : 61, 87 : 66, 94 : 88, 98 : 84]
    var ladders: PositionMap = [6 : 24, 10 : 12, 20 : 38, 11 : 33, 40 : 59, 45 : 54, 72 : 91, 64 : 78, 86 : 96]
    var dice: Dice
    
    init(dice: Dice) {
        self.dice = dice
    }
}
class Game: GameProtocol {
    var players: [Player] = []
    var board: Board = Board(dice: GameDice())
    var playersWon: Int = 0
    var playerCount: Int {
        return players.count
    }
    
    var boardSize : Int {
        return board.size
    }
    
    var cellCount: Int {
        return board.size * board.size
    }
    
    func addPlayer(of player: Player){
        players.append(player)
    }
    
    func checkPositionOfSnakeOrLadder(of position: Position,_ symbol: Symbol) -> Bool {
        switch symbol {
        case .snake:
            return board.snakes[position] != nil
        case .ladder:
            return board.ladders[position] != nil
        }
    }
}
