import UIKit

class KeyboardViewController: UIInputViewController {

    var isAutoMode = false
    private let topBarView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Top Bar Setup
        topBarView.backgroundColor = .systemGray6
        topBarView.frame = CGRect(x: 0, y: 0, width: view.bounds.width, height: 44)
        self.view.addSubview(topBarView)
        
        let menuButton = UIButton(type: .system)
        menuButton.setTitle("⋮", for: .normal)
        menuButton.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        menuButton.frame = CGRect(x: view.bounds.width - 50, y: 10, width: 40, height: 30)
        menuButton.addTarget(self, action: #selector(toggleMode), for: .touchUpInside)
        topBarView.addSubview(menuButton)
        
        let statusLabel = UILabel()
        statusLabel.text = "Auto: OFF"
        statusLabel.frame = CGRect(x: 10, y: 15, width: 100, height: 20)
        statusLabel.tag = 100
        topBarView.addSubview(statusLabel)
        
        // Custom Keyboard Grid
        let inputView = UIView()
        inputView.backgroundColor = .white
        self.inputView = inputView
        
        createKeyGrid(in: inputView)
    }
    
    @objc private func toggleMode() {
        isAutoMode.toggle()
        if let label = topBarView.viewWithTag(100) as? UILabel {
            label.text = isAutoMode ? "Auto: ON" : "Auto: OFF"
            label.textColor = isAutoMode ? .blue : .black
        }
    }
    
    private func createKeyGrid(in view: UIView) {
        let keys = ["q","w","e","r","t","y","u","i","o","p","a","s","d","f","g","h","j","k","l","z","x","c","v","b","n","m"]
        let keyWidth = view.bounds.width / 4.0
        let keyHeight = view.bounds.height / 5.0
        
        for (index, char) in keys.enumerated() {
            let row = index / 4
            let col = index % 4
            
            let button = UIButton(type: .system)
            button.setTitle(char.uppercased(), for: .normal)
            button.frame = CGRect(x: CGFloat(col) * keyWidth, y: CGFloat(row) * keyHeight, width: keyWidth, height: keyHeight)
            button.backgroundColor = .white
            button.layer.borderColor = UIColor.lightGray.cgColor
            button.layer.borderWidth = 0.5
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(keyTapped(_:)))
            button.addGestureRecognizer(tapGesture)
            
            view.addSubview(button)
        }
    }
    
    @objc private func keyTapped(_ sender: UITapGestureRecognizer) {
        guard let button = sender.view as? UIButton else { return }
        if let char = button.currentTitle {
            self.textDocumentProxy.insertText(char)
        }
    }
}
