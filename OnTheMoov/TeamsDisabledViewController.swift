//
//  SelectedTeamDetailViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

class TeamsDisabledViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var teamLabel: UILabel!
    @IBOutlet weak var teamMembers: UITableView!
    @IBOutlet weak var profilePic: UIImageView!
    
    var memberList: [HelperStudent] = []
    // firebase database
    let database = Firestore.firestore()
    
    override func viewWillAppear(_ animated: Bool) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(uid)
        userRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             self.teamLabel.text = team.team_name
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
        memberList = []
        getMembers()
        propogateProfilePhoto(userUID: uid)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        teamMembers.delegate = self
        teamMembers.dataSource = self
        // Do any additional setup after loading the view.
        
        // make profile pics circular
        profilePic.layer.masksToBounds = true
        profilePic.layer.borderWidth = 2
        profilePic.layer.borderColor = UIColor.lightGray.cgColor
        profilePic.layer.cornerRadius = (profilePic.image?.size.width)! / 2.0
    }
    
    // add profile photo for display
    func propogateProfilePhoto(userUID: String) {
        // get the photo url of this user
        let docRef = database.collection("disabled").document(userUID)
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
    
    func getMembers(){
        let firestore = Firestore.firestore()
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let teamRef = firestore.collection("disabled").document(uid)

        teamRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             print("Team: \(team)")
             if(!team.team.isEmpty) {
                 let teamQuery = firestore.collection("helper").whereField("uid", in: team.team)
                 teamQuery.getDocuments() { (querySnapshot, err) in
                     if let err = err {
                         print("Error getting documents: \(err)")
                     } else {
                         for document in querySnapshot!.documents {
                             let member = HelperStudent(snapshot: document)
                             self.memberList.append(member)
                             self.teamMembers.reloadData()
                         }
                     }
                 }
             }
             
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
    }
    
    
    // Count
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return memberList.count
    }
    
    // Cell selection
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = teamMembers.dequeueReusableCell(withIdentifier: "MemberCell", for: indexPath as IndexPath)
        let row = indexPath.row
        let name = memberList[row].name
        cell.textLabel?.text = name
        return cell
    }
    
    // Post selection animation
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        teamMembers.deselectRow(at: indexPath, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "MemberProfileSegue",
           let nextVC = segue.destination as? ProfileHelperViewController,
           let idx = teamMembers.indexPathForSelectedRow?.row {
            nextVC.userUID = memberList[idx].uid
        }
    }
    
}
