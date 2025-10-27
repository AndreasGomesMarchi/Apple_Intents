//
//  ProductDetailIntent.swift
//  Coffee
//
//  Created by Andreas Gomes.
//

import AppIntents
import SwiftUI

struct ProductDetailIntent: AppIntent  {
    
    static var title: LocalizedStringResource = "Open Product Details"
    
    static var openAppWhenRun: Bool = false
    
    @Dependency
    var model: Model
    
    
    @Parameter(title: "Name",
               description: "Product name")
    var productName: String?


    @MainActor
    func perform() async throws -> some IntentResult & ReturnsValue<Double?> & ProvidesDialog & ShowsSnippetView {
                
        if productName == nil {
            productName = try await $productName.requestValue("Which product ?")
        }
        
        if let productName {
            if let item = model.find(product: productName) {
                let price = item.price.formatted(.dolar())
                let image = item.image
                let dialog = IntentDialog("The \(item.name) costs \(price)!")
                return .result(value: item.price,
                               dialog: dialog, view: Image(image)) //O image esta sendo passado como se fosse um "pequeno" espaço da view. Para mostra-la ou para colocar out5ra view qualquer, é precisso chamar o ShowsSinppetView!
            } else {
                let dialog = IntentDialog("Product \(productName) not found!")
                return .result(value: nil,
                               dialog: dialog)
                
               
            }
        } else {
            let dialog = IntentDialog("Product name not specified!")
            return .result(value: nil,
                           dialog: dialog)
        }

    }
    
}
