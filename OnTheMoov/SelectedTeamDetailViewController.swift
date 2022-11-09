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

class SelectedTeamDetailViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var teamMembers: UITableView!
    @IBOutlet weak var teamImage: UIImageView!
    @IBOutlet weak var teamLabel: UILabel!
    let textCellIdentifier = "TextCell"
    
    var teamUID:String = ""
    var memberList: [HelperStudent] = []
    
    override func viewWillAppear(_ animated: Bool) {
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(teamUID)
        userRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             self.teamLabel.text = team.team_name
//             teamImage.setImage(team.)
             
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
        memberList = []
        if memberList.isEmpty{
            getMembers()
        }
        self.teamMembers.reloadData()
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        var memberList: [HelperStudent] = []
        teamMembers.delegate = self
        teamMembers.dataSource = self
        // Do any additional setup after loading the view.
    }
    
    func getMembers(){
        let firestore = Firestore.firestore()
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let userRef = firestore.collection("helper").document(uid)
        let teamRef = firestore.collection("disabled").document(teamUID)

        teamRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             print("Team: \(team)")
             userRef.getDocument(as: HelperStudent.self) { result in
                 switch result {
                     case .success(let user):
                         for member in team.team {
                             self.memberList.append(member)
                             self.teamMembers.reloadData()
                         }
                     case .failure(let error):
                         print("Error decoding user: \(error)")
                 }
             }

             
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
    }
    
    @IBAction func joinTeam(_ sender: Any) {
        let firestore = Firestore.firestore()
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let userRef = firestore.collection("helper").document(uid)
        let teamRef = firestore.collection("disabled").document(teamUID)

        teamRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             print("Team: \(team)")
             userRef.getDocument(as: HelperStudent.self) { result in
                 switch result {
                     case .success(let user):
                     var new_team_list:[HelperStudent] = []
                         for member in team.team {
                             new_team_list.append(member)
                         }
                         new_team_list.append(user)
                         do {
                             let teamData = Team(teamName: team.team_name, name: team.name, pronouns: team.pronouns, year: team.year, bio: team.bio, email: team.email, uid: team.uid, fcmToken: team.fcm_token, teamMemberList: new_team_list, profilePhotoURL: team.profilePhotoURL)
                             try firestore.collection("disabled").document(self.teamUID).setData(from:teamData)
                         } catch let error {
                             print("Error writing user data to Firestore: \(error)")
                         }
                     firestore.collection("helper").document(uid).updateData(["myTeam": self.teamUID])
                     case .failure(let error):
                         print("Error decoding user: \(error)")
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
        let cell = teamMembers.dequeueReusableCell(withIdentifier: textCellIdentifier, for: indexPath as IndexPath)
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
        if segue.identifier == "HelperProfileSegue",
            let nextVC = segue.destination as? ProfileHelperViewController,
           let idx = teamMembers.indexPathForSelectedRow?.row {
            nextVC.userUID = memberList[idx].uid
        } else if segue.identifier == "DisabledProfileSegue",
                  let nextVC = segue.destination as? ProfileDisabledViewController{
                  nextVC.teamUID = teamUID
        }
    }
    
}
