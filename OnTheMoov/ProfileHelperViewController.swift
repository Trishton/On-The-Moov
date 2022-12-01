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
