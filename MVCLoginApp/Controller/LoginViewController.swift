import UIKit

class LoginViewController: UIViewController {
    

    @IBOutlet weak var usernameTextField1: UITextField!
    @IBOutlet weak var passwordTextField1: UITextField!
    @IBOutlet weak var loginButton1: UIButton!
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        usernameTextField1.text = ""
        usernameTextField1.placeholder = "Username"

        passwordTextField1.text = ""
        passwordTextField1.placeholder = "Password"
        passwordTextField1.isSecureTextEntry = true

        loginButton1.isEnabled = false

        usernameTextField1.addTarget(self,
            action: #selector(validateFields),
            for: .editingChanged)

        passwordTextField1.addTarget(self,
            action: #selector(validateFields),
            for: .editingChanged)
    }
    
    @objc func validateFields() {
        loginButton1.isEnabled =
            !(usernameTextField1.text ?? "").isEmpty &&
            !(passwordTextField1.text ?? "").isEmpty
    }
    
    override func touchesBegan(_ touches: Set<UITouch>,
                               with event: UIEvent?) {
        view.endEditing(true)
    }

    @IBAction func loginTapped(_ sender: Any) {
        view.endEditing(true)

            let user = User(
                username: usernameTextField1.text ?? "",
                password: passwordTextField1.text ?? ""
            )

            if NetworkServices.shared.login(user: user) {

                let homeVC = storyboard?.instantiateViewController(
                    withIdentifier: "HomeViewController"
                ) as! HomeViewController

                homeVC.modalPresentationStyle = .fullScreen
                present(homeVC, animated: true)

            } else {

                let alert = UIAlertController(
                    title: "Login Failed",
                    message: "Incorrect username or password.",
                    preferredStyle: .alert
                )

                alert.addAction(UIAlertAction(
                    title: "OK",
                    style: .default
                ))

                present(alert, animated: true)
            }
        }
    }
