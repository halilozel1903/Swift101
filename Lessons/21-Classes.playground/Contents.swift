//: # Classes
//: A class is a reference. Two constants can point to the same object.
class Player {
    let name: String
    var goals = 0

    init(name: String) {
        self.name = name
    }

    func score() {
        goals += 1
    }
}
let player = Player(name: "Alex")
let samePlayer = player
samePlayer.score()
print(player.goals, player === samePlayer)
//> 1 true

//: A subclass gets everything from its parent, and can change it with `override`.
final class Goalkeeper: Player {
    var saves = 0

    override func score() {
        super.score()
        print("A goalkeeper scored!")
    }
}
let keeper = Goalkeeper(name: "Volkan")
keeper.score()
keeper.saves = 7
print(keeper.name, keeper.goals, keeper.saves)
//> A goalkeeper scored!
//> Volkan 1 7

//: `deinit` runs when nobody uses the object anymore.
final class Door {
    deinit { print("The door is gone") }
}
var door: Door? = Door()
door = nil
//> The door is gone
