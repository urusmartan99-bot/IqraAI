import SwiftUI

struct HomeView: View {
    @EnvironmentObject var p: LearningProgress
    var next: Lesson { CourseData.lessons.first(where:{ !p.completed.contains($0.id) }) ?? CourseData.lessons[0] }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment:.leading,spacing:20) {
                    Text("Ассаляму алейкум").font(.largeTitle.bold())
                    Text("Начните путь к правильному чтению Корана.").foregroundStyle(.secondary)
                    VStack(alignment:.leading,spacing:10) {
                        HStack { Text("Ваш прогресс").font(.headline); Spacer(); Text("\(p.percent)%") }
                        ProgressView(value:Double(p.percent),total:100)
                        Text("Завершено уроков: \(p.completed.count) из \(CourseData.lessons.count)").font(.caption).foregroundStyle(.secondary)
                    }.padding().background(.white,in:RoundedRectangle(cornerRadius:18))
                    NavigationLink { LessonView(lesson:next) } label: {
                        Label("Продолжить: \(next.title)",systemImage:"arrow.right.circle.fill")
                            .font(.headline).frame(maxWidth:.infinity).padding()
                            .background(Color(red:0.10,green:0.39,blue:0.31),in:RoundedRectangle(cornerRadius:14)).foregroundStyle(.white)
                    }
                    Text("Важно: эта стартовая версия проверяет узнавание букв. Голосовая оценка махраджей и таджвида ещё не реализована. Для постановки произношения нужны проверенные аудиозаписи и преподаватель.")
                        .font(.footnote).padding().background(.orange.opacity(0.12),in:RoundedRectangle(cornerRadius:14))
                }.padding()
            }.background(Color(.systemGroupedBackground)).navigationTitle("Iqra AI")
        }
    }
}

