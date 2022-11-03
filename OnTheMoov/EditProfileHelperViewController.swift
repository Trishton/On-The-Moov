//
//  EditProfileHelperViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseFirestore

class EditProfileHelperViewController: UIViewController {

    @IBOutlet weak var bioField: UITextField!
    @IBOutlet weak var orgField: UITextField!
    @IBOutlet weak var yearField: UITextField!
    @IBOutlet weak var pronounsField: UITextField!
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var profilePic: UIImageView!
    
    // firebase database
    let database = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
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
    
    @IBAction func changePhoto(_ sender: Any) {
    }
    
    @IBAction func saveButtonPressed(_ sender: Any) {
        // write changes to firebase storage
    }
}
