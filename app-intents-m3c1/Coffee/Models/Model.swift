import Foundation

@MainActor
@Observable
class Model {

    var selectedTab: CoffeeTab = .menu

    var drinks: [MenuItem] = []
    var foods: [MenuItem] = []
    var favorites: [MenuItem] = []

    var orders: [Order] = []
    var bag: Order = Order()
        
    
    init() {
        try? loadLocalData()
    }
}

// Actions
extension Model {
    func loadLocalData() throws {
        drinks = try DataProvider.allDrinks()
        foods = try DataProvider.allFoods()

        orders = try DataProvider.allOrders()

    }
    
    func find(product productName:String) -> MenuItem? {
        fullList().filter({$0.name == productName}).first
    }
    
    func fullList() -> [MenuItem] {
        drinks + foods
    }


    
    func buyAgain(_ order: Order) {
        bag = order
    }
    
    func finishOrder() {
        orders.append(bag)
        bag = Order()
    }
    
    func isFavorite(item: MenuItem) -> Bool {
        favorites.contains(item)
    }
    
    func toogleFavorite(for item: MenuItem) {
        if isFavorite(item: item) {
            favorites.removeAll(where: { $0.id == item.id })
        } else {
            favorites.append(item)
        }
    }
}
