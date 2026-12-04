import Foundation
import Combine

final class ProgressStore: ObservableObject {
    @Published private(set) var completedLessonIDs: Set<Int> = []
    @Published private(set) var reviewLetterIDs: Set<Int> = []
    @Published private(set) var reviewLessonIDs: Set<Int> = []

    private let completedKey = "iqra.v2.completed"
    private let lettersKey = "iqra.v2.reviewLetters"
    private let reviewKey = "iqra.v2.reviewLessons"

    init() {
        completedLessonIDs = Set(UserDefaults.standard.array(forKey: completedKey) as? [Int] ?? [])
        reviewLetterIDs = Set(UserDefaults.standard.array(forKey: lettersKey) as? [Int] ?? [])
        reviewLessonIDs = Set(UserDefaults.standard.array(forKey: reviewKey) as? [Int] ?? [])
    }

    func isUnlocked(_ lesson: CourseLesson) -> Bool {
        lesson.id == 1 || completedLessonIDs.contains(lesson.id - 1)
    }

    func markCompleted(_ id: Int) {
        completedLessonIDs.insert(id)
        reviewLessonIDs.insert(id)
        persist()
    }

    func toggleLetterReview(_ id: Int) {
        if reviewLetterIDs.contains(id) {
            reviewLetterIDs.remove(id)
        } else {
            reviewLetterIDs.insert(id)
        }
        persist()
    }

    func isLetterForReview(_ id: Int) -> Bool {
        reviewLetterIDs.contains(id)
    }

    var completionPercent: Int {
        guard !CourseCatalog.lessons.isEmpty else { return 0 }
        return Int((Double(completedLessonIDs.count) / Double(CourseCatalog.lessons.count) * 100).rounded())
    }

    private func persist() {
        UserDefaults.standard.set(Array(completedLessonIDs), forKey: completedKey)
        UserDefaults.standard.set(Array(reviewLetterIDs), forKey: lettersKey)
        UserDefaults.standard.set(Array(reviewLessonIDs), forKey: reviewKey)
    }
}
