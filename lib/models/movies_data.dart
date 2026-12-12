import 'movie.dart';

const movies = [
  Movie(
    id: 'm1',
    title: 'Останній рейс',
    genre: 'Трилер',
    duration: 118,
    age: '16+',
    description: 'Пілот нічного рейсу помічає, що на борту відбувається щось дивне.',
    weekdays: [1, 2, 3, 4, 5, 6, 7],
    sessions: [
      Session(id: 's1', time: '12:00', hall: 1, price: 150),
      Session(id: 's2', time: '16:30', hall: 1, price: 180),
      Session(id: 's3', time: '21:00', hall: 2, price: 200),
    ],
  ),
  Movie(
    id: 'm2',
    title: 'Дорога додому',
    genre: 'Драма',
    duration: 105,
    age: '12+',
    description: 'Історія родини, яка через багато років збирається разом.',
    weekdays: [1, 3, 5, 7],
    sessions: [
      Session(id: 's1', time: '11:00', hall: 3, price: 140),
      Session(id: 's2', time: '18:00', hall: 3, price: 170),
    ],
  ),
  Movie(
    id: 'm3',
    title: 'Зоряний десант',
    genre: 'Фантастика',
    duration: 132,
    age: '12+',
    description: 'Екіпаж корабля шукає нову планету для життя.',
    weekdays: [1, 2, 3, 4, 5, 6, 7],
    sessions: [
      Session(id: 's1', time: '10:30', hall: 2, price: 160),
      Session(id: 's2', time: '14:00', hall: 2, price: 180),
      Session(id: 's3', time: '19:30', hall: 1, price: 220),
    ],
  ),
  Movie(
    id: 'm4',
    title: 'Кіт і детектив',
    genre: 'Мультфільм',
    duration: 90,
    age: '0+',
    description: 'Рудий кіт допомагає детективу знайти зниклий торт.',
    weekdays: [5, 6, 7],
    sessions: [
      Session(id: 's1', time: '10:00', hall: 3, price: 120),
      Session(id: 's2', time: '13:00', hall: 3, price: 120),
    ],
  ),
  Movie(
    id: 'm5',
    title: 'Сміх до сліз',
    genre: 'Комедія',
    duration: 97,
    age: '12+',
    description: 'Двоє друзів випадково стають ведучими весілля.',
    weekdays: [2, 4, 6],
    sessions: [
      Session(id: 's1', time: '15:00', hall: 1, price: 150),
      Session(id: 's2', time: '20:00', hall: 2, price: 190),
    ],
  ),
  Movie(
    id: 'm6',
    title: 'Тінь у місті',
    genre: 'Детектив',
    duration: 124,
    age: '16+',
    description: 'Молодий слідчий розплутує серію загадкових крадіжок.',
    weekdays: [1, 2, 3, 4, 5],
    sessions: [
      Session(id: 's1', time: '17:00', hall: 2, price: 170),
      Session(id: 's2', time: '22:00', hall: 1, price: 200),
    ],
  ),
];

Movie? findMovie(String id) {
  for (final m in movies) {
    if (m.id == id) {
      return m;
    }
  }
  return null;
}
