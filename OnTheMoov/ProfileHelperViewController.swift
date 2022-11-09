//
//  ProfileHelperViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

class ProfileHelperViewController: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var pronounsLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var orgLabel: UILabel!
    @IBOutlet weak var bioLabel: UILabel!
    var userUID:String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserInfo()
        // Do any additional setup after loading the view.
    }
    

    func getUserInfo(){
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("helper").document(userUID)
        userRef.getDocument(as: HelperStudent.self) { result in
         switch result {
            case .success(let user):
                self.nameLabel.text = user.name
                self.pronounsLabel.text = user.pronouns
                self.yearLabel.text = user.year
                self.orgLabel.text = user.organization
                self.bioLabel.text = user.bio
            case .failure(let error):
                print("Error decoding user: \(error)")
            }
        }
    }

}
