program Soal4;
type
  TMahasiswa = record
    NIM : string;
    Nama : string;
    Tugas : real;
    UAS : real;
    NilaiAkhir : real;
  end;
var
  listDataMahasiswa : array[1..30] of TMahasiswa;
  N : integer;
  i : integer;
begin
  N := 0;
  while ( N < 1 ) or ( N > 30 ) do
  begin
    write('Total Mahasiswa : '); readln(N);
  end;

  for i := 1 to N do
  begin
    writeln('Mahasiswa 1',#10);
    write('NIM Mahasiswa : '); readln(listDataMahasiswa[i].NIM);
    write('Nama Mahasiswa : '); readln(listDataMahasiswa[i].Nama);

    listDataMahasiswa[i].Tugas := -1;
    while (listDataMahasiswa[i].Tugas < 0) or (listDataMahasiswa[i].Tugas > 100) do
    begin
      write('Nilai Tugas : '); readln(listDataMahasiswa[i].Tugas);
    end;

    listDataMahasiswa[i].UAS:= -1;
    while (listDataMahasiswa[i].UAS < 0) or (listDataMahasiswa[i].UAS > 100) do
    begin
      write('Nilai UAS : '); readln(listDataMahasiswa[i].UAS);
    end;
    listDataMahasiswa[i].NilaiAkhir := ( listDataMahasiswa[i].Tugas * 0.4 ) + ( listDataMahasiswa[i].UAS * 0.6 );
  end;

  writeln();
  for i := 1 to N do
  begin
    if (listDataMahasiswa[i].NilaiAkhir >= 65) then
      writeln(listDataMahasiswa[i].Nama,' : ','LULUS')
    else
      writeln(listDataMahasiswa[i].Nama,' : ','TIDAK LULUS');

  end;
end.
