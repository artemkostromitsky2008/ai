program AverageOnMainDiagonal;

{$mode objfpc}{$H+}

const
  MaxN = 100;

var
  matrix: array[1..MaxN, 1..MaxN] of integer;
  n, i, j, sum, code: integer;
  average: real;
  s: string;

begin
  Randomize;

  // Повторюємо введення, доки не отримаємо ціле число від 1 до MaxN
  repeat
    writeln('Enter the size of the square matrix (1..', MaxN, '):');
    readln(s);
    Val(s, n, code);
    if (code <> 0) or (n < 1) or (n > MaxN) then
      writeln('Error: an integer from 1 to ', MaxN, ' is required.');
  until (code = 0) and (n >= 1) and (n <= MaxN);

  writeln('Generated matrix:');
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      matrix[i, j] := Random(201) - 100;
      write(matrix[i, j]:6);
    end;
    writeln;
  end;

  sum := 0;
  for i := 1 to n do
    sum := sum + matrix[i, i];

  average := sum / n;

  writeln('The average of the main diagonal elements is: ', average:0:2);

  writeln('Press Enter to exit...');
  readln;
end.
