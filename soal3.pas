program Soal3;
function HitungNilaiAkhir(tugas, uas : real): real;
begin
  HitungNilaiAkhir := (tugas * 0.4) + (uas * 0.6);
end;

procedure CekKelulusan(nama:string; nilai : real);
begin
  writeln(#10,nama);
  write('STATUS : ');
  if ( nilai >= 65 ) then
    write('LULUS')
  else
    writeln('TIDAK LULUS');
end;

var 
  nilaiTugas, UAS : real;
  namaMahasiswa : string;
begin
  write('Nama Mahasiswa : '); readln(namaMahasiswa);
  nilaiTugas := -1;
  UAS := -1;
  while ( nilaiTugas < 0 ) or ( nilaiTugas > 100 ) do
  begin
    write('Nilai Tugas : '); readln(nilaiTugas);
  end;

  while ( UAS < 0 ) or ( UAS > 100 ) do
  begin
    write('Nilai UAS : '); readln(UAS);
  end;
  
  CekKelulusan(namaMahasiswa,HitungNilaiAkhir(nilaiTugas, UAS));
end.
