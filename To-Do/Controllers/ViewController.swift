

import UIKit

class ViewController: UIViewController {
    
    var manager = Manager()
    
    private let tableView: UITableView = {
        let tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(didTapAdd)
        )
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        tableView.register(TaskCell.self, forCellReuseIdentifier: TaskCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 80
    }
    
    private func  setupConstraints() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
    
    @objc private func didTapAdd() {
        let vc = AddTaskViewController()
        
        vc.onSave = { [weak self] task in
            guard let self else { return }
            
            self.manager.add(task)
            self.tableView.reloadData()
        }
        
        present(vc, animated: true)
    }
}

    extension ViewController: UITableViewDelegate {
        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

                let task = manager.tasks[indexPath.row]

                manager.toggle(task)

                tableView.reloadRows(at: [indexPath], with: .automatic)
            }
        
        func tableView(_ tableView: UITableView,trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {

            let delete = UIContextualAction(style: .destructive, title: "Удалить") { [weak self] _, _, completion in

                guard let self else {
                    completion(false)
                    return
                }

                let task = manager.tasks[indexPath.row]

                manager.remove(task)

                tableView.reloadData()
                
                completion(true)
            }

            return UISwipeActionsConfiguration(actions: [delete])
        }
    }

    extension ViewController: UITableViewDataSource {
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return manager.tasks.count
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: TaskCell.identifier, for: indexPath) as? TaskCell else {
                return UITableViewCell()
            }
            
            let task = manager.tasks[indexPath.row]
            
            cell.configure(with: task)
            return cell
        }
        
        
    }

