import '../models/models.dart';

final List<WisataModel> dummyWisata = [
  WisataModel(
    id: '1',
    nama: 'Enchanting Valley',
    deskripsi:
        'Taman wisata matahari adalah taman yang terletak di cisarua, bogor. Menawarkan suasana alam yang asri dengan pengunungan yang mengelilingi taman ini, membuat suasananya menjadi sejuk dan menyegarkan. Tempat ini cocok untuk menjadi pilihan apabila seseorang sedang mencari tempat bersantai. Selain dari suasananya yang indah dan sejuk, tempat ini juga menyediakan beberapa aktivitas yang bisa dilakukan seperti, Super Wheels, Edu Animal Show, Angklung Show, Lila Show, PlayGround anak, dan Pony Ride.',
    lokasi: 'Cisarua, Bogor',
    rating: 4.2,
    jarakKm: 5,
    aktivitasList: [
      'Super Wheels',
      'Edu Animal Show',
      'Angklung Show',
      'Lila Show',
      'PlayGround',
      'Pony Ride',
    ],
  ),
  WisataModel(
    id: '2',
    nama: 'Taman Safari',
    deskripsi:
        'Taman safari adalah destinasi wisata populer di Bogor yang menawarkan pengalaman melihat satwa liar secara langsung dari kendaraan Anda. Tempat yang menyenangkan untuk keluarga.',
    lokasi: 'Cisarua, Bogor',
    rating: 4.5,
    jarakKm: 8,
    aktivitasList: ['Safari Drive', 'Baby Zoo', 'Bird Show', 'Elephant Ride'],
  ),
  WisataModel(
    id: '3',
    nama: 'Kebun Raya Bogor',
    deskripsi:
        'Kebun Raya Bogor merupakan kawasan konservasi tumbuhan yang sangat luas dan terkenal. Dibangun pada masa kolonial Belanda, kebun raya ini menjadi salah satu destinasi wisata edukatif terpopuler.',
    lokasi: 'Bogor Tengah, Bogor',
    rating: 4.7,
    jarakKm: 15,
    aktivitasList: ['Jalan-jalan', 'Foto Keluarga', 'Edukasi Botani', 'Piknik'],
  ),
];

