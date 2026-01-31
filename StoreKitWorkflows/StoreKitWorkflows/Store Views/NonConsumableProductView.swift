import Foundation
import StoreKit
import SwiftUI
// A single view that displays all of the non-consumable products the store contains.
struct NonConsumableProductView: View {
    @Environment(Store.self) private var store: Store

    var body: some View {
        @Bindable var store = store
        VStack {
            StoreView(ids: ProductID.nonconsumables)
                .storeButton(.hidden, for: .cancellation)
                .storeButton(.visible, for: .restorePurchases)
        }
        .padding()
    }
}

