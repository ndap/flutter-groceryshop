# Struktur Folder Grocery Shop App

## Models

Folder `models/` berisi definisi model data yang digunakan dalam aplikasi:

- `product.dart` - Berisi class `ProductItem` dan `CategoryItem`

## Services

Folder `services/` berisi service layer untuk mengelola data:

- `dummy_data_service.dart` - Service untuk menyediakan data dummy categories dan products

## Widgets

Folder `widgets/` berisi komponen UI yang dapat digunakan kembali:

- `custom_bottom_nav_bar.dart` - Widget bottom navigation bar yang reusable

## Screen

Folder `screen/` berisi halaman-halaman aplikasi:

- `home/` - Halaman utama aplikasi
- `auth/` - Halaman autentikasi (login, register, onboarding)
- `cart/` - Halaman keranjang belanja
- `product/` - Halaman detail produk

## Core

Folder `core/` berisi konfigurasi dan konstanta:

- `constants.dart` - Konstanta warna dan tema aplikasi

## Routes

Folder `routes/` berisi konfigurasi routing aplikasi:

- `app_routes.dart` - Definisi route aplikasi

## Providers

Folder `providers/` berisi state management menggunakan Provider pattern.
