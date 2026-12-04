import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Главная", systemImage: "house.fill") }
            CourseListView()
                .tabItem { Label("Курс", systemImage: "book.closed.fill") }
            AlphabetView()
                .tabItem { Label("Буквы", systemImage: "character.book.closed.fill") }
            ProgressViewScreen()
                .tabItem { Label("Прогресс", systemImage: "chart.bar.fill") }
        }
        .tint(AppTheme.green)
    }
}

enum AppTheme {
    static let green = Color(red: 0.08, green: 0.34, blue: 0.27)
    static let cream = Color(red: 0.97, green: 0.96, blue: 0.92)
    static let gold = Color(red: 0.78, green: 0.61, blue: 0.30)
    static let ink = Color(red: 0.12, green: 0.16, blue: 0.14)
}

struct DashboardView: View {
    @EnvironmentObject private var progress: ProgressStore

    private var nextLesson: CourseLesson {
        CourseCatalog.lessons.first(where: { !progress.completedLessonIDs.contains($0.id) }) ?? CourseCatalog.lessons[0]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("IQRA AI")
                            .font(.caption.weight(.bold))
                            .tracking(3)
                            .foregroundStyle(AppTheme.gold)
                        Text("Учись читать Коран\nс самого начала")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text("Постепенно. Осознанно. С правильным наставничеством.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.82))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(24)
                    .background(AppTheme.green, in: RoundedRectangle(cornerRadius: 26))

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Твой путь")
                                .font(.headline)
                            Spacer()
                            Text("\(progress.completionPercent)%")
                                .font(.title3.bold())
                                .foregroundStyle(AppTheme.green)
                        }
                        ProgressView(value: Double(progress.completionPercent), total: 100)
                            .tint(AppTheme.green)
                        Text("Освоено уроков: \(progress.completedLessonIDs.count) из \(CourseCatalog.lessons.count)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(18)
                    .background(.white, in: RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("ПРОДОЛЖИТЬ ОБУЧЕНИЕ")
                            .font(.caption.weight(.bold))
                            .tracking(1.3)
                            .foregroundStyle(.secondary)
                        NavigationLink {
                            LessonDetailView(lesson: nextLesson)
                        } label: {
                            HStack(spacing: 14) {
                                Image(systemName: "play.fill")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .frame(width: 52, height: 52)
                                    .background(AppTheme.gold, in: RoundedRectangle(cornerRadius: 16))
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(nextLesson.title)
                                        .font(.headline)
                                        .foregroundStyle(AppTheme.ink)
                                    Text(nextLesson.subtitle)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(AppTheme.green)
                            }
                            .padding(16)
                            .background(.white, in: RoundedRectangle(cornerRadius: 20))
                        }
                        .buttonStyle(.plain)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Label("Важный принцип", systemImage: "ear.badge.waveform")
                            .font(.headline)
                            .foregroundStyle(AppTheme.green)
                        Text("Приложение помогает заниматься и повторять. Правильность махраджей и таджвида подтверждается преподавателем или специально проверенной системой, а не обычной транскрипцией.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(18)
                    .background(AppTheme.gold.opacity(0.12), in: RoundedRectangle(cornerRadius: 20))
                }
                .padding(18)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
            }
            .background(AppTheme.cream.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

struct CourseListView: View {
    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Твой учебный маршрут")
                        .font(.largeTitle.bold())
                    Text("Каждый этап открывается последовательно. Часть навыков требует проверки преподавателем.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    ForEach(CourseCatalog.lessons) { lesson in
                        let unlocked = progress.isUnlocked(lesson)
                        NavigationLink {
                            LessonDetailView(lesson: lesson)
                        } label: {
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(progress.completedLessonIDs.contains(lesson.id) ? AppTheme.green : AppTheme.green.opacity(0.09))
                                        .frame(width: 48, height: 48)
                                    if progress.completedLessonIDs.contains(lesson.id) {
                                        Image(systemName: "checkmark")
                                            .foregroundStyle(.white)
                                    } else {
                                        Text("\(lesson.id)")
                                            .font(.headline)
                                            .foregroundStyle(AppTheme.green)
                                    }
                                }
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(lesson.stage)
                                        .font(.caption2.weight(.bold))
                                        .tracking(1)
                                        .foregroundStyle(AppTheme.gold)
                                    Text(lesson.title)
                                        .font(.headline)
                                        .foregroundStyle(AppTheme.ink)
                                    Text(lesson.subtitle)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: unlocked ? "chevron.right" : "lock.fill")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(14)
                            .background(.white, in: RoundedRectangle(cornerRadius: 18))
                            .opacity(unlocked ? 1 : 0.55)
                        }
                        .buttonStyle(.plain)
                        .disabled(!unlocked)
                    }
                }
                .padding(18)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
            }
            .background(AppTheme.cream.ignoresSafeArea())
            .navigationTitle("Программа")
        }
    }
}

