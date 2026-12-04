import Foundation

struct CourseLesson: Identifiable, Hashable {
    let id: Int
    let stage: String
    let title: String
    let subtitle: String
    let goal: String
    let activity: String
    let requiresTeacher: Bool
}

struct ArabicLetter: Identifiable, Hashable {
    let id: Int
    let glyph: String
    let name: String
    let group: String
}

enum CourseCatalog {
    static let lessons: [CourseLesson] = [
        .init(id: 1, stage: "ЭТАП 1", title: "Знакомство с арабским письмом", subtitle: "Направление письма и основы", goal: "Понять, что арабский текст читается справа налево, и научиться внимательно различать графические знаки.", activity: "Найди одинаковые символы и отличи буквы от огласовок.", requiresTeacher: false),
        .init(id: 2, stage: "ЭТАП 1", title: "Буквы по группам", subtitle: "Форма и точки", goal: "Научиться узнавать буквы по их форме и расположению точек, не полагаясь на русскую транскрипцию.", activity: "Сравни похожие формы и выбери нужную букву.", requiresTeacher: false),
        .init(id: 3, stage: "ЭТАП 2", title: "Формы букв в слове", subtitle: "Отдельная, начальная, средняя, конечная", goal: "Понять, как меняется написание букв при соединении.", activity: "Определи букву в разных позициях.", requiresTeacher: false),
        .init(id: 4, stage: "ЭТАП 3", title: "Махрадж: место образования звука", subtitle: "Слушаем и повторяем с учителем", goal: "Познакомиться с местами образования арабских звуков. Точное освоение требует устной обратной связи.", activity: "Слушай проверенный образец, повторяй и сверяйся с преподавателем.", requiresTeacher: true),
        .init(id: 5, stage: "ЭТАП 3", title: "Сифаты букв", subtitle: "Характеристики звуков", goal: "Различать важные свойства букв и не заменять непривычные звуки приблизительными русскими.", activity: "Сравни пары звуков по эталонной записи.", requiresTeacher: true),
        .init(id: 6, stage: "ЭТАП 4", title: "Огласовки", subtitle: "Фатха, кясра, дамма", goal: "Научиться читать буквы с краткими гласными по проверенным примерам.", activity: "Прочитай сочетания после прослушивания образца.", requiresTeacher: true),
        .init(id: 7, stage: "ЭТАП 4", title: "Сукун и соединение", subtitle: "Слоги и простые сочетания", goal: "Переходить от отдельных букв к слогам без вставки лишних гласных.", activity: "Собери и прочитай короткие сочетания.", requiresTeacher: true),
        .init(id: 8, stage: "ЭТАП 5", title: "Танвин и шадда", subtitle: "Окончания и удвоение", goal: "Распознавать и читать примеры с танвином и шаддой.", activity: "Разбери примеры и повтори их за преподавателем.", requiresTeacher: true),
        .init(id: 9, stage: "ЭТАП 6", title: "Основы таджвида", subtitle: "Правила в чтении", goal: "Изучать правила таджвида последовательно на проверенных примерах выбранного риваята.", activity: "Определи правило, послушай пример и прочитай его преподавателю.", requiresTeacher: true),
        .init(id: 10, stage: "ЭТАП 7", title: "Переход к чтению Корана", subtitle: "Практика на коротких сурах", goal: "Применять освоенные навыки при чтении текста Корана под контролем преподавателя.", activity: "Читай небольшие фрагменты, получай исправления и возвращайся к сложным местам.", requiresTeacher: true)
    ]

    // Names are labels for visual recognition, not pronunciation guides.
    static let letters: [ArabicLetter] = [
        .init(id: 1, glyph: "ا", name: "Алиф", group: "Без точек"),
        .init(id: 2, glyph: "ب", name: "Ба", group: "Одна точка снизу"),
        .init(id: 3, glyph: "ت", name: "Та", group: "Две точки сверху"),
        .init(id: 4, glyph: "ث", name: "Са", group: "Три точки сверху"),
        .init(id: 5, glyph: "ج", name: "Джим", group: "Одна точка снизу"),
        .init(id: 6, glyph: "ح", name: "Ха", group: "Без точек"),
        .init(id: 7, glyph: "خ", name: "Ха", group: "Одна точка сверху"),
        .init(id: 8, glyph: "د", name: "Даль", group: "Без точек"),
        .init(id: 9, glyph: "ذ", name: "Заль", group: "Одна точка сверху"),
        .init(id: 10, glyph: "ر", name: "Ра", group: "Без точек"),
        .init(id: 11, glyph: "ز", name: "За", group: "Одна точка сверху"),
        .init(id: 12, glyph: "س", name: "Син", group: "Без точек"),
        .init(id: 13, glyph: "ش", name: "Шин", group: "Три точки сверху"),
        .init(id: 14, glyph: "ص", name: "Сад", group: "Без точек"),
        .init(id: 15, glyph: "ض", name: "Дад", group: "Одна точка сверху"),
        .init(id: 16, glyph: "ط", name: "Та", group: "Без точек"),
        .init(id: 17, glyph: "ظ", name: "За", group: "Одна точка сверху"),
        .init(id: 18, glyph: "ع", name: "Айн", group: "Без точек"),
        .init(id: 19, glyph: "غ", name: "Гайн", group: "Одна точка сверху"),
        .init(id: 20, glyph: "ف", name: "Фа", group: "Одна точка сверху"),
        .init(id: 21, glyph: "ق", name: "Каф", group: "Две точки сверху"),
        .init(id: 22, glyph: "ك", name: "Кяф", group: "Без точек"),
        .init(id: 23, glyph: "ل", name: "Лям", group: "Без точек"),
        .init(id: 24, glyph: "م", name: "Мим", group: "Без точек"),
        .init(id: 25, glyph: "ن", name: "Нун", group: "Одна точка сверху"),
        .init(id: 26, glyph: "ه", name: "Ха", group: "Без точек"),
        .init(id: 27, glyph: "و", name: "Вав", group: "Без точек"),
        .init(id: 28, glyph: "ي", name: "Йа", group: "Две точки снизу")
    ]
}
