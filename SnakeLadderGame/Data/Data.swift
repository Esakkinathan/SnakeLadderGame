//
//  Data.swift
//  SnakeLadderGame
//
//  Created by Esakkinathan B on 11/12/25.
//


struct GameData {
    static let boardSize = 10
    static let botName = "Bot"
    static var cellCount: Int {
        return boardSize * boardSize
    }
}

typealias Position = Int
typealias PositionMap = [Position: Position]

enum Symbols {
    static let snake = "🐍"
    static let ladder = "🪜"
    static let empty = "⬜️"
    static let dice = "🎲"
}


enum PlayerIds: String, CaseIterable {
    case A = "A", B = "B", C = "C", D = "D", BOT = "X"
    func getDefaultPlayerID() {
        
    }
}

class Player {
    
    let id: PlayerIds
    var name: String
    var currentPosition: Position = 0
    var rolledTimes: Int = 0
    var winningPosition: Int?
    
    var hasWon: Bool {
        return winningPosition != nil
    }
    
    var hasStarted: Bool {
        return currentPosition != 0
    }
    
    var description: String {
        return "Player \(id.rawValue) -> \(name) "
    }
    
    
    

    init(playerId id: PlayerIds, playerName name: String) {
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
    var players: [Player] {get set}
    var snakes: PositionMap {get}
    var ladders: PositionMap {get}
    func addPlayer(playerId id: PlayerIds, playerName name: String)
    func checkForSnakeOrLadder(positionMap: PositionMap, position: Position) -> Int?
}
class Game: GameProtocol {
    var players: [Player]
    let snakes: PositionMap = [19 : 4, 13 : 7, 48 : 14, 57 : 36, 68 : 49, 83 : 61, 87 : 66, 94 : 88, 98 : 84]
    let ladders: PositionMap = [6 : 24, 10 : 12, 20 : 38, 11 : 33, 40 : 59, 45 : 54, 72 : 91, 64 : 78, 86 : 96]
    init() {
        self.players = []
    }
    
    func addPlayer(playerId id: PlayerIds, playerName name: String){
        players.append(Player(playerId: id, playerName: name))
    }
    
    func checkForSnakeOrLadder(positionMap: PositionMap, position: Position) -> Int? {
         
        if let toPosition = positionMap[position]{
            return toPosition
        }
        return nil
    }
}

