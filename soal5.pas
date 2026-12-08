program Soal5;
uses 
  crt;
function Factorial(Num : integer ) : longint;
begin
  if (Num = 0) then
    Factorial := 1;
  if (Num >  0) then
  begin
    Factorial := Num * Factorial(Num- 1);
  end;
end;

var
  select : integer;
  N , i : integer;
  numList : array[1..3] of double;
  runningSum : double;
begin
  repeat
  begin
  writeln('--------------------------------------');
  writeln('| (1) Hitung Faktorial N!            |');
  writeln('| (2) Cek Bilangan Ganjil/Genap      |');
  writeln('| (3) Hitung Rata-Rata 3 Nilai       |');
  writeln('| (4) Keluar.                        |');
  writeln('--------------------------------------',#10);

  write('Option : ');  readln(select);
  case select of
    1 :
      begin
        N := 0;
        while ( N < 1 ) or ( N > 20 ) do
        begin
          write('Angka : '); readln(N);
          if N > 20 then
            writeln('Komputernya Ga Sanggup');
        end;
        writeln(N,'! Adalah : ', Factorial(N));
        write(#10'Enter to Continue');
        readln();
        clrscr;
      end;
    2 :
      begin
        write('Angka : '); readln(N);
          if (N mod 2 = 1) or (N mod 2 = -1) then
            writeln(N,' Adalah Bilangan Ganjil')
          else
            writeln(N,' Adalah Bilangan Genap');
        write(#10'Enter to Continue');
        readln();
        clrscr;
      end;
    3 :
      begin
        runningSum := 0;
        for i := 1 to 3 do
        begin
          write('Masukkan Bilangan Ke ',i,' : '); readln(numList[i]);
          runningSum := numList[i] + runningSum;
        end;
        writeln('Average = ', (runningSum/3):0:2 );
        write(#10'Enter to Continue');
        readln();
        clrscr;
      end;
    4 :
      begin
        writeln('Thanks for Using! ^_^');
        delay(3000);
        clrscr;
      end;
  else
    writeln('Not A Valid Option!');
  end;

  end; until (select = 4);
end.
