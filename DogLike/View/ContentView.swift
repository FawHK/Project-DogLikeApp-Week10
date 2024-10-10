import SwiftUI


struct ContentView: View {
    
    // MARK: - Properties
    
    @StateObject private var viewModel = DogViewModel()
    //    @StateObject private var notificationViewModel = NotificationViewModel()
    @State private var isLiked = false
    @State private var isDisliked = false
    @State private var scaleText = false
    @State private var offset = CGSize.zero
    
    @GestureState private var scale = 1.0
    
    
    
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
                            .scaleEffect(scale)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 300, height: 400)
                    .onTapGesture {
                        print(dogImageURL)
                    }
                    .onLongPressGesture(minimumDuration: 1.5) {
                        likeAction()
                    }
                    .offset(offset)
                    .gesture(
                        SimultaneousGesture(
                            MagnifyGesture()
                                .updating($scale) { value, gesture, transaction in
                                    gesture = value.magnification
                                },
                            DragGesture(minimumDistance: 20)
                                .onChanged { value in
                                    offset = value.translation
                                }
                                .onEnded { value in
                                    let direction = self.detectDirection(value: value)
                                    if direction == .left {
                                        withAnimation(.spring()) {
                                            likeAction()
                                            offset = .zero
                                        }
                                    } else if direction == .right {
                                        withAnimation(.spring()) {
                                            dislikeAction()
                                            offset = .zero
                                        }
                                    } else if direction == .up {
                                        offset = .zero
                                    } else if direction == .down {
                                        offset = .zero
                                    }
                                }
                        )
                    )
                    
                } else {
                    ProgressView()
                }
                
                Spacer()
                
                HStack {
                    Button(action: dislikeAction) {
                        Image(systemName: isDisliked ? "hand.thumbsdown.fill" : "hand.thumbsdown")
                            .font(.system(size: 50))
                            .foregroundStyle(isDisliked ? .red : .blue)
                            .symbolEffect(.pulse, value: isDisliked)
                        
                        
                    }
                    .padding()
                    
                    Button(action: likeAction) {
                        Image(systemName: isLiked ? "hand.thumbsup.fill" : "hand.thumbsup")
                            .font(.system(size: 50))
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
        withAnimation(.bouncy(duration: 0.2, extraBounce: 0.2)) {
            viewModel.likeAction()
            isLiked = true
        } completion: {
            isLiked = false
        }
    }
    
    private func dislikeAction() {
        withAnimation(.bouncy(duration: 0.2, extraBounce: 0.2)) {
            viewModel.dislikeAction()
            isDisliked = true
        } completion: {
            isDisliked = false
        }
    }
    
    private func detectDirection(value: DragGesture.Value) -> SwipeDirection {
        if value.startLocation.x < value.location.x - 24 {
            return .left
        }
        if value.startLocation.x > value.location.x + 24 {
            return .right
        }
        if value.startLocation.y < value.location.y - 0 {
            return .down
        }
        if value.startLocation.y > value.location.y + 0 {
            return .up
        }
        return .none
    }
}

#Preview {
    ContentView()
}
