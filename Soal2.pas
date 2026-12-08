program Soal2;
uses crt;
type Tomzet = array[1..30] of integer;
var
    n,i,nilaitinggi,haritinggi : integer;
    total : longint;
    omzet : Tomzet;
    rata2: real;
begin
    clrscr;
    write('Masukkan hari : ');
    readln(n);

    for i := 1 to n do
    begin
        write('Penjualan Hari ke ', i,' : ');
        readln(omzet[i]);
    end;

    total := 0;
    nilaitinggi := omzet[1]; haritinggi := 1;
    for i := 1 to n do
    begin
        total := total + omzet[i];
        if omzet[i] > nilaitinggi then
        begin
            nilaitinggi := omzet[i];
            haritinggi :=i;
        end;
        rata2 := total/n;
    end;

    writeln('Total penjualan : ',total);
    writeln('Rata-rata penjualan : ',rata2:0:2);
    writeln('Nilai omzet tertinggi : ',nilaitinggi,' hari ke ',haritinggi);
end.