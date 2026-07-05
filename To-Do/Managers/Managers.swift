
import Foundation

final class Manager: ManagersProtocol {

    var tasks: [Task] = []

    func add(_ task: Task) {
        tasks.append(task)
    }

    func remove(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
    }
    
    func toggle(_ task: Task) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else {
            return
        }

        tasks[index].isDone.toggle()
    }
}
