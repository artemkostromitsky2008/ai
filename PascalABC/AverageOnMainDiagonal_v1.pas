
program Main;

var
  a: array[1..100, 1..100] of integer;
  n, i, j, sum: integer;
  avg: real;

begin
  Randomize;

  Write('Enter array size: ');
  ReadLn(n);

  if (n < 1) or (n > 100) then
  begin
    WriteLn('Invalid array size!');
    Halt;
  end;

  sum := 0;

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      a[i, j] := Random(10) + 1;
      Write(a[i, j]:4);
    end;
    WriteLn;
  end;

  for i := 1 to n do
    sum := sum + a[i, i];

  avg := sum / n;

  WriteLn('Arithmetic mean = ', avg:0:2);
  ReadLn;
end.
