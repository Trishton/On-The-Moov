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
    
    override func viewWillAppear(_ animated: Bool) {
        let userDefaults = UserDefaults.standard
                if userDefaults.string(forKey: COLOR_BLIND) == ON {
                    overrideUserInterfaceStyle = .dark
                    self.view.backgroundColor = .darkGray
                } else {
                    overrideUserInterfaceStyle = .light
                    self.view.backgroundColor = UIColor(red: CGFloat(255.0/255.0), green: CGFloat(243.0/255.0), blue: CGFloat(226.0/255.0), alpha: 1)
                }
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
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        teamMembers.delegate = self
        teamMembers.dataSource = self
        // Do any additional setup after loading the view.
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
