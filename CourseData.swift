import Foundation

struct Letter: Identifiable {
    let id: Int
    let glyph, name, transliteration, note: String
}
struct Lesson: Identifiable {
    let id: Int
    let title, subtitle, explanation: String
    let letterIDs: [Int]
}
enum CourseData {
    static let letters: [Letter] = [
        .init(id:1,glyph:"ا",name:"Алиф",transliteration:"алиф",note:"Прямая форма. Звучание зависит от огласовки и контекста."),
        .init(id:2,glyph:"ب",name:"Ба",transliteration:"b",note:"Губная буква: губы смыкаются и раскрываются."),
        .init(id:3,glyph:"ت",name:"Та",transliteration:"t",note:"Кончик языка касается области у основания верхних передних зубов."),
        .init(id:4,glyph:"ث",name:"Са",transliteration:"th",note:"Кончик языка слегка показывается между зубами. Не заменяйте обычным «с»."),
        .init(id:5,glyph:"ج",name:"Джим",transliteration:"j",note:"Средняя часть языка поднимается к нёбу. Нужен эталонный аудиопример."),
        .init(id:6,glyph:"ح",name:"Ха",transliteration:"ḥ",note:"Глубокий гортанный звук. Не путать с خ и ه."),
        .init(id:7,glyph:"خ",name:"Ха",transliteration:"kh",note:"Звук образуется в верхней части горла, с характерным трением."),
        .init(id:8,glyph:"د",name:"Даль",transliteration:"d",note:"Кончик языка касается области за верхними передними зубами."),
        .init(id:9,glyph:"ذ",name:"Заль",transliteration:"dh",note:"Межзубный звук. Не заменяйте обычным «з»."),
        .init(id:10,glyph:"ر",name:"Ра",transliteration:"r",note:"Язык касается области альвеол. У ра есть отдельные правила чтения."),
        .init(id:11,glyph:"ز",name:"За",transliteration:"z",note:"Звонкий свистящий звук."),
        .init(id:12,glyph:"س",name:"Син",transliteration:"s",note:"Глухой свистящий звук."),
        .init(id:13,glyph:"ش",name:"Шин",transliteration:"sh",note:"Средняя часть языка приближается к нёбу."),
        .init(id:14,glyph:"ص",name:"Сад",transliteration:"ṣ",note:"Твёрдая эмфатическая буква. Не приравнивайте её к س."),
        .init(id:15,glyph:"ض",name:"Дад",transliteration:"ḍ",note:"Эмфатическая буква со сложным махраджем."),
        .init(id:16,glyph:"ط",name:"Та",transliteration:"ṭ",note:"Эмфатическая буква. Отличается от ت."),
        .init(id:17,glyph:"ظ",name:"За",transliteration:"ẓ",note:"Эмфатическая межзубная буква. Не путать с ذ."),
        .init(id:18,glyph:"ع",name:"Айн",transliteration:"ʿ",note:"Глубокий гортанный звук без точного русского аналога."),
        .init(id:19,glyph:"غ",name:"Гайн",transliteration:"gh",note:"Звонкий гортанный звук."),
        .init(id:20,glyph:"ف",name:"Фа",transliteration:"f",note:"Верхние передние зубы касаются нижней губы."),
        .init(id:21,glyph:"ق",name:"Каф",transliteration:"q",note:"Глубокий заднеязычный звук. Отличается от ك."),
        .init(id:22,glyph:"ك",name:"Кяф",transliteration:"k",note:"Задняя часть языка поднимается к мягкому нёбу."),
        .init(id:23,glyph:"ل",name:"Лям",transliteration:"l",note:"Кончик языка касается области за верхними передними зубами."),
        .init(id:24,glyph:"م",name:"Мим",transliteration:"m",note:"Губная носовая буква."),
        .init(id:25,glyph:"ن",name:"Нун",transliteration:"n",note:"Носовой звук; у нун есть особые правила, включая гунну."),
        .init(id:26,glyph:"ه",name:"Ха",transliteration:"h",note:"Лёгкий выдох из горла. Не путать с ح и خ."),
        .init(id:27,glyph:"و",name:"Вав",transliteration:"w",note:"Может быть согласной или участвовать в удлинении гласного."),
        .init(id:28,glyph:"ي",name:"Йа",transliteration:"y",note:"Может быть согласной или участвовать в удлинении гласного.")
    ]
    static let lessons: [Lesson] = [
        .init(id:1,title:"Как устроено обучение",subtitle:"Начинаем с нуля",explanation:"Будем учиться постепенно: узнавать буквы, изучать правильное произношение, огласовки и соединение. Не торопитесь. Транслитерация — только подсказка, а не замена арабского произношения.",letterIDs:[]),
        .init(id:2,title:"Первые буквы",subtitle:"Алиф, Ба, Та, Са",explanation:"На этом этапе задача — узнавать буквы глазами и запоминать их названия. Точное произношение необходимо осваивать по проверенному аудио и с преподавателем.",letterIDs:[1,2,3,4]),
        .init(id:3,title:"Следующая группа",subtitle:"Джим, Ха, Ха, Даль",explanation:"Учитесь различать похожие звуки. Русская транскрипция не передаёт их полностью.",letterIDs:[5,6,7,8]),
        .init(id:4,title:"Продолжаем алфавит",subtitle:"Заль, Ра, За, Син, Шин",explanation:"Обращайте внимание на точки и форму букв. Одна точка может менять букву полностью.",letterIDs:[9,10,11,12,13]),
        .init(id:5,title:"Эмфатические буквы",subtitle:"Сад, Дад, Та, За",explanation:"Эти буквы имеют особые свойства произношения. Не закрепляйте приблизительный русский звук как правильный.",letterIDs:[14,15,16,17]),
        .init(id:6,title:"Гортанные и остальные",subtitle:"Айн, Гайн, Фа, Каф, Кяф",explanation:"Некоторые звуки не имеют точного аналога в русском языке. Для их постановки нужна обратная связь преподавателя.",letterIDs:[18,19,20,21,22]),
        .init(id:7,title:"Завершаем алфавит",subtitle:"Лям, Мим, Нун, Ха, Вав, Йа",explanation:"Вы познакомились со всеми буквами. После освоения букв курс должен перейти к махраджам и огласовкам.",letterIDs:[23,24,25,26,27,28])
    ]
}
