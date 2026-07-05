
import UIKit

final class AddTaskViewController: UIViewController {
    
    var onSave: ((Task) -> Void)?

    private let titleTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите задачу"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Сохранить", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        setupUI()
        setupConstraints()
        
        saveButton.addTarget(self, action: #selector(didTapSave), for: .touchUpInside)
    }

    private func setupUI() {
        view.addSubview(titleTextField)
        view.addSubview(saveButton)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([

            titleTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            saveButton.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 20),
            saveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)

        ])
    }
    
    @objc private func didTapSave() {

        guard let text = titleTextField.text,
              !text.isEmpty else {
            return
        }

        let task = Task(
            id: UUID(),
            title: text,
            isDone: false,
            createdAt: Date()
        )

        onSave?(task)

        dismiss(animated: true)
    }
}
