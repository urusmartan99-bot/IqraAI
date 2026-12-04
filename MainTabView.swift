import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView().tabItem { Label("Главная",systemImage:"house.fill") }
            CourseView().tabItem { Label("Обучение",systemImage:"book.fill") }
            PracticeView().tabItem { Label("Практика",systemImage:"character.book.closed") }
            ProgressScreen().tabItem { Label("Прогресс",systemImage:"chart.bar.fill") }
        }.tint(Color(red:0.10,green:0.39,blue:0.31))
    }
}
