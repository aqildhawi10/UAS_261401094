
program Soal4;
type TBarang = record
    Kode      : string[10];
    Nama      : string[30];
    Stok      : integer;
    Harga     : longint;
    NilaiStok : longint;
  end;
var
  dataBarang   : array[1..20] of TBarang;
  N, i         : integer;
  idxMax       : integer;
  perluRestock : integer;
  totalNilai   : longint;
  status       : string;

procedure TulisKiri(teks: string; lebar: integer);
var
    k: integer;
begin
    write(teks);
    for k := length(teks) + 1 to lebar do
        write(' ');
end;

begin
  write('Masukkan jumlah barang (1-20): ');
  readln(N);
  for i := 1 to N do
  begin
    writeln('Data barang ke-', i);
    write('  Kode  : '); readln(dataBarang[i].Kode);
    write('  Nama  : '); readln(dataBarang[i].Nama);
    write('  Stok  : '); readln(dataBarang[i].Stok);
    write('  Harga : '); readln(dataBarang[i].Harga);

    dataBarang[i].NilaiStok := dataBarang[i].Stok * dataBarang[i].Harga;
  end;

  totalNilai := 0;
  perluRestock := 0;
  idxMax := 1;

  writeln;
  writeln('=================== REKAP INVENTARIS ===================');
  writeln('Kode  Nama          Stok   Harga  Nilai Stok  Status');
  writeln('--------------------------------------------------------');
  for i := 1 to N do
  begin
    if dataBarang[i].Stok = 0 then
      status := 'HABIS'
    else if dataBarang[i].Stok < 10 then
      status := 'MENIPIS'
    else
      status := 'AMAN';

    if dataBarang[i].Stok < 10 then
      perluRestock := perluRestock + 1;
    totalNilai := totalNilai + dataBarang[i].NilaiStok;
    if dataBarang[i].NilaiStok > dataBarang[idxMax].NilaiStok then
      idxMax := i;

    TulisKiri(dataBarang[i].Kode, 6);
    TulisKiri(dataBarang[i].Nama, 12);
    writeln(dataBarang[i].Stok:6,
            dataBarang[i].Harga:8,
            dataBarang[i].NilaiStok:12,
            '  ', status);
  end;
  writeln('========================================================');

  writeln('Total nilai persediaan : Rp ', totalNilai);
end.    