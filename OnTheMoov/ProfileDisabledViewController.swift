//
//  ProfileDisabledViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

class ProfileDisabledViewController: UIViewController {

    
    @IBOutlet weak var profilePic: UIImageView!
    @IBOutlet weak var bioLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var pronounsLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    
    var teamUID:String = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserInfo()
        // Do any additional setup after loading the view.
    }
    

    func getUserInfo(){
        let firestore = Firestore.firestore()
        let teamRef = firestore.collection("disabled").document(teamUID)
        teamRef.getDocument(as: Team.self) { result in
            switch result {
            case .success(let user):
                self.nameLabel.text = user.name
                self.pronounsLabel.text = user.pronouns
                self.yearLabel.text = user.year
                self.bioLabel.text = user.bio
            case .failure(let error):
                print("Error decoding user: \(error)")
            }
        }
    }

}
