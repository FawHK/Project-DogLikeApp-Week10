import SwiftUI

struct ContentView: View {
    
    // MARK: - Properties
    
    @StateObject private var viewModel = DogViewModel()
    //    @StateObject private var notificationViewModel = NotificationViewModel()
    @State private var isLiked = false
    @State private var isDisliked = false
    @State private var scaleText = false
    
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            VStack {
                
                Spacer()
                
                Text(viewModel.breedName)
                    .font(.system(size: scaleText ? 50 : 30))
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.blue.opacity(0.3))
                    .cornerRadius(10)
                    .onTapGesture {
                        withAnimation(.easeInOut) {
                            scaleText.toggle()
                        }
                    }
                    .padding(.horizontal)
                
                
                Spacer()
                
                if let dogImageURL = viewModel.dogImageURL {
                    AsyncImage(url: dogImageURL) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity, maxHeight: 400)
                            .cornerRadius(20)
                            .shadow(radius: 10)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 300, height: 400)
                } else {
                    ProgressView()
                }
                
                Spacer()
                
                HStack {
                    Button(action: dislikeAction) {
                        Image(systemName: isDisliked ? "hand.thumbsdown.fill" : "hand.thumbsdown")
                            .font(.system(size: isDisliked ? 40 : 50))
                            .foregroundStyle(isDisliked ? .red : .blue)
                            .symbolEffect(.pulse, value: isDisliked)
                        
                        
                    }
                    .padding()
                    
                    Button(action: likeAction) {
                        Image(systemName: isLiked ? "hand.thumbsup.fill" : "hand.thumbsup")
                            .font(.system(size: isLiked ? 70 : 50))
                            .foregroundStyle(isLiked ? .green : .blue)
                            .symbolEffect(.pulse, value: isLiked)
                    }
                    .padding()
                }
            }
            //            .onAppear {
            //                notificationViewModel.requestAuthorization()
            //            }
        }
    }
    
    // MARK: - Functions
    
    private func likeAction() {
        withAnimation(.bouncy(duration: 0.9, extraBounce: 0.6)) {
            viewModel.likeAction()
            isLiked = true
        } completion: {
            isLiked = false
        }
    }
    
    private func dislikeAction() {
        withAnimation(.bouncy(duration: 0.9, extraBounce: 0.6)) {
            viewModel.dislikeAction()
            isDisliked = true
        } completion: {
            isDisliked = false
        }
    }
}

#Preview {
    ContentView()
}
