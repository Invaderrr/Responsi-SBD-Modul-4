# Smart Library API - Kelompok 56

API Perpustakaan Cerdas dengan Express.js, PostgreSQL (Neon), dan deployment ke Vercel.

## Endpoint Baru: Top 3 Peminjam

### `GET /api/loans/top-borrowers`

Mengembalikan daftar **Top 3 Peminjam** dengan rincian lengkap.

#### Response Format (JSON)

```json
{
  "message": "Top 3 peminjam berhasil diambil",
  "data": [
    {
      "id": 1,
      "full_name": "Nama Anggota",
      "email": "anggota@email.com",
      "member_type": "premium",
      "joined_at": "2024-01-01T00:00:00.000Z",
      "total_loans": "15",
      "last_loan_date": "2024-12-01T00:00:00.000Z",
      "favorite_book": "Judul Buku Favorit"
    }
  ]
}
```

#### Kriteria Output

| Field | Deskripsi |
|-------|-----------|
| `id` | ID anggota |
| `full_name` | Nama lengkap anggota |
| `email` | Email anggota |
| `member_type` | Tipe keanggotaan |
| `joined_at` | Tanggal bergabung |
| `total_loans` | Jumlah total transaksi peminjaman |
| `last_loan_date` | Tanggal terakhir melakukan peminjaman |
| `favorite_book` | Judul buku yang paling sering dipinjam |

## Setup & Deployment

### Environment Variables

Buat file `.env` dengan isi:

```env
DATABASE_URL=postgresql://username:password@host.neon.tech/database?sslmode=require
PORT=3000
```

### Deploy ke Vercel

```bash
vercel --prod
```

### Push ke GitHub

```bash
git remote add origin https://github.com/username/smart-libraryapi-kel56.git
git push -u origin master
```

## Tech Stack

- Node.js + Express.js
- PostgreSQL (Neon)
- Vercel (Deployment)

