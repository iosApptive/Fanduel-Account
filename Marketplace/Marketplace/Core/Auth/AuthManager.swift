//
//  AuthManager.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/21/26.
//

import Foundation
import FirebaseAuth
import FirebaseStorage

class AuthManager {

    private let authRef = Auth.auth()
    private let imageUploadManager = ImageUploadManager()

    func create(user:User,email: String, password: String) async throws {
        do {
            try await authRef.createUser(withEmail: email, password: password)
            imageUploadManager.upload(image: user.photo) { imageString in

            }
        } catch {
            print("DEBUG: Error creating user: \(error.localizedDescription)")
        }

    }

    func login(email: String, password: String) async throws {
        do {
            try await authRef.signIn(withEmail: email, password: password)
        } catch {
            print("DEBUG: Error signing in: \(error.localizedDescription)")
        }
    }

    func signOut() throws {
        try authRef.signOut()
    }


}

class ImageUploadManager {

    private let storageRef = Storage.storage().reference()

    func upload(image: String,completion: @escaping (String) -> ())  {
        let data = Data()

        // Create a reference to the file you want to upload
        let riversRef = storageRef.child("image")

        // Upload the file to the path "images/rivers.jpg"
        let uploadTask = riversRef.putData(data, metadata: nil) { (metadata, error) in
          guard let metadata = metadata else {
            // Uh-oh, an error occurred!
            return
          }
          // Metadata contains file metadata such as size, content-type.
          let size = metadata.size
          // You can also access to download URL after upload.
          riversRef.downloadURL { (url, error) in
            guard let downloadURL = url else {
              // Uh-oh, an error occurred!
              return
            }

              completion(downloadURL.absoluteString)
          }
        }


    }

}
