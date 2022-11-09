//
//  EditProfileHelperViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import Foundation
import FirebaseFirestore
import FirebaseStorage
import FirebaseAuth

class EditProfileHelperViewController: UIViewController {

    @IBOutlet weak var bioField: UITextField!
    @IBOutlet weak var orgField: UITextField!
    @IBOutlet weak var yearField: UITextField!
    @IBOutlet weak var pronounsField: UITextField!
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var profilePic: UIImageView!
    
    // firebase database
    let database = Firestore.firestore()
    
    // stores the URL of the uploaded firebase storage profile photo
    var profilePhotoURL:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        // make profile pics circular
        profilePic.layer.masksToBounds = true
        profilePic.layer.borderWidth = 2
        profilePic.layer.borderColor = UIColor.lightGray.cgColor
        profilePic.layer.cornerRadius = (profilePic.image?.size.width)! / 2.0
        
        let uid:String = getCurrentUserUID()
        updateProfilePhoto(uid: uid)

    }
    
    private func getCurrentUserUID() -> String {
        guard let uid = Auth.auth().currentUser?.uid else {
            print("\n\n\nCOULD NOT RETREIVE USER ID\n\n")
            return "NO_USER_ID"
        }
        return uid
    }
    
    // update the profile photo with user photo in cloud storage (or keep default)
    private func updateProfilePhoto(uid:String) {
        // get the photo url of this user
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "profilePhotoURL"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                // get the photo url from firestore
                let profilePhotoURL = document.get(field) as! String
                print("\n\n\n\nFetched profile photo url for this user: \(profilePhotoURL)\n\n\n\n")
                guard let url = URL(string: profilePhotoURL) else { return }
                
                // download profile photo from firestorage and display to image view
                let task = URLSession.shared.dataTask(with: url) {
                    data, _, err in
                    guard let data = data, err == nil else { return }
                    
                    DispatchQueue.main.async {
                        let image = UIImage(data: data)
                        self.profilePic.image = image
                    }
                }
                task.resume()
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    
    // write any changes in datafields to be entered into firestore
    func writeToFirestore(text: String) {
        let docRef = database.document("userprofile/example")
        docRef.setData(["text": text])
    }
    
    // read from firestore to populate each of the data fields
    func readFromFirestore() {
        let docRef = database.document("userprofile/example")
        docRef.getDocument {
            snapshot, error in
            guard let data = snapshot?.data(), error == nil else {
                return
            }
            
            print(data)
        }
    }
    
    private func getProfilePhotoURL() -> String {
        // get the associated user profile photo url from firestore
        return ""
    }
    
    
    // change users profile photo (camera and gallery)
    @IBAction func changePhoto(_ sender: Any) {
        presentPhotoActionSheet()
    }
    
    @IBAction func saveButtonPressed(_ sender: Any) {
        // write changes to firebase storage
        // TODO: add all fields data into firestore update
        
        // save profile photo
        print("SAVE BUTTON PRESSED\n\n\n\n\n\n\n\n\n")
        persistImageToStorage()
    }
}

// extension for profile photo capability
extension EditProfileHelperViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func presentPhotoActionSheet() {
        let actionSheet = UIAlertController(title: "Profile Picture",
                                            message: "How would you like to select a picture?",
                                            preferredStyle: .actionSheet)
        actionSheet.addAction(UIAlertAction(title: "Cancel",
                                            style: .cancel))
        actionSheet.addAction(UIAlertAction(title: "Take Photo",
                                            style: .default) {
            [weak self] _ in
            self?.presentCamera()
        })
        actionSheet.addAction(UIAlertAction(title: "Choose From Gallery",
                                            style: .default) {
            [weak self] _ in
            self?.presentPhotoPicker()
        })
        
        // show to user now
        present(actionSheet, animated: true)
    }
    
    // let user take camera photo for profile
    func presentCamera() {
        let vc = UIImagePickerController()
        vc.sourceType = .camera
        vc.delegate = self
        vc.allowsEditing = true  // let user crop the photo
        present(vc, animated: true)
    }
    
    // let user choose photo for profile
    func presentPhotoPicker() {
        let vc = UIImagePickerController()
        vc.sourceType = .photoLibrary
        vc.delegate = self
        vc.allowsEditing = true  // let user crop the photo
        present(vc, animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true)
        guard let selectedImage = info[UIImagePickerController.InfoKey.editedImage] as? UIImage else {
            return
        }
        self.profilePic.image = selectedImage
    }
    
    // store image into firebase storage
    func persistImageToStorage() {
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        let ref = Storage.storage().reference(withPath: uid)
        
        // make the profile photo into a jpeg
        guard let imageData = self.profilePic.image?.jpegData(compressionQuality: 0.5) else {
            return
        }
        
        // put into storage
        ref.putData(imageData) {
            metadata, err in
            if let err = err {
                print("Error in putting profile photo into firebase storage, \(err)")
                return
            }
            ref.downloadURL {
                url, err in
                if let err = err {
                    print("Error in retrieving download URL, \(err)")
                    return
                }
                print("Succesfully stored photo into firebase storage with url: \(url?.absoluteString ?? "")")
            }
        }
    }
}
