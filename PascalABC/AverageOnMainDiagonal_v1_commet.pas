program AverageOnMainDiagonal;                  // Назва програми

{$mode objfpc}{$H+}                             // Режим Free Pascal (ObjFPC), довгі рядки

var                                             // Розділ оголошення змінних
  matrix: array[1..100, 1..100] of real;        // Двовимірний масив (матриця) до 100x100
  n, i, j: integer;                             // Розмір матриці та лічильники циклів
  sum, average: real;                           // Сума діагоналі та середнє арифметичне

begin                                           // Початок основної програми
  writeln('Enter the size of the square matrix (n):'); // Запрошення ввести розмір
  readln(n);                                    // Зчитування розміру матриці

  writeln('Enter the elements of the matrix:'); // Запрошення ввести елементи
  for i := 1 to n do                            // Цикл по рядках
    for j := 1 to n do                          // Цикл по стовпцях
      read(matrix[i, j]);                       // Зчитування чергового елемента
  readln;                                       // Пропускаємо залишок рядка введення

  sum := 0;                                     // Початкове значення суми
  for i := 1 to n do                            // Прохід по головній діагоналі
    sum := sum + matrix[i, i];                  // Додаємо елемент, у якого номер рядка = номеру стовпця

  average := sum / n;                           // Середнє = сума / кількість елементів діагоналі

  writeln('The average of the main diagonal elements is: ', average:0:2); // Виведення результату з 2 знаками

  writeln('Press Enter to exit...');            // Підказка перед виходом
  readln;                                       // Чекаємо на Enter, щоб вікно не закрилося
end.                                            // Кінець програми
