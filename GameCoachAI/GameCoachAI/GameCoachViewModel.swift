import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

class GameCoachViewModel: ObservableObject {
    
    @Published var user: User?
    @Published var email = ""
    @Published var password = ""
    @Published var gameTitle = ""
    @Published var videoName = ""
    @Published var feedback: [String] = []
    @Published var history: [AnalysisResult] = []
    @Published var errorMessage = ""
    
    private let db = Firestore.firestore()
    
    init() {
        self.user = Auth.auth().currentUser
        fetchHistory()
    }
    
    func signUp() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
                return
            }
            
            self.user = result?.user
            self.fetchHistory()
        }
    }
    
    func login() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
                return
            }
            
            self.user = result?.user
            self.fetchHistory()
        }
    }
    
    func logout() {
        do {
            try Auth.auth().signOut()
            self.user = nil
            self.email = ""
            self.password = ""
            self.history = []
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
    
    func generateFeedback() {
        let possibleFeedback = [
            "Your positioning was too exposed during fights.",
            "You hesitated before committing to engagements.",
            "You should use cover more often instead of standing in open areas.",
            "Your reaction timing could improve with more consistent crosshair placement.",
            "You should review your deaths and identify whether they came from bad positioning or poor timing.",
            "You played too aggressively without enough information.",
            "Your decision-making improved when you slowed down and waited for better opportunities.",
            "You should communicate earlier before entering fights.",
            "You need to rotate sooner when pressure builds on the opposite side of the map.",
            "Your aim was solid, but your movement made you easier to hit."
        ]
        
        feedback = Array(possibleFeedback.shuffled().prefix(4))
        saveAnalysis()
    }
    
    func saveAnalysis() {
        guard let uid = user?.uid else { return }
        
        let newResult = AnalysisResult(
            id: UUID().uuidString,
            gameTitle: gameTitle.isEmpty ? "Unknown Game" : gameTitle,
            videoName: videoName.isEmpty ? "Gameplay Clip" : videoName,
            feedback: feedback,
            date: Date()
        )
        
        do {
            try db.collection("users")
                .document(uid)
                .collection("analyses")
                .document(newResult.id)
                .setData(from: newResult)
            
            history.insert(newResult, at: 0)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func fetchHistory() {
        guard let uid = user?.uid else { return }
        
        db.collection("users")
            .document(uid)
            .collection("analyses")
            .order(by: "date", descending: true)
            .getDocuments { snapshot, error in
                
                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }
                
                self.history = snapshot?.documents.compactMap { document in
                    try? document.data(as: AnalysisResult.self)
                } ?? []
            }
    }
}
