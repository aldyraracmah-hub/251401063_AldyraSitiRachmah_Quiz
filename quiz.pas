program kasir;
uses crt;

const
  hargaMinyak = 20000;
  hargaBeras  = 25000;
  hargaGula   = 18000;
  hargaKecap  = 15000;
  hargaTelur  = 3000;

var
  kode, jumlah, metode: integer;
  harga, subtotal: longint;
  totalBelanja, pajak, potongan, potonganPembayaran, totalAkhir: longint;
  member: char;
  mp: string;

begin
  clrscr;
  writeln('=== Daftar Harga Barang ===');
  writeln('1. Minyak = Rp', hargaMinyak);
  writeln('2. Beras  = Rp', hargaBeras);
  writeln('3. Gula   = Rp', hargaGula);
  writeln('4. Kecap  = Rp', hargaKecap);
  writeln('5. Telur  = Rp', hargaTelur);
  writeln;

  totalBelanja := 0;


  repeat
    write('Masukkan kode barang (1-5), 0 untuk selesai: ');
    readln(kode);

    if kode = 0 then break;

    if (kode < 1) or (kode > 5) then
    begin
      writeln('Kode tidak valid!');
      continue;
    end;

    write('Jumlah barang: ');
    readln(jumlah);

    case kode of
      1: harga := hargaMinyak;
      2: harga := hargaBeras;
      3: harga := hargaGula;
      4: harga := hargaKecap;
      5: harga := hargaTelur;
    end;

    subtotal := harga * jumlah;
    totalBelanja := totalBelanja + subtotal;

    writeln('Ditambahkan: ', jumlah, ' x Rp', harga, ' = Rp', subtotal);
    writeln('Total sementara: Rp', totalBelanja);
    writeln;
  until false;

  if totalBelanja = 0 then
  begin
    writeln('Tidak ada barang dibeli.');
    readln;
    exit;
  end;

  write('Apakah Anda member? (y/n): ');
  readln(member);

  if (member = 'y') or (member = 'Y') then
    pajak := 0
  else
    pajak := totalBelanja div 10; // 10% pajak

  if totalBelanja > 200000 then
    potongan := 15000
  else
    potongan := 0;

  writeln;
  writeln('Metode Pembayaran:');
  writeln('1. QRIS  = potongan Rp10.000');
  writeln('2. Debit = potongan Rp15.000');
  writeln('3. Tunai = potongan Rp5.000');
  write('Pilih metode (1-3): ');
  readln(metode);

  case metode of
    1: begin potonganPembayaran := 10000; mp := 'QRIS'; end;
    2: begin potonganPembayaran := 15000; mp := 'Debit'; end;
    3: begin potonganPembayaran := 5000;  mp := 'Tunai'; end;
  else
    begin
      potonganPembayaran := 0;
      mp := 'Tidak valid';
    end;
  end;

  totalAkhir := totalBelanja + pajak - potongan - potonganPembayaran;

  writeln;
  writeln(' RINCIAN PEMBAYARAN');
  writeln('Total Belanja         : Rp', totalBelanja);
  writeln('Pajak                 : Rp', pajak);
  writeln('Potongan Belanja      : Rp', potongan);
  writeln('Potongan Pembayaran (', mp, '): Rp', potonganPembayaran);
  writeln('Total yang Harus Dibayar: Rp', totalAkhir);
  
end.
