import SwiftUI
import Flutter

struct ProfileView: View {
    @State private var name: String = "Ahmed Abogameel"
    @State private var email: String = "ahmedabogameel@gmail.com"
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var alertTitle = ""
    
    let profileImageUrl = URL(string: "https://images.ctfassets.net/hrltx12pl8hq/28ECAQiPJZ78hxatLTa7Ts/2f695d869736ae3b0de3e56ceaca3958/free-nature-images.jpg?fit=fill&w=1200&h=630")!

    var methodChannel: FlutterMethodChannel?

    init(methodChannel: FlutterMethodChannel?) {
        self.methodChannel = methodChannel
    }
    
    private func setupMethodChannel() {
        methodChannel?.setMethodCallHandler { call, result in
            switch call.method {
            case "feedback":
                if let args = call.arguments as? [String: Any],
                   let title = args["title"] as? String,
                   let message = args["message"] as? String {
                    DispatchQueue.main.async {
                        self.showFeedbackAlert(title: title, message: message)
                    }
                }
                result(nil)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }
    
    private func showFeedbackAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }
    
    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: profileImageUrl) { phase in
                switch phase {
                case .empty:
                    ProgressView().frame(width: 120, height: 120)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                case .failure:
                    Image(systemName: "person.crop.circle.fill.badge.exclamationmark")
                        .resizable()
                        .frame(width: 120, height: 120)
                        .foregroundColor(.gray)
                @unknown default:
                    EmptyView()
                }
            }

            TextField("Name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            Button("Submit") {
                validateAndSend()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }.onAppear {
            setupMethodChannel()
            methodChannel?.invokeMethod("profileViewAppeared", arguments: nil)
        }.onDisappear {
            methodChannel?.invokeMethod("profileViewDisappeared", arguments: nil)
        }
    }

    func validateAndSend() {
        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            alertTitle = "Validation Error"
            alertMessage = "Name cannot be empty."
            showAlert = true
            return
        }

        if email.trimmingCharacters(in: .whitespaces).isEmpty {
            alertTitle = "Validation Error"
            alertMessage = "Email cannot be empty."
            showAlert = true
            return
        }

        sendProfileToFlutter()
        alertTitle = "Success"
        alertMessage = "Profile data sent successfully!"
        showAlert = true
    }

    func sendProfileToFlutter() {
        let data: [String: Any] = [
            "name": name,
            "email": email,
            "imageUrl": profileImageUrl.absoluteString
        ]
        methodChannel?.invokeMethod("onSubmit", arguments: data)
    }
}
