import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = GameCoachViewModel()
    
    var body: some View {
        if viewModel.user == nil {
            LoginView(viewModel: viewModel)
        } else {
            HomeView(viewModel: viewModel)
        }
    }
}

#Preview {
    ContentView()
}
