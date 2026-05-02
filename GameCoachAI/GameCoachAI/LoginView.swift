import SwiftUI

struct LoginView: View {
    
    @ObservedObject var viewModel: GameCoachViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("GameCoachAI")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Upload gameplay. Get coaching feedback.")
                .foregroundColor(.secondary)
            
            TextField("Email", text: $viewModel.email)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
            
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
            
            Button("Login") {
                viewModel.login()
            }
            .buttonStyle(.borderedProminent)
            
            Button("Create Account") {
                viewModel.signUp()
            }
            .buttonStyle(.bordered)
            
            if !viewModel.errorMessage.isEmpty {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .multilineTextAlignment(.center)
            }
        }
        .padding()
    }
}

