program AverageOnMainDiagonal;

{$mode objfpc}{$H+}

var
  matrix: array[1..100, 1..100] of integer;
  n, i, j, sum: integer;
  average: real;

begin
  Randomize;

  writeln('Enter the size of the square matrix (n):');
  readln(n);

  writeln('Generated matrix:');
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      matrix[i, j] := Random(201) - 100;   // випадкове число від -100 до 100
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
