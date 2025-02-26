import 'package:flutter/material.dart';

class PaginationWidget extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final Function(int) onPageChanged;

  PaginationWidget({
    required this.totalPages,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Tombol "prev" hanya aktif jika halaman saat ini bukan halaman pertama
        IconButton(
          onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
          icon: Icon(Icons.arrow_back),
        ),
        // Menampilkan grup halaman
        ...List.generate(
          (totalPages / 5).ceil(), // Jumlah grup halaman
          (index) {
            return Row(
              children: List.generate(
                5, // Jumlah maksimal tombol halaman dalam satu grup
                (pageIndex) {
                  final pageNumber = index * 5 + pageIndex + 1;
                  // Menampilkan nomor halaman hanya jika halaman tersebut ada
                  return pageNumber <= totalPages
                      ? IconButton(
                          onPressed: () => onPageChanged(pageNumber),
                          icon: Text(
                            pageNumber.toString(),
                            style: TextStyle(
                              color: pageNumber == currentPage ? Colors.red : Colors.black,
                            ),
                          ),
                        )
                      : SizedBox(); // Jika halaman tidak ada, tidak ditampilkan
                },
              ),
            );
          },
        ),
        // Tombol "next" hanya aktif jika halaman saat ini bukan halaman terakhir
        IconButton(
          onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
          icon: Icon(Icons.arrow_forward),
        ),
      ],
    );
  }
}
