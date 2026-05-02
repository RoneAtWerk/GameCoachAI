import SwiftUI

struct ResultsView: View {
    
    @ObservedObject var viewModel: GameCoachViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text("Coaching Results")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Game: \(viewModel.gameTitle.isEmpty ? "Unknown Game" : viewModel.gameTitle)")
                .font(.headline)
            
            Text("Video: \(viewModel.videoName.isEmpty ? "Gameplay Clip" : viewModel.videoName)")
                .foregroundColor(.secondary)
            
            Divider()
            
            Text("Feedback")
                .font(.headline)
            
            ForEach(viewModel.feedback, id: \.self) { item in
                HStack(alignment: .top) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    
                    Text(item)
                }
                .padding(.vertical, 4)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Results")
    }
}

