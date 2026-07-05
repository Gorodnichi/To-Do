
import UIKit

final class TaskCell: UITableViewCell {
    
    static let identifier = "TaskCell"
    
    private let checkMark: UIImageView = {
        let cm = UIImageView()
        cm.contentMode = .scaleAspectFit
        cm.translatesAutoresizingMaskIntoConstraints = false
        
        return cm
    }()
    
    private let titleLabel: UILabel = {
        let tv = UILabel()
        tv.numberOfLines = 2
        tv.font = .boldSystemFont(ofSize: 18)
        tv.textColor = .green
        tv.translatesAutoresizingMaskIntoConstraints = false
        
        return tv
    }()
    
    private let dateLabel: UILabel = {
        let dv = UILabel()
        dv.numberOfLines = 2
        dv.font = .boldSystemFont(ofSize: 18)
        dv.textColor = .green
        dv.translatesAutoresizingMaskIntoConstraints = false
        
        return dv
    }()
    
    private let horizontalStack: UIStackView = {
        let hs = UIStackView()
        hs.axis = .horizontal
        hs.spacing = 8
        hs.translatesAutoresizingMaskIntoConstraints = false
        
        return hs
    }()
    
    private let verticalStack: UIStackView = {
        let vs = UIStackView()
        vs.axis = .vertical
        vs.spacing = 4
        vs.alignment = .leading
        vs.translatesAutoresizingMaskIntoConstraints = false
        
        return vs
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        
        return formatter
    }()
    
     func configure(with task: Task) {
         titleLabel.text = task.title
         dateLabel.text = dateFormatter.string(from: task.createdAt)
         if task.isDone == true {
             checkMark.image = UIImage(systemName: "checkmark.circle.fill")
         } else {
             checkMark.image = UIImage(systemName: "circle" )
         }
        
     }
    
    private func setupUI() {
        contentView.addSubview(horizontalStack)
        horizontalStack.addArrangedSubview(checkMark)
        horizontalStack.addArrangedSubview(verticalStack)
        verticalStack.addArrangedSubview(titleLabel)
        verticalStack.addArrangedSubview(dateLabel)
     
        
        
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            horizontalStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            horizontalStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            horizontalStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            horizontalStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            checkMark.widthAnchor.constraint(equalToConstant: 20),
            checkMark.heightAnchor.constraint(equalToConstant: 20),
        ])
    }
}