struct CourseView: View {
    @EnvironmentObject var p: LearningProgress
    var body: some View {
        NavigationStack {
            List(CourseData.lessons) { lesson in
                NavigationLink { LessonView(lesson:lesson) } label: {
                    HStack {
                        Image(systemName:p.completed.contains(lesson.id) ? "checkmark.circle.fill" : "book.closed")
                            .foregroundStyle(p.completed.contains(lesson.id) ? .green : .secondary)
                        VStack(alignment:.leading) {
                            Text(lesson.title).font(.headline)
                            Text(lesson.subtitle).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }.disabled(!p.unlocked(lesson.id))
            }.navigationTitle("Обучение")
        }
    }
}

struct LessonView: View {
    let lesson: Lesson
    @EnvironmentObject var p: LearningProgress
    @State private var quiz = false
    var letters:[Letter] { CourseData.letters.filter{lesson.letterIDs.contains($0.id)} }
    var body: some View {
        ScrollView {
            VStack(alignment:.leading,spacing:18) {
                Text(lesson.title).font(.largeTitle.bold())
                Text(lesson.subtitle).font(.headline).foregroundStyle(.secondary)
                Text(lesson.explanation)
                if !letters.isEmpty {
                    Text("Изучаемые буквы").font(.title2.bold())
                    ForEach(letters) { letter in
                        NavigationLink { LetterView(letter:letter) } label: {
                            HStack(spacing:16) {
                                Text(letter.glyph).font(.system(size:50,design:.serif)).frame(width:72,height:72).background(Color(.secondarySystemBackground),in:RoundedRectangle(cornerRadius:12))
                                VStack(alignment:.leading) {
                                    Text(letter.name).font(.headline)
                                    Text(letter.transliteration).font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName:"chevron.right").foregroundStyle(.tertiary)
                            }.padding(8).background(.white,in:RoundedRectangle(cornerRadius:14))
                        }.buttonStyle(.plain)
                    }
                }
                Button("Перейти к проверке") { quiz = true }
                    .font(.headline).frame(maxWidth:.infinity).padding().background(.green,in:RoundedRectangle(cornerRadius:12)).foregroundStyle(.white)
            }.padding()
        }.background(Color(.systemGroupedBackground)).navigationTitle("Урок \(lesson.id)").navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented:$quiz) { QuizView(lesson:lesson) }
    }
}

struct LetterView: View {
    let letter:Letter
    @EnvironmentObject var p:LearningProgress
    var body: some View {
        VStack(spacing:20) {
            Text(letter.glyph).font(.system(size:140,design:.serif)).frame(maxWidth:.infinity).padding(25).background(.white,in:RoundedRectangle(cornerRadius:22))
            Text(letter.name).font(.largeTitle.bold())
            Text("Обозначение: \(letter.transliteration)").foregroundStyle(.secondary)
            Text(letter.note).frame(maxWidth:.infinity,alignment:.leading).padding().background(.white,in:RoundedRectangle(cornerRadius:14))
            Text("Транслитерация дана только как ориентир. Она не заменяет правильное арабское произношение.")
                .font(.footnote).foregroundStyle(.secondary)
            Button(p.remembered.contains(letter.id) ? "Отмечено для повторения" : "Я запомнил эту букву") { p.remember(letter.id) }
                .buttonStyle(.borderedProminent)
            Spacer()
        }.padding().background(Color(.systemGroupedBackground)).navigationTitle("Буква")
    }
}

struct QuizView: View {
    let lesson:Lesson
    @EnvironmentObject var p:LearningProgress
    @Environment(\.dismiss) var dismiss
    @State private var index = 0
    @State private var selected:Int? = nil
    @State private var score = 0
    @State private var done = false
    var qs:[Letter] { CourseData.letters.filter{lesson.letterIDs.contains($0.id)}.isEmpty ? Array(CourseData.letters.prefix(4)) : CourseData.letters.filter{lesson.letterIDs.contains($0.id)} }
    var current:Letter { qs[min(index,qs.count-1)] }
    var options:[Letter] { ([current] + Array(CourseData.letters.filter{$0.id != current.id}.prefix(3))).sorted{$0.id < $1.id} }
    var body: some View {
        NavigationStack {
            Group {
                if done {
                    VStack(spacing:18) {
                        Image(systemName:"checkmark.seal.fill").font(.system(size:52)).foregroundStyle(.green)
                        Text("Проверка завершена").font(.title.bold())
                        Text("Правильных ответов: \(score) из \(qs.count)")
                        Text("Это проверка узнавания букв, а не произношения или таджвида. Для зачёта урока нужны все правильные ответы.")
                            .font(.footnote).foregroundStyle(.secondary).multilineTextAlignment(.center)
                        Button("Готово") { dismiss() }.buttonStyle(.borderedProminent)
                    }.padding()
                } else {
                    VStack(spacing:20) {
                        ProgressView(value:Double(index+1),total:Double(qs.count))
                        Text("Какая это буква?").font(.title2.bold())
                        Text(current.glyph).font(.system(size:120,design:.serif)).frame(maxWidth:.infinity).padding().background(.white,in:RoundedRectangle(cornerRadius:18))
                        ForEach(options) { item in
                            Button {
                                guard selected == nil else{return}
                                selected = item.id
                                if item.id == current.id { score += 1 }
                            } label: {
                                HStack { Text(item.name); Spacer()
                                    if selected != nil && item.id == current.id { Image(systemName:"checkmark.circle.fill") }
                                    else if selected == item.id { Image(systemName:"xmark.circle.fill") }
                                }.padding().background(optionColor(item),in:RoundedRectangle(cornerRadius:12)).foregroundStyle(.primary)
                            }.disabled(selected != nil)
                        }
                        if selected != nil {
                            Button(index == qs.count-1 ? "Завершить" : "Следующий вопрос") {
                                if index == qs.count-1 {
                                    done = true
                                    if score == qs.count { p.finish(lesson.id) }
                                } else { index += 1; selected = nil }
                            }.buttonStyle(.borderedProminent)
                        }
                        Spacer()
                    }.padding()
                }
            }.navigationTitle("Проверка").navigationBarTitleDisplayMode(.inline)
        }
    }
    func optionColor(_ item:Letter) -> Color {
        guard let selected else { return Color(.secondarySystemBackground) }
        if item.id == current.id { return .green.opacity(0.22) }
        if item.id == selected { return .red.opacity(0.18) }
        return Color(.secondarySystemBackground)
    }
}

struct PracticeView: View {
    @State private var group = "Все"
    var groups:[String] { ["Все","Буквы 1–7","Буквы 8–14","Буквы 15–21","Буквы 22–28"] }
    var visible:[Letter] {
        switch group {
        case "Буквы 1–7": return CourseData.letters.filter{$0.id <= 7}
        case "Буквы 8–14": return CourseData.letters.filter{(8...14).contains($0.id)}
        case "Буквы 15–21": return CourseData.letters.filter{(15...21).contains($0.id)}
        case "Буквы 22–28": return CourseData.letters.filter{$0.id >= 22}
        default: return CourseData.letters
        }
    }
    var body: some View {
        NavigationStack {
            VStack {
                Picker("Группа",selection:$group) { ForEach(groups,id:\.self){Text($0)} }.pickerStyle(.menu)
                List(visible) { letter in
                    NavigationLink { LetterView(letter:letter) } label: {
                        HStack { Text(letter.glyph).font(.system(size:40,design:.serif)).frame(width:60); Text(letter.name) }
                    }
                }
            }.navigationTitle("Практика букв")
        }
    }
}

struct ProgressScreen: View {
    @EnvironmentObject var p:LearningProgress
    var body: some View {
        NavigationStack {
            List {
                Section("Результат") {
                    HStack { Text("Завершено уроков"); Spacer(); Text("\(p.completed.count) / \(CourseData.lessons.count)").foregroundStyle(.secondary) }
                    ProgressView(value:Double(p.percent),total:100)
                    HStack { Text("Отмечено знакомых букв"); Spacer(); Text("\(p.remembered.count) / 28").foregroundStyle(.secondary) }
                }
                Section("Уроки") {
                    ForEach(CourseData.lessons) { l in
                        HStack { Text(l.title); Spacer(); Image(systemName:p.completed.contains(l.id) ? "checkmark.circle.fill":"circle").foregroundStyle(p.completed.contains(l.id) ? .green:.secondary) }
                    }
                }
                Section { Text("Прогресс хранится на этом устройстве. Голосовые экзамены и оценка таджвида пока не включены.").font(.footnote).foregroundStyle(.secondary) }
            }.navigationTitle("Мой прогресс")
        }
    }
}
