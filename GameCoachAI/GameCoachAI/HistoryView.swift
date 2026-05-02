import SwiftUI

struct HistoryView: View {
    
    @ObservedObject var viewModel: GameCoachViewModel
    
    var body: some View {
        List {
            ForEach(viewModel.history) { result in
                VStack(alignment: .leading, spacing: 8) {
                    Text(result.gameTitle)
                        .font(.headline)
                    
                    Text(result.videoName)
                        .foregroundColor(.secondary)
                    
                    ForEach(result.feedback, id: \.self) { feedback in
                        Text("• \(feedback)")
                            .font(.caption)
                    }
                    
                    Text(result.date.formatted())
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 6)
            }
        }
        .navigationTitle("History")
        .onAppear {
            viewModel.fetchHistory()
        }
    }
}
