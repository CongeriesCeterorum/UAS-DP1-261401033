program Soal2;
var
  nilaiList : array[1..50] of double;
  lowest, highest, average : double;
  totalMahasiswa : integer;
  i : integer;
begin
  totalMahasiswa := 0;
  lowest := 100;
  highest := 0;
  average := 0;
  while (totalMahasiswa < 1 ) or (totalMahasiswa > 50) do
  begin
    write('Total Mahasiswa : '); readln(totalMahasiswa);
  end;

  for i := 1 to totalMahasiswa do
  begin
    nilaiList[i] := -1 ;
    while (nilaiList[i] < 0 ) or (nilaiList[i] > 100 ) do
    begin
      write('Nilai Mahasiswa ', i , ' : '); readln(nilaiList[i]);
    end;

    if (nilaiList[i] < lowest) then
      lowest := nilaiList[i];
    if (nilaiList[i] > highest) then
      highest := nilaiList[i];
    average := average + nilaiList[i];
  end;
  
  average := average / totalMahasiswa;
  writeln('Nilai rata-rata : ', average:0:2);
  writeln('Nilai Tertinggi : ', highest:0:2);
  writeln('Nilai Terendah  : ', lowest:0:2);
end.
