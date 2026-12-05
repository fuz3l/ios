
import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var passwordtxt: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func login(_ sender: Any) {
//
//        let email = UserDefaults.standard.string(forKey: "email")
//        let password = UserDefaults.standard.string(forKey: "password")
//
//        if emailtxt.text == email && passwordtxt.text == password {
//
//            performSegue(withIdentifier: "homeSegue", sender: self)
//
//        } else {
//
//            let alert = UIAlertController(
//                title: "Error",
//                message: "Invalid email or password",
//                preferredStyle: .alert
//            )
//
//            alert.addAction(UIAlertAction(
//                title: "OK",
//                style: .default,
//                handler: nil
//            ))
//
//            present(alert, animated: true, completion: nil)
        
        let email = UserDefaults.standard.string(forKey: "email")
        let password = UserDefaults.standard.string(forKey: "password")
        
        if emailtxt.text == email && passwordtxt.text == password{
            performSegue(withIdentifier: "homeSegue", sender: self)
        } else {
            let alert = UIAlertController(
                title: "Error",
                message: "Invalid email or password",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(
                title: "OK",
                style: .default,
                handler: nil
            ))
            present(alert, animated: true, completion: nil)
        }
    }
}

