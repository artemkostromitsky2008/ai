program AverageOnMainDiagonal;

{$mode objfpc}{$H+}

const
  MaxN = 100;

type
  TMatrix = array[1..MaxN, 1..MaxN] of integer;

function ReadSize: integer;
var
  s: string;
  value, code: integer;
begin
  repeat
    writeln('Enter the size of the square matrix (1..', MaxN, '):');
    readln(s);
    Val(s, value, code);
    if (code <> 0) or (value < 1) or (value > MaxN) then
      writeln('Error: an integer from 1 to ', MaxN, ' is required.');
  until (code = 0) and (value >= 1) and (value <= MaxN);
  ReadSize := value;
end;

procedure FillMatrix(var m: TMatrix; n: integer);
var
  i, j: integer;
begin
  for i := 1 to n do
    for j := 1 to n do
      m[i, j] := Random(201) - 100;
end;

// Елементи головної діагоналі виділяються квадратними дужками
procedure PrintMatrix(var m: TMatrix; n: integer);
var
  i, j: integer;
begin
  writeln('Generated matrix ([x] = main diagonal):');
  for i := 1 to n do
  begin
    for j := 1 to n do
      if i = j then
        write('  [', m[i, j]:4, ']')
      else
        write('   ', m[i, j]:4, ' ');
    writeln;
  end;
end;

// Мінімальний і максимальний елементи головної діагоналі
procedure DiagonalMinMax(var m: TMatrix; n: integer; var minV, maxV: integer);
var
  i: integer;
begin
  minV := m[1, 1];
  maxV := m[1, 1];
  for i := 2 to n do
  begin
    if m[i, i] < minV then minV := m[i, i];
    if m[i, i] > maxV then maxV := m[i, i];
  end;
end;

function DiagonalAverage(var m: TMatrix; n: integer): real;
var
  i, sum: integer;
begin
  sum := 0;
  for i := 1 to n do
    sum := sum + m[i, i];
  DiagonalAverage := sum / n;
end;

var
  matrix: TMatrix;
  n, minV, maxV: integer;
  answer: string;

begin
  Randomize;
  repeat
    n := ReadSize;
    FillMatrix(matrix, n);
    PrintMatrix(matrix, n);
    DiagonalMinMax(matrix, n, minV, maxV);
    writeln('The average of the main diagonal elements is: ', DiagonalAverage(matrix, n):0:2);
    writeln('Min on the diagonal: ', minV, ', max on the diagonal: ', maxV);
    writeln('Repeat? (y/n)');
    readln(answer);
  until (answer <> 'y') and (answer <> 'Y');

  writeln('Press Enter to exit...');
  readln;
end.
