
import UIKit

class SignupViewController: UIViewController {

    @IBOutlet weak var cnfmpasstxt: UITextField!
    @IBOutlet weak var passtxt: UITextField!
    @IBOutlet weak var nametxt: UITextField!
    @IBOutlet weak var emailtxt: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func signup(_ sender: Any) {
        
   
//        if nametxt.text == "" ||
//            emailtxt.text == "" ||
//            passtxt.text == "" ||
//            cnfmpasstxt.text == "" {
//
//            showAlert(message: "Please fill all fields")
//            return
//        }
//
//        if passtxt.text != cnfmpasstxt.text {
//            showAlert(message: "Password does not match")
//            return
//        }
//
        
        }
        UserDefaults.standard.set(nametxt.text, forKey: "name")
        UserDefaults.standard.set(emailtxt.text, forKey: "email")
        UserDefaults.standard.set(passtxt.text, forKey: "password")
    showAlert(message: "sign up successful")
    func showAlert(message: String){
        let alert = UIAlertController(
            title: "Student manangemt",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(
            UIAlertAction(
                title: "OK",
                style: .default
                handler: {
                    action in if message == "sign up successful"{
                        self.performSegue(withIdentifier: "performSegue", sender: self)
                    }
                }
            )
        )
    }
//        UserDefaults.standard.set(nametxt.text, forKey: "name")
//
//        UserDefaults.standard.set(
//            emailtxt.text,
//            forKey: "email"
//        )
//
//        UserDefaults.standard.set(
//            passtxt.text,
//            forKey: "password"
//        )
//
//        showAlert(message: "Signup Successful")
//    }
//
//    func showAlert(message: String) {
//
//        let alert = UIAlertController(
//            title: "Student Management",
//            message: message,
//            preferredStyle: .alert
//        )
//
//        alert.addAction(
//            UIAlertAction(
//                title: "OK",
//                style: .default,
//                handler: { action in
//                    if message == "Signup Successful" {
//                        self.performSegue(withIdentifier: "homeSegue", sender: self)
//                    }}
//            )
//        )
//
//        present(alert, animated: true, completion: nil)
        
        
        
        
    }
}
