program Soal3;
uses crt;

function HitungDiskon(total : longint) : longint;
begin
  if total >= 200000 then
    HitungDiskon := round(total * 0.1)
  else
    HitungDiskon := 0;
end;

procedure CetakStruk;
var
  namabarang : string;
  total, diskon, totalBayar : longint;
begin
  write('Nama barang      : '); readln(namabarang);
  write('Masukkan harga   : '); readln(total);
  
  diskon := HitungDiskon(total);
  totalBayar := total - diskon;
  
  writeln;
  writeln('--- STRUK PEMBAYARAN ---');
  writeln('Nama Barang      : ', namabarang);
  writeln('Harga Awal       : Rp ', total);
  writeln('Diskon (10%)     : Rp ', diskon);
  writeln('Total Bayar      : Rp ', totalBayar);
end;

begin
  clrscr;
  CetakStruk;
  readln;
end.
