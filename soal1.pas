program Soal1;
var
  N  : integer;
  i , j : integer;
begin
  n := 0;
  while ( n < 1 ) or ( n > 20 ) do
  begin
    write('N : '); readln(N);
  end;
  for i := 1 to N do
  begin
    for j := 1 to i do
    begin
      if ( (j mod 2) = 1 )  then
        write('1 ')
      else
        write('0 ');
    end;
  writeln();
  end;
end.   

