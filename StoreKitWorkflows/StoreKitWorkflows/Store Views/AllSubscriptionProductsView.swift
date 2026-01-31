import Foundation
import StoreKit
import SwiftUI
// A single view that contains all of the subscription products the store contains.
struct AllSubscriptionProductsView: View {
    @Environment(Store.self) private var store: Store

    var body: some View {
        @Bindable var store = store
        VStack {
            StoreView(ids: ProductID.subscriptions)
                .storeButton(.hidden, for: .cancellation)
                .storeButton(.visible, for: .restorePurchases)
        }
        .padding()
    }
}

