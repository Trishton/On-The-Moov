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
import FirebaseMessaging


class EditProfileHelperViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var bioField: UITextField!
    @IBOutlet weak var orgField: UITextField!
    @IBOutlet weak var yearField: UITextField!
    @IBOutlet weak var pronounsField: UITextField!
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var profilePic: UIImageView!
    
    // firebase database
    let database = Firestore.firestore()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let userDefaults = UserDefaults.standard
                if userDefaults.string(forKey: COLOR_BLIND) == ON {
                    overrideUserInterfaceStyle = .dark
                    self.view.backgroundColor = .darkGray
                } else {
                    overrideUserInterfaceStyle = .light
                    self.view.backgroundColor = UIColor(red: CGFloat(255.0/255.0), green: CGFloat(243.0/255.0), blue: CGFloat(226.0/255.0), alpha: 1)
                }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        bioField.delegate = self
        orgField.delegate = self
        yearField.delegate = self
        pronounsField.delegate = self
        nameField.delegate = self
        
        // make profile pics circular
        profilePic.layer.masksToBounds = true
        profilePic.layer.borderWidth = 2
        profilePic.layer.borderColor = UIColor.lightGray.cgColor
        profilePic.layer.cornerRadius = (profilePic.image?.size.width)! / 2.0
        
        let uid:String = getCurrentUserUID()
        updateProfilePhoto(uid: uid)
        updateName()
        updatePronouns()
        updateYear()
        updateBio()
        updateOrg()
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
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
    
    func updateName() {
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "name"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let property = document.get(field) as! String
                
                DispatchQueue.main.async {
                    self.nameField.text = property
                }
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    func updatePronouns() {
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "pronouns"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let property = document.get(field) as! String
                
                DispatchQueue.main.async {
                    self.pronounsField.text = property
                }
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    func updateYear() {
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "year"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let property = document.get(field) as! String
                
                DispatchQueue.main.async {
                    self.yearField.text = property
                }
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    func updateBio() {
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "bio"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let property = document.get(field) as! String
                
                DispatchQueue.main.async {
                    self.bioField.text = property
                }
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    func updateOrg() {
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "organization"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let property = document.get(field) as! String
                
                DispatchQueue.main.async {
                    self.orgField.text = property
                }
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
    
    // change users profile photo (camera and gallery)
    @IBAction func changePhoto(_ sender: Any) {
        presentPhotoActionSheet()
    }
    
    @IBAction func saveButtonPressed(_ sender: Any) {
        // write changes to firebase storage
        persistImageToStorage()
        let controller = UIAlertController(
            title: "Changes saved!",
            message: "Updated profile settings",
            preferredStyle: .alert)
        
        controller.addAction(UIAlertAction(title: "OK",
                                           style: .default))
        present(controller, animated: true)
    }
    
    func storeUserInformation(profilePhotoURL:String){
        let uid = getCurrentUserUID()
        let fcmtoken = Messaging.messaging().fcmToken
        let docRef = database.collection("helper").document(getCurrentUserUID())
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                let email = document.get("email") as! String
                
                let userData = HelperStudent(name: self.nameField.text!, org: self.orgField.text!, pronouns: self.pronounsField.text!, year: self.yearField.text!, bio: self.bioField.text!, email: email, uid: uid, fcmToken: fcmtoken!, profilePhotoURL: profilePhotoURL)
                
                do {
                    try self.database.collection("helper").document(uid).setData(from:userData)
                } catch let error {
                    print("\n\n\nError writing user data to Firestore: \(error)\n\n\n\n")
                }
            } else {
                print("Document does not exist in cache")
            }
        }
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
                
                // now store to firestore userdata
                let profilePhotoURL:String = url?.absoluteString ?? ""
                self.storeUserInformation(profilePhotoURL: profilePhotoURL)
            }
        }
    }
}
