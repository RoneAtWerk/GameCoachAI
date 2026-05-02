import SwiftUI

struct UploadView: View {
    
    @ObservedObject var viewModel: GameCoachViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Gameplay Analysis")
                .font(.title)
                .fontWeight(.bold)
            
            TextField("Game Title, example: Valorant", text: $viewModel.gameTitle)
                .textFieldStyle(.roundedBorder)
            
            TextField("Video Name, example: ranked_match_1.mp4", text: $viewModel.videoName)
                .textFieldStyle(.roundedBorder)
            
            VStack(spacing: 10) {
                Image(systemName: "video.badge.plus")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                
                Text("Video Upload Simulation")
                    .fontWeight(.semibold)
                
                Text("For this class version, the app simulates uploading and analyzing a gameplay clip. A future version would connect this to Firebase Storage and real AI video analysis.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(Color.gray.opacity(0.15))
            .cornerRadius(12)
            
            Button("Generate Coaching Feedback") {
                viewModel.generateFeedback()
            }
            .buttonStyle(.borderedProminent)
            
            if !viewModel.feedback.isEmpty {
                NavigationLink("View Results") {
                    ResultsView(viewModel: viewModel)
                }
                .buttonStyle(.bordered)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Analyze")
    }
}