struct LessonDetailView: View {
    let lesson: CourseLesson
    @EnvironmentObject private var progress: ProgressStore
    @State private var showCheck = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(lesson.stage)
                    .font(.caption.weight(.bold))
                    .tracking(1.5)
                    .foregroundStyle(AppTheme.gold)
                Text(lesson.title)
                    .font(.largeTitle.bold())
                Text(lesson.subtitle)
                    .font(.title3)
                    .foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 8) {
                    Text("ЦЕЛЬ УРОКА")
                        .font(.caption.weight(.bold))
                        .tracking(1)
                        .foregroundStyle(AppTheme.green)
                    Text(lesson.goal)
                        .font(.body)
                }
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: RoundedRectangle(cornerRadius: 18))

                VStack(alignment: .leading, spacing: 10) {
                    Label("Практика", systemImage: "pencil.and.list.clipboard")
                        .font(.headline)
                    Text(lesson.activity)
                        .foregroundStyle(.secondary)
                    if lesson.requiresTeacher {
                        Label("Нужна проверка преподавателя", systemImage: "person.crop.circle.badge.checkmark")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.orange)
                            .padding(.top, 4)
                    }
                }
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: RoundedRectangle(cornerRadius: 18))

                if lesson.id <= 3 {
                    NavigationLink {
                        AlphabetView()
                    } label: {
                        Label("Открыть тренажёр букв", systemImage: "character.book.closed")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(AppTheme.green, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(.white)
                    }
                }

                if lesson.requiresTeacher {
                    Text("В этой версии нет эталонных аудиозаписей и автоматической оценки таджвида. Урок не будет выдавать фиктивный результат.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else {
                    Button {
                        showCheck = true
                    } label: {
                        Text("Пройти проверку")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(AppTheme.green, in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding(20)
            .frame(maxWidth: 720)
            .frame(maxWidth: .infinity)
        }
        .background(AppTheme.cream.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showCheck) {
            LetterQuizView { passed in
                if passed { progress.markCompleted(lesson.id) }
            }
        }
    }
}

struct AlphabetView: View {
    @EnvironmentObject private var progress: ProgressStore
    private let columns = [GridItem(.adaptive(minimum: 88), spacing: 12)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Арабские буквы")
                        .font(.largeTitle.bold())
                    Text("Карточки предназначены для зрительного узнавания. Русские подсказки не используются как транскрипция произношения.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(CourseCatalog.letters) { letter in
                            NavigationLink {
                                LetterDetailView(letter: letter)
                            } label: {
                                VStack(spacing: 7) {
                                    Text(letter.glyph)
                                        .font(.system(size: 42, weight: .regular, design: .serif))
                                        .foregroundStyle(AppTheme.ink)
                                    Text(letter.name)
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(AppTheme.ink)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 104)
                                .background(.white, in: RoundedRectangle(cornerRadius: 18))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(18)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
            }
            .background(AppTheme.cream.ignoresSafeArea())
            .navigationTitle("Алфавит")
        }
    }
}

struct LetterDetailView: View {
    let letter: ArabicLetter
    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        VStack(spacing: 20) {
            Text(letter.glyph)
                .font(.system(size: 150, weight: .regular, design: .serif))
                .frame(maxWidth: .infinity)
                .frame(height: 240)
                .background(.white, in: RoundedRectangle(cornerRadius: 26))
            Text(letter.name)
                .font(.largeTitle.bold())
            Text(letter.group)
                .foregroundStyle(.secondary)
            Text("Номер здесь служит только для навигации по карточкам. Название и произношение будут добавлены после проверки преподавателем.")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Button {
                progress.toggleLetterReview(letter.id)
            } label: {
                Label(progress.isLetterForReview(letter.id) ? "Убрать из повторения" : "Добавить в повторение",
                      systemImage: progress.isLetterForReview(letter.id) ? "bookmark.fill" : "bookmark")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(AppTheme.green, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
            Spacer()
        }
        .padding(20)
        .background(AppTheme.cream.ignoresSafeArea())
        .navigationTitle("Карточка буквы")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct LetterQuizView: View {
    let onFinish: (Bool) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var questionIndex = 0
    @State private var score = 0
    @State private var selectedID: Int?
    @State private var finished = false

    private let questions = Array(CourseCatalog.letters.prefix(8))
    private var current: ArabicLetter { questions[questionIndex] }
    private var choices: [ArabicLetter] {
        let distractors = Array(CourseCatalog.letters.filter { $0.id != current.id }.prefix(3))
        return (distractors + [current]).sorted { $0.id < $1.id }
    }

    var body: some View {
        NavigationStack {
            Group {
                if finished {
                    VStack(spacing: 18) {
                        Image(systemName: score == questions.count ? "checkmark.seal.fill" : "arrow.counterclockwise.circle.fill")
                            .font(.system(size: 58))
                            .foregroundStyle(score == questions.count ? AppTheme.green : AppTheme.gold)
                        Text(score == questions.count ? "Отлично!" : "Нужно повторить")
                            .font(.largeTitle.bold())
                        Text("Правильных ответов: \(score) из \(questions.count)")
                        Text("Это проверка узнавания формы, а не произношения.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                        Button("Закрыть") {
                            onFinish(score == questions.count)
                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(AppTheme.green)
                    }
                    .padding()
                } else {
                    VStack(spacing: 20) {
                        ProgressView(value: Double(questionIndex + 1), total: Double(questions.count))
                            .tint(AppTheme.green)
                        Text("Выбери такую же букву")
                            .font(.title2.bold())
                        Text(current.glyph)
                            .font(.system(size: 116, design: .serif))
                            .frame(maxWidth: .infinity)
                            .frame(height: 190)
                            .background(.white, in: RoundedRectangle(cornerRadius: 24))
                        ForEach(choices) { choice in
                            Button {
                                guard selectedID == nil else { return }
                                selectedID = choice.id
                                if choice.id == current.id { score += 1 }
                            } label: {
                                HStack {
                                    Text(choice.glyph).font(.system(size: 34, design: .serif))
                                    Spacer()
                                    if selectedID != nil && choice.id == current.id {
                                        Image(systemName: "checkmark.circle.fill")
                                    } else if selectedID == choice.id {
                                        Image(systemName: "xmark.circle.fill")
                                    }
                                }
                                .font(.headline)
                                .padding(16)
                                .frame(maxWidth: .infinity)
                                .background(choiceBackground(choice), in: RoundedRectangle(cornerRadius: 14))
                                .foregroundStyle(AppTheme.ink)
                            }
                            .disabled(selectedID != nil)
                        }
                        if selectedID != nil {
                            Button(questionIndex == questions.count - 1 ? "Результат" : "Дальше") {
                                if questionIndex == questions.count - 1 {
                                    finished = true
                                } else {
                                    questionIndex += 1
                                    selectedID = nil
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(AppTheme.green)
                        }
                        Spacer()
                    }
                    .padding(20)
                }
            }
            .background(AppTheme.cream.ignoresSafeArea())
            .navigationTitle("Проверка букв")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func choiceBackground(_ choice: ArabicLetter) -> Color {
        guard let selectedID else { return .white }
        if choice.id == current.id { return AppTheme.green.opacity(0.18) }
        if choice.id == selectedID { return .red.opacity(0.15) }
        return .white
    }
}

struct ProgressViewScreen: View {
    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        NavigationStack {
            List {
                Section("Обучение") {
                    HStack {
                        Text("Завершено уроков")
                        Spacer()
                        Text("\(progress.completedLessonIDs.count) / \(CourseCatalog.lessons.count)")
                            .foregroundStyle(.secondary)
                    }
                    ProgressView(value: Double(progress.completionPercent), total: 100)
                        .tint(AppTheme.green)
                    HStack {
                        Text("Букв в повторении")
                        Spacer()
                        Text("\(progress.reviewLetterIDs.count) / 28")
                            .foregroundStyle(.secondary)
                    }
                }
                Section("Завершённые уроки") {
                    ForEach(CourseCatalog.lessons.filter { progress.completedLessonIDs.contains($0.id) }) { lesson in
                        Label(lesson.title, systemImage: "checkmark.circle.fill")
                            .foregroundStyle(AppTheme.green)
                    }
                    if progress.completedLessonIDs.isEmpty {
                        Text("Пока нет завершённых уроков")
                            .foregroundStyle(.secondary)
                    }
                }
                Section {
                    Text("Прогресс хранится локально на устройстве. Голосовая оценка, синхронизация и загрузка аудио пока не реализованы.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Мой прогресс")
        }
    }
}
