import Foundation
import UserNotifications

@MainActor
class DogViewModel: ObservableObject {
    
    // MARK: - Properties
    
    @Published var dogImageURL: URL?
    
    @Published var likeCount = 0 {
        didSet {
            checkMilestone(like: likeCount, dislike: dislikeCount)
        }
    }
    
    @Published var dislikeCount = 0 {
        didSet {
            checkMilestone(like: likeCount, dislike: dislikeCount)
        }
    }
    
    @Published var breedName = ""
    
    private var repository: DogRepositoryProtocol
    private let notificationViewModel = NotificationViewModel()

    
    
    // MARK: - init
    
    init(repository: DogRepositoryProtocol = DogRepository()) {
        self.repository = repository
        notificationViewModel.requestAuthorization()
        fetchRandomDogImage()
        
    }
    
    // MARK: - Functions
    
    func fetchRandomDogImage() {
        Task {
            do {
                let url = try await repository.fetchRandomDogImage()
                if let breedName = extractBreedName(from: url.absoluteString) {
                    self.breedName = breedName
                } else {
                    breedName = "No Breed found"
                }
                dogImageURL = url
            } catch {
                print("Error while loading: \(error)")
            }
        }
    }
    
    func likeAction() {
        likeCount += 1
        fetchRandomDogImage()
    }
    
    func dislikeAction() {
        dislikeCount += 1
        fetchRandomDogImage()
    }
    
    func extractBreedName(from urlString: String) -> String? {
        let searchKeyword = "breeds/"

        guard let range = urlString.range(of: searchKeyword) else {
            return nil
        }
        
        let substringFromBreed = urlString[range.upperBound...]
        var breed = ""
        for char in substringFromBreed {
            if char == "/" {
                break
            }
            breed.append(char)
        }
        
        return breed.isEmpty ? nil : breed
    }
    
    func greeting(name: String) -> String {
        return "Welcome to DogLike, \(name)!"
    }
    
    func checkMilestone(like: Int, dislike: Int) {
        if (like % 10 == 0 && like > 0) || (dislike % 10 == 0 && dislike > 0) {
//          if dislike % 10 == 0 && dislike > 0 {
              notificationViewModel.milestoneNotification(like: like, dislike: dislike)
//          }
        }
    }
}