final List<KulinerModel> dummyKuliner = [
  KulinerModel(
    id: '1',
    nama: 'bubur Ayam Cianjur',
    image: 'images/bubur_cianjur.jpeg',
    deskripsi:
        'hidangan khas yang terkenal dengan teksturnya yang lembut dan cita rasanya yang gurih. Berbeda dari bubur ayam lainnya, Bubur Ayam Cianjur disajikan dengan kuah kaldu ayam yang kental, menambah kelezatan setiap suapan. Topping seperti ayam suwir, cakwe, bawang goreng, dan kerupuk menjadikannya semakin menggugah selera. Rumah makan gantino',
    rating: 4.0,
    jarakKm: 5,
    isTopSale: true,
    menuList: [
      MenuKuliner(
        nama: 'bubur Ayam',
        image: 'images/bubur_cianjur.jpeg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Sate usus Ati Ampela',
        image: 'images/sate_usus.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Teh Manis Hangat',
        image: 'images/teh_anget.jpg',
        harga: 20000,
      ),
    ],
  ),
  KulinerModel(
    id: '2',
    nama: 'Teras Dewata - Ayam betutu khas gilimanuk bali',
    image: 'images/ayam_betutu.jpeg',
    deskripsi:
        'hidangan tradisional khas Bali berupa olahan ayam atau bebek utuh yang dimasak dengan racikan bumbu lengkap (dikenal sebagai base genep). Hidangan ini dibungkus daun pisang, lalu dipanggang atau dikukus perlahan hingga dagingnya sangat empuk dengan aroma rempah yang pekat. Kata "betutu" berasal dari bahasa Bali, yaitu gabungan kata "be" (daging) dan "tutu" dari "tunu" (bakar). ',
    rating: 3.5,
    jarakKm: 3,
    menuList: [
      MenuKuliner(
        nama: 'Ayam Kampung Betutu Kuah 1/4 Ekor ',
        image: 'images/ayambetutus4.jpg',
        harga: 47500,
      ),

      MenuKuliner(
        nama: 'Paket Nasi Ayam Betutu Kuah 1/4 Ekor',
        image: 'images/ayambetutus4.jpg',
        harga: 55000,
      ),

      MenuKuliner(
        nama: 'Ayam Betutu Bakar 1/4 Ekor',
        image: 'images/betutupanggang.jpg',
        harga: 57500,
      ),

      MenuKuliner(
        nama: 'Ayam Kampung Betutu Kuah 1 Ekor',
        image: 'images/ayambetutu.jpg',
        harga: 140000,
      ),

      MenuKuliner(nama: 'Es Kuwut', image: 'images/eskuwut.jpg', harga: 22000),

      MenuKuliner(
        nama: 'Es Tambring',
        image: 'images/tambring.jpg',
        harga: 22000,
      ),

      MenuKuliner(
        nama: 'Es Kelapa Muda',
        image: 'images/kelapamuda.jpeg',
        harga: 17000,
      ),
    ],
  ),
  KulinerModel(
    id: '3',
    nama: 'Sate kambing Haji Enda',
    image: 'images/sate_kambing.jpg',
    deskripsi:
        'hidangan tradisional Indonesia berbahan dasar daging kambing yang dipotong dadu, ditusuk dengan lidi bambu, dan dibakar di atas bara arang. Daging ini kaya protein dan zat besi, umumnya disajikan dengan siraman kecap manis, irisan bawang merah, tomat, dan kubis.',
    rating: 4.2,
    jarakKm: 6,
    isTopSale: false,
    menuList: [
      MenuKuliner(
        nama: 'Sate Kambing',
        image: 'images/sate_kambing.jpg',
        harga: 45000,
      ),

      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'images/sateayam.jpg',
        harga: 35000,
      ),

      MenuKuliner(
        nama: 'Sop kambing Kuah Susu',
        image: 'images/sopkambing.jpg',
        harga: 40000,
      ),

      MenuKuliner(
        nama: 'Es Teh Manis',
        image: 'images/teh_anget.jpg',
        harga: 5000,
      ),

      MenuKuliner(nama: 'Es Jeruk', image: 'images/esjeruk.jpg', harga: 10000),

      MenuKuliner(nama: 'Aneka Jus', image: 'images/jus.jpg', harga: 15000),
    ],
  ),
  KulinerModel(
    id: '4',
    nama: 'Nasi Goreng bandung',
    image: 'images/nasi_goreng.jpeg',
    deskripsi:
        'Nasi Goreng Bandung adalah variasi nasi goreng khas dari wilayah Parahyangan (Jawa Barat) yang identik dengan penggunaan kencur (cikur) sebagai bumbu utamanya. Berbeda dengan nasi goreng Jawa yang manis, hidangan ini memiliki cita rasa gurih, aroma rempah yang harum, dan efek hangat di perut.',
    rating: 3.8,
    jarakKm: 4,
    menuList: [
      MenuKuliner(
        nama: 'Nasi goreng Bandung',
        image: 'images/nasi_goreng.jpeg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng Ayam',
        image: 'images/nasgorayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng Kampung',
        image: 'images/migoreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng Ayam',
        image: 'images/migorengayam.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '5',
    nama: 'Mie ayam bakso putra solo cah wonogiri',
    image: 'images/mie_ayam.png',
    deskripsi:
        'Mie ayam bakso adalah hidangan populer Indonesia berupa mi kuning kenyal yang disajikan dengan topping daging ayam cincang berbumbu gurih-manis, sayuran hijau, dan siraman kuah kaldu hangat, yang disempurnakan dengan tambahan bola daging (bakso).',
    rating: 3.8,
    jarakKm: 4,
    menuList: [
      MenuKuliner(
        nama: 'Mie Ayam Bakso',
        image: 'images/miayambaso.jpeg',
        harga: 25000,
      ),

      MenuKuliner(nama: 'Bakso', image: 'images/bakso.jpg', harga: 15000),

      MenuKuliner(nama: 'Mie Ayam', image: 'images/mie_ayam.png', harga: 15000),

      MenuKuliner(
        nama: 'Teh Hangat',
        image: 'images/teh_anget.jpg',
        harga: 5000,
      ),

      MenuKuliner(
        nama: 'Es Teh manis',
        image: 'images/teh_anget.jpg',
        harga: 5000,
      ),
    ],
  ),

  //Kuliner Bogor
  KulinerModel(
    id: '1',
    nama: 'Soto Mie Bogor',
    image: 'images/sotomi.png',
    deskripsi:
        'hidangan berkuah kaldu gurih khas Kota Bogor yang memadukan mie kuning, bihun, irisan daging, dan potongan risol goreng. Kuahnya yang berwarna bening kemerahan kaya akan rempah dan kaldu daging, disajikan dengan taburan kol, tomat, emping, serta kucuran jeruk nipis dan sambal.',
    rating: 4.6,
    jarakKm: 2,
    isTopSale: true,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '2',
    nama: 'Doclang Bogor',
    image: 'images/doclang.jpg',
    deskripsi:
        'makanan tradisional legendaris asal Bogor yang sekilas mirip dengan kupat tahu atau ketoprak. Kuliner ini sangat populer sebagai menu sarapan yang mengenyangkan, terdiri dari potongan lontong, tahu goreng, kentang rebus, dan telur rebus, yang kemudian disiram bumbu kacang kental bercita rasa gurih dan manis.',
    rating: 4.3,
    jarakKm: 4,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '3',
    nama: 'Asinan Bogor',
    image: 'images/asinan.jpg',
    deskripsi:
        'hidangan khas dari Kota Bogor berupa potongan buah-buahan atau sayuran segar yang disiram dengan kuah cuka encer bercita rasa asam, manis, gurih, dan pedas. Hidangan ini sangat populer karena rasanya yang menyegarkan.',
    rating: 4.7,
    jarakKm: 3,
    isTopSale: true,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '4',
    nama: 'Laksa Bogor',
    image: 'images/laksa.jpg',
    deskripsi:
        'Laksa Bogor adalah hidangan mi tradisional khas Kota Bogor yang disajikan dengan kuah santan kuning yang kental, gurih, dan kaya rempah. Keunikan utamanya terletak pada penggunaan oncom merah serta taburan daun kemangi.',
    rating: 4.5,
    jarakKm: 5,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '5',
    nama: 'Cungkring',
    image: 'images/cungkring.png',
    deskripsi:
        'kuliner tradisional khas Bogor, Jawa Barat, berupa sate kikil dan bagian kepala sapi (seperti cungur atau bibir sapi) yang disajikan dengan potongan lontong dan siraman bumbu kacang gurih.',
    rating: 4.8,
    jarakKm: 1,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),

  KulinerModel(
    id: '6',
    nama: 'Toge Goreng',
    image: 'images/togegoreng.jpg',
    deskripsi:
        'Toge goreng khas Bogor terdiri dari campuran tauge rebus, mi kuning, tahu, dan ketupat, disiram dengan kuah gurih berbahan dasar tauco dan oncom.',
    rating: 4.4,
    jarakKm: 6,
    isKulinerBogor: true,
    menuList: [
      MenuKuliner(
        nama: 'Sate Ayam',
        image: 'assets/images/sate_ayam.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Nasi Goreng',
        image: 'assets/images/nasi_goreng.jpg',
        harga: 20000,
      ),

      MenuKuliner(
        nama: 'Mie Goreng',
        image: 'assets/images/mie_goreng.jpg',
        harga: 20000,
      ),
    ],
  ),
];

final List<AktivitasModel> dummyAktivitas = [
  AktivitasModel(
    id: '1',
    nama: 'Enchanting Valley',
    deskripsi:
        'Taman wisata matahari adalah taman yang terletak di cisarua, bogor. Menawarkan suasana alam yang asri dengan pengunungan yang mengelilingi taman ini, membuat suasananya menjadi sejuk dan menyegarkan.',
    jadwal: '09.00 dan 13.00',
    status: StatusAktivitas.berlangsung,
  ),
  AktivitasModel(
    id: '2',
    nama: 'Enchanting Valley',
    deskripsi:
        'Taman wisata matahari adalah taman yang terletak di cisarua, bogor. Menawarkan suasana alam yang asri dengan pengunungan yang mengelilingi taman ini, membuat suasananya menjadi sejuk dan menyegarkan.',
    jadwal: '09.00 dan 13.00',
    status: StatusAktivitas.belumDimulai,
  ),
  AktivitasModel(
    id: '3',
    nama: 'Enchanting Valley',
    deskripsi:
        'Taman wisata matahari adalah taman yang terletak di cisarua, bogor. Menawarkan suasana alam yang asri dengan pengunungan yang mengelilingi taman ini, membuat suasananya menjadi sejuk dan menyegarkan.',
    jadwal: '10.00 dan 14.00',
    status: StatusAktivitas.selesai,
  ),
];

final List<ReviewModel> dummyReviews = [
  ReviewModel(
    username: 'anonymous6767',
    komentar:
        'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
    sentiment: SentimentReview.puas,
  ),
  ReviewModel(
    username: 'anonymous6767',
    komentar:
        'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
    sentiment: SentimentReview.puas,
  ),
  ReviewModel(
    username: 'anonymous6767',
    komentar:
        'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
    sentiment: SentimentReview.biasa,
  ),
  ReviewModel(
    username: 'anonymous6767',
    komentar:
        'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
    sentiment: SentimentReview.kurang,
  ),
  ReviewModel(
    username: 'anonymous6767',
    komentar:
        'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
    sentiment: SentimentReview.puas,
  ),
];

final List<MateriModel> dummyMateri = [
  MateriModel(
    id: '1',
    judul: 'Enchanting Valley',
    image: 'images/EV.jpg',
    subjudul: 'Wisata Alam & Hiburan',
    deskripsiSingkat:
        'Enchanting Valley adalah taman wisata di Cisarua, Bogor yang menawarkan suasana alam pegunungan yang asri dan sejuk, cocok untuk keluarga maupun rombongan.',
    deskripsiLengkap:
        'Enchanting Valley merupakan destinasi wisata alam yang terletak di kawasan Cisarua, Kabupaten Bogor, Jawa Barat. '
        'Taman wisata ini menawarkan pengalaman yang unik dengan memadukan keindahan alam pegunungan yang asri dengan berbagai wahana hiburan interaktif. '
        'Dikelilingi oleh perbukitan hijau dan hawa yang sejuk, Enchanting Valley menjadi tempat ideal untuk melepas penat dari kesibukan kota. '
        '\n\n'
        'Dengan luas area yang cukup besar, pengunjung dapat menikmati berbagai zona wisata yang telah dirancang dengan cermat. '
        'Dari pertunjukan satwa yang edukatif hingga wahana yang memacu adrenalin, setiap sudut Enchanting Valley menyimpan pengalaman yang tak terlupakan. '
        'Tempat ini sangat direkomendasikan bagi keluarga yang ingin menghabiskan akhir pekan bersama anak-anak.',
    poinList: [
      'Super Wheels – wahana seru untuk semua usia',
      'Edu Animal Show – pertunjukan edukasi satwa',
      'Angklung Show – pertunjukan seni musik tradisional',
      'Lila Show – hiburan seni pertunjukan',
      'Playground Anak – area bermain aman dan menyenangkan',
      'Pony Ride – naik kuda poni untuk si kecil',
    ],
    seksiList: [
      MateriSeksi(
        judul: 'Lokasi & Akses',
        isi:
            'Enchanting Valley berlokasi di Jalan Raya Puncak, Cisarua, Kabupaten Bogor. '
            'Dapat ditempuh sekitar 1,5–2 jam dari pusat Jakarta melalui Tol Jagorawi keluar di pintu Ciawi, '
            'kemudian melanjutkan perjalanan ke arah Puncak. Tersedia area parkir yang luas untuk kendaraan pribadi maupun bus wisata.',
      ),
      MateriSeksi(
        judul: 'Jam Operasional & Tiket',
        isi:
            'Enchanting Valley buka setiap hari Senin–Jumat pukul 09.00–17.00 WIB, dan Sabtu–Minggu pukul 08.00–18.00 WIB. '
            'Harga tiket masuk bervariasi tergantung paket yang dipilih. Tersedia paket keluarga yang lebih ekonomis. '
            'Beberapa wahana seperti Super Wheels dan Pony Ride memerlukan tiket tambahan di luar harga masuk.',
      ),
      MateriSeksi(
        judul: 'Fasilitas',
        isi:
            'Tersedia berbagai fasilitas lengkap untuk menunjang kenyamanan pengunjung, antara lain: area parkir luas, '
            'mushola, toilet umum yang bersih, restoran dan food court, toko souvenir, serta gazebo untuk bersantai. '
            'Tersedia juga area foto dengan latar alam pegunungan yang instagramable.',
      ),
      MateriSeksi(
        judul: 'Tips Berkunjung',
        isi:
            'Sebaiknya datang di hari weekday untuk menghindari keramaian. Bawa jaket atau pakaian hangat karena suhu di Cisarua '
            'bisa cukup dingin terutama saat sore hari. Gunakan alas kaki yang nyaman untuk berjalan di area taman yang cukup luas. '
            'Beli tiket secara online untuk menghindari antrean panjang di loket.',
      ),
    ],
    infoChips: [
      'Cisarua, Bogor',
      'Rating 4.2 / 5',
      '±5 km',
      'Buka Setiap Hari',
    ],
    warnaHex: 0xFF3CC76A,
    iconCodePoint: 0xe3f2, // Icons.park_rounded
  ),
  MateriModel(
    id: '2',
    judul: 'Kuliner Khas Bogor',
    image: 'images/kuliner.png',
    subjudul: 'Wisata Gastronomi',
    deskripsiSingkat:
        'Bogor dikenal dengan kekayaan kuliner khas Sunda yang lezat dan beragam, dari sajian tradisional hingga modern yang wajib dicoba.',
    deskripsiLengkap:
        'Kota Bogor tidak hanya terkenal dengan hujannya yang sering turun dan Kebun Raya-nya yang megah, '
        'tetapi juga dengan kekayaan kuliner khas yang tak ternilai. Wisata kuliner di Bogor menawarkan pengalaman gastronomi yang autentik, '
        'memadukan cita rasa tradisional Sunda dengan bahan-bahan lokal berkualitas tinggi. '
        '\n\n'
        'Berbagai makanan khas Bogor telah dikenal hingga ke penjuru nusantara, bahkan menjadi oleh-oleh wajib yang selalu dibawa '
        'pulang oleh para wisatawan. Dari camilan ringan seperti Asinan dan Roti Unyil, hingga makanan berat seperti Soto Bogor dan Toge Goreng, '
        'semua mencerminkan kekayaan budaya kuliner Bogor yang telah berlangsung selama berabad-abad.',
    poinList: [
      'Soto Bogor – soto berkuah bening dengan isian daging sapi',
      'Asinan Bogor – camilan asam segar yang legendaris',
      'Toge Goreng – olahan taoge khas Bogor yang unik',
      'Roti Unyil – oleh-oleh roti mini ikonik Bogor',
      'Doclang – lontong khas Bogor dengan bumbu kacang',
      'Es Pala – minuman segar dari buah pala khas daerah',
    ],
    seksiList: [
      MateriSeksi(
        judul: 'Soto Bogor',
        isi:
            'Soto Bogor memiliki ciri khas kuah bening yang segar dengan isian daging sapi, tauge, dan kentang. '
            'Berbeda dengan soto dari daerah lain, Soto Bogor menggunakan bumbu rempah yang lebih ringan namun tetap kaya rasa. '
            'Biasanya disajikan dengan nasi dan emping melinjo sebagai pelengkap.',
      ),
      MateriSeksi(
        judul: 'Asinan Bogor',
        isi:
            'Asinan Bogor adalah salah satu kuliner paling ikonik dari Kota Bogor. Terdiri dari sayuran atau buah-buahan segar '
            'yang diasinkan dengan larutan cuka dan gula, kemudian disajikan dengan kuah kuning pedas manis. '
            'Asinan sayur biasanya berisi kol, sawi, tauge, dan tahu. Wajib dicoba saat berkunjung ke Bogor!',
      ),
      MateriSeksi(
        judul: 'Toge Goreng',
        isi:
            'Toge Goreng adalah makanan khas Bogor yang cukup unik karena meskipun namanya "goreng", '
            'toge ini sebenarnya tidak digoreng melainkan ditumis bersama oncom, mi kuning, dan tahu. '
            'Disajikan dengan kuah oncom yang gurih dan taburan bawang goreng, Toge Goreng menjadi sarapan favorit warga Bogor.',
      ),
      MateriSeksi(
        judul: 'Roti Unyil',
        isi:
            'Roti Unyil adalah roti mungil berukuran sekitar 3–5 cm yang menjadi oleh-oleh khas Bogor paling populer. '
            'Tersedia dalam berbagai varian rasa mulai dari cokelat, keju, abon, hingga daging. '
            'Teksturnya lembut dengan isi yang melimpah. Dapat ditemukan di berbagai toko oleh-oleh di sepanjang Jalan Sudirman Bogor.',
      ),
    ],
    infoChips: ['Seluruh Kota Bogor', 'Kuliner Lokal', 'Wajib Dicoba', 'Halal'],
    warnaHex: 0xFFF5A623,
    iconCodePoint: 0xe56c, // Icons.restaurant_rounded
  ),
  MateriModel(
    id: '3',
    judul: 'Wisata Wilayah Bogor',
    image: 'images/Wbogor.jpg',
    subjudul: 'Destinasi Populer di Bogor',
    deskripsiSingkat:
        'Wilayah Bogor menyimpan beragam destinasi wisata menarik mulai dari wisata alam, budaya, hingga edukasi yang cocok untuk semua kalangan.',
    deskripsiLengkap:
        'Kabupaten dan Kota Bogor merupakan salah satu destinasi wisata paling populer di Jawa Barat. '
        'Letaknya yang strategis berdekatan dengan Jakarta dan dikelilingi oleh pegunungan menjadikan Bogor '
        'sebagai tujuan wisata favorit bagi warga ibu kota maupun wisatawan dari seluruh Indonesia. '
        '\n\n'
        'Keberagaman jenis wisata yang ditawarkan menjadi keunggulan utama Bogor. Mulai dari wisata alam seperti air terjun dan danau, '
        'wisata budaya dan sejarah, wisata edukasi, hingga wisata keluarga—semuanya tersedia di sini. '
        'Iklim yang sejuk karena ketinggian dan curah hujan yang tinggi membuat Bogor menjadi "kota hujan" '
        'yang tetap nyaman untuk dijelajahi sepanjang tahun.',
    poinList: [
      'Kebun Raya Bogor – kawasan konservasi tumbuhan bersejarah',
      'Taman Safari Indonesia – wisata satwa liar langsung dari kendaraan',
      'Gunung Salak – destinasi pendakian dan wisata alam',
      'Curug Nangka – air terjun alami di tengah hutan tropis',
      'Situ Gunung – danau dengan pemandangan pegunungan memukau',
      'Puncak Bogor – kawasan wisata populer dengan udara sejuk',
    ],
    seksiList: [
      MateriSeksi(
        judul: 'Kebun Raya Bogor',
        isi:
            'Kebun Raya Bogor adalah kawasan konservasi tumbuhan seluas 87 hektare yang didirikan pada tahun 1817 oleh pemerintah kolonial Belanda. '
            'Di dalamnya terdapat lebih dari 15.000 spesimen tumbuhan dari berbagai penjuru dunia. '
            'Selain sebagai tempat penelitian botani, Kebun Raya juga menjadi destinasi wisata edukatif yang sangat populer, '
            'termasuk menjadi lokasi Istana Bogor yang bersejarah.',
      ),
      MateriSeksi(
        judul: 'Taman Safari Indonesia',
        isi:
            'Taman Safari Indonesia di Cisarua adalah salah satu taman safari terbesar di Asia Tenggara. '
            'Pengunjung dapat melihat ratusan jenis satwa liar dari dalam kendaraan pribadi yang melintas melalui zona safari. '
            'Tersedia juga Baby Zoo, Bird Show, Elephant Show, dan berbagai wahana hiburan lainnya. '
            'Taman Safari juga aktif dalam program konservasi satwa langka Indonesia.',
      ),
      MateriSeksi(
        judul: 'Kawasan Puncak',
        isi:
            'Kawasan Puncak merupakan destinasi wisata pegunungan yang paling populer di sekitar Bogor. '
            'Terletak di ketinggian sekitar 1.500 mdpl, kawasan ini menawarkan udara segar, pemandangan kebun teh yang hijau membentang, '
            'serta berbagai villa dan resort untuk menginap. Puncak Pass menjadi spot foto favorit dengan latar pegunungan yang menakjubkan.',
      ),
      MateriSeksi(
        judul: 'Wisata Air Terjun',
        isi:
            'Bogor memiliki banyak air terjun yang tersembunyi di balik hutan tropisnya. Curug Nangka di Tamansari menawarkan '
            'trek hiking yang menantang sebelum tiba di air terjun yang jernih. Curug Ciampea dan Curug Leuwi Hejo juga '
            'menjadi pilihan populer bagi pecinta alam yang ingin menikmati kesegaran air alam di tengah hutan.',
      ),
    ],
    infoChips: [
      'Alam & Budaya',
      'Keluarga & Umum',
      'Edukasi',
      'Beragam Pilihan',
    ],
    warnaHex: 0xFF1E7A40,
    iconCodePoint: 0xe1d5, // Icons.explore_rounded
  ),
];
