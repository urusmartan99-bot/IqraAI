import Foundation
import Combine

final class LearningProgress: ObservableObject {
    @Published private(set) var completed: Set<Int> = [] { didSet { save() } }
    @Published private(set) var remembered: Set<Int> = [] { didSet { save() } }
    init() {
        completed = Set(UserDefaults.standard.array(forKey:"iqra.completed") as? [Int] ?? [])
        remembered = Set(UserDefaults.standard.array(forKey:"iqra.remembered") as? [Int] ?? [])
    }
    func finish(_ id:Int) { completed.insert(id) }
    func remember(_ id:Int) { remembered.insert(id) }
    func unlocked(_ id:Int) -> Bool { id == 1 || completed.contains(id-1) }
    var percent:Int { Int(Double(completed.count)/Double(CourseData.lessons.count)*100) }
    private func save() {
        UserDefaults.standard.set(Array(completed),forKey:"iqra.completed")
        UserDefaults.standard.set(Array(remembered),forKey:"iqra.remembered")
    }
}
