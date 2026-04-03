import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  runApp(MaterialApp(
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {'title': '99 Untuk Tuhanku', 'author': 'Emha Ainun Najib', 'description': 'Ungkapan spiritual yang mendalam berupa rangkaian doa, refleksi, dan perenungan diri kepada Allah SWT. Penulis menuangkan pergulatan batin dalam menghadapi kehidupan modern yang penuh dengan tekanan budaya, politik, dan persaingan, yang dirasa semakin menjauh dari nilai-nilai ketuhanan. Melalui gaya bahasa puitis, buku ini memadukan unsur doa, puisi, dan pertobatan, sekaligus terinspirasi dari tradisi keagamaan lokal seperti dziba’an, terbangan, dan tilawatil Quran. Karya ini menjadi perjalanan batin untuk menemukan kembali jati diri, mendekatkan diri kepada Tuhan, serta menjadikan hidup sebagai bentuk ibadah yang utuh dan abadi.', 'file': 'assets/buku/99UntukTuhanku.pdf'},
    {'title': 'Asal Bangsa Nusantara', 'author': 'Prof. Dr. Sudjono D. Pusponegoro', 'description': 'Perjalanan penelitian seorang ahli bahasa dalam mengkaji asal-usul dan perkembangan bahasa Indonesia melalui perbandingan dengan berbagai bahasa di Asia Tenggara. Dimulai sejak akhir 1950-an, penulis menghadapi berbagai keterbatasan, namun tetap mengumpulkan data dan mempelajari bahasa seperti Campa, Jarai, Khasi, hingga Mon.Melalui penelitian lintas negara dan dukungan dari berbagai pihak, penulis menemukan bahwa bahasa Indonesia mengandung banyak unsur lama yang berasal dari berbagai bahasa di kawasan Asia. Kajian ini tidak hanya membahas aspek kebahasaan, tetapi juga mengaitkannya dengan sejarah, budaya, dan identitas bangsa Indonesia. Buku ini memberikan wawasan bahwa memahami bahasa berarti memahami akar budaya dan jati diri bangsa, serta menegaskan pentingnya keberagaman bahasa dalam semangat persatuan Indonesia.', 'file': 'assets/buku/AsalBangsaNusantara.pdf'},
    {'title': 'Babad Tanah Jawi', 'author': 'Ngabehi Kertapradja', 'description': 'Serat Babad Tanah Jawi merupakan naskah penting yang menjadi rujukan utama dalam kajian sejarah kerajaan-kerajaan di Jawa, khususnya Mataram Islam. Meskipun mengandung unsur mitos dan pengkultusan, sebagian isinya tetap dianggap memiliki nilai historis, terutama pada periode Pajang hingga Mataram Kartasura. Ditulis dalam berbagai versi sejak abad ke-18, karya ini memiliki dua sumber utama, yakni versi Carik Braja atas perintah Paku Buwana III dan versi Pangeran Adilangu II. Naskah ini kemudian mengalami pengolahan ulang ke dalam bentuk prosa oleh J.J. Meinsma, sehingga lebih mudah dipahami dan dikenal luas hingga saat ini. Buku ini menghadirkan perpaduan antara sejarah, budaya, dan sastra Jawa yang mencerminkan perjalanan panjang peradaban di tanah Jawa.', 'file': 'assets/buku/BabadTanahJawi.pdf'},
    {'title': 'Cerita Rakyat Bumi Lancang', 'author': 'Agus Sri Danardana', 'description': '21 Cerita Rakyat Bumi Lancang Kuning menghadirkan kumpulan cerita rakyat dari Provinsi Riau yang sarat akan nilai budaya dan kearifan lokal. Buku ini disusun sebagai upaya untuk meningkatkan minat baca masyarakat sekaligus melestarikan warisan budaya Indonesia di tengah maraknya cerita asing. Bahasa yang sederhana dan penyajian yang menarik, buku ini cocok untuk berbagai kalangan pembaca. Kehadirannya diharapkan dapat memperkenalkan kembali kekayaan cerita nusantara serta memperkuat jati diri bangsa melalui kisah-kisah tradisional yang penuh makna.', 'file': 'assets/buku/CeritaRakyatBumiLancang.pdf'},
    {'title': 'Cerpen Artologi', 'author': 'R. R. Wandini, M. Pd.I, Rachbel, Yura, Mayra.', 'description': 'Antologi Cerpen Inspiratif: 18 Cerita Menggugah merupakan kumpulan cerita pendek karya mahasiswa yang lahir dari semangat berbagi pengalaman dan inspirasi. Diprakarsai oleh Rora Rizky Wandini, buku ini menghadirkan beragam kisah dengan tema kehidupan yang dekat dengan realitas sehari-hari. Disajikan dengan bahasa ringan dan mudah dipahami, setiap cerpen dalam buku ini berdiri sendiri sehingga dapat dinikmati secara bebas, baik berurutan maupun acak. Karya ini tidak hanya menghibur, tetapi juga memberikan pelajaran hidup yang bermakna bagi para pembaca, khususnya pecinta cerpen.', 'file': 'assets/buku/CerpenArtologi.pdf'},
    {'title': 'Kebangkitan Mataram', 'author': 'Dr. H. J. De Graaf', 'description': 'Terjemahan karya klasik tentang sejarah Jawa yang mengkaji kerajaan-kerajaan seperti Mataram dengan pendekatan kritis terhadap sumber-sumber tradisional, termasuk babad. Penulis tidak hanya menyajikan cerita sejarah, tetapi juga menganalisis unsur mitos dan legenda yang selama ini dianggap sebagai fakta. memanfaatkan berbagai sumber Jawa dan Eropa, buku ini memberikan perspektif baru dalam memahami sejarah Indonesia, khususnya dalam membedakan antara fakta historis dan konstruksi budaya. Karya ini menjadi kontribusi penting bagi pengembangan kajian sejarah dan budaya Jawa, serta membuka ruang diskusi bagi peneliti dan pembaca yang tertarik pada sejarah kritis.', 'file': 'assets/buku/KebangkitanMataram.pdf'},
    {'title': 'Borobudur Peninggalan Nabi Sulaiman', 'author': 'KH. Fahmi Basya', 'description': 'Interpretasi unik dan kontroversial mengenai kisah Nabi Sulaiman yang disebut dalam Al-Qur’an, khususnya tentang Lembah Semut dan pemindahan singgasana Ratu Saba’. Penulis mencoba mengaitkan kisah tersebut dengan keberadaan bangunan bersejarah di Indonesia, seperti Candi Borobudur, serta mengemukakan pandangan bahwa beberapa bagian bangunan tersebut memiliki keterkaitan dengan peristiwa luar biasa di masa lampau. Pendekatan interpretatif, buku ini juga membahas kemungkinan peran jin dalam penciptaan karya seni dan arsitektur, sebagaimana disebut dalam Al-Qur’an. Karya ini mengajak pembaca untuk melihat sejarah, agama, dan misteri budaya dari sudut pandang yang berbeda dan memancing rasa ingin tahu terhadap warisan peradaban.', 'file': 'assets/buku/SejarahBorobudur.pdf'},
    {'title': 'Meriam Majapahit', 'author': 'Muhammad Avereos', 'description': 'Penelitian ini bertujuan untuk menelusuri asal-usul dan bentuk meriam cetbang pada masa Majapahit. Selama ini, cetbang sering disebut sebagai senjata yang berkembang dari teknologi bubuk mesiu Mongol yang dibawa saat serangan Mongol ke Jawa. Namun, penelitian ini menunjukkan adanya perbedaan signifikan antara senjata Mongol dengan cetbang yang dikenal sebagai meriam putar dengan sistem isi belakang. Melalui kajian filologi, penelusuran istilah dalam bahasa Jawa Kuno, serta perbandingan dengan jenis meriam dari berbagai belahan dunia, penelitian ini memberikan pemahaman yang lebih mendalam mengenai perkembangan teknologi persenjataan di masa Majapahit.', 'file': 'assets/buku/MeriamMajapahit.pdf'},
    {'title': 'Peribahasa Jawa', 'author': 'A. Triyono, Wedhawati, S. Widati, R. Indriani, S. Arifin', 'description': 'Peribahasa dalam Bahasa Jawa merupakan hasil penelitian yang mengkaji kekayaan peribahasa Jawa sebagai bagian penting dari tradisi literasi dan budaya. Buku ini menyajikan klasifikasi serta analisis peribahasa berdasarkan struktur, gaya bahasa, makna, dan pesan yang terkandung di dalamnya. Disusun sebagai upaya pelestarian dan pengembangan literasi, karya ini tidak hanya menjadi sumber pengetahuan kebahasaan, tetapi juga mencerminkan nilai-nilai kearifan lokal yang penting bagi kehidupan masyarakat. Diharapkan buku ini bermanfaat bagi penelitian, pendidikan, serta penguatan budaya literasi di Indonesia.', 'file': 'assets/buku/PeribahasaJawa.pdf'},
    {'title': 'Pewayangan Mahabarata', 'author': 'Sri Guritno', 'description': 'Nilai-nilai budaya yang terkandung dalam kisah pewayangan epos Mahabharata, dengan fokus pada tokoh-tokoh seperti Yudistira, Parasara, Wyasa, Santanu, Bhisma, dan Drona. Melalui analisis karakter dan peran mereka, buku ini mengungkap nilai-nilai moral, keikhlasan, serta integritas yang relevan dalam pembentukan watak manusia. Karya ini bertujuan memperkaya wawasan budaya sekaligus memberikan inspirasi dalam membangun karakter bangsa yang berlandaskan nilai-nilai luhur. Meskipun bersifat pengenalan, buku ini diharapkan dapat menjadi referensi bermanfaat bagi pembaca dan pemerhati budaya.', 'file': 'assets/buku/PewayanganMahabarata.pdf'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    filePath: books[index]['file']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String filePath;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.filePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(
                description,
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Back'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ReadingBookFile(filePath: filePath),
                        ),
                      );
                    },
                    child: Text('Read the book'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatefulWidget {
  final String filePath;

  ReadingBookFile({required this.filePath});

  @override
  _ReadingBookFileState createState() => _ReadingBookFileState();
}

class _ReadingBookFileState extends State<ReadingBookFile> {
  String? localPath;

  @override
  void initState() {
    super.initState();
    loadPDF();
  }

  Future<void> loadPDF() async {
    final dir = await getApplicationDocumentsDirectory();
    final file =
        File("${dir.path}/${widget.filePath.split('/').last}");

    final data = await rootBundle.load(widget.filePath);
    final bytes = data.buffer.asUint8List();

    await file.writeAsBytes(bytes, flush: true);

    setState(() {
      localPath = file.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reading Book"),
      ),
      body: localPath == null
          ? Center(child: CircularProgressIndicator())
          : PDFView(
              filePath: localPath!,
            ),
    );
  }
}