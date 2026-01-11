# Implementation Plan

- [ ] 1. Setup Flutter web project dan struktur folder





  - Buat Flutter project baru dengan web support enabled
  - Buat struktur folder sesuai design: core/, models/, providers/, screens/, widgets/
  - Setup pubspec.yaml dengan dependencies: provider/riverpod, go_router, shared_preferences, url_launcher
  - _Requirements: 7.1, 7.2_

- [x] 2. Implementasi core constants dan theme











  - [x] 2.1 Buat app_colors.dart dengan color scheme hijau dan orange

    - Define primary green color (#4CAF50)
    - Define secondary orange color (#FF9800)
    - Define accent, background, dan text colors
    - _Requirements: 7.4_
  
  - [x] 2.2 Buat app_strings.dart untuk semua text constants


    - Define nama restoran "BMW FOOD AND DRINK"
    - Define promo message "Gratis Ongkir dengan Minimal 2 Pembelian"
    - Define label untuk buttons dan navigation
    - _Requirements: 3.2_
  
  - [x] 2.3 Buat app_theme.dart dengan Material Design 3 theme











    - Implement theme dengan color scheme yang sudah didefinisikan
    - Setup typography untuk headers dan body text
    - Configure button styles dan input decoration
    - _Requirements: 7.4_
  

  - [x] 2.4 Buat delivery_platforms.dart dengan data platform delivery

    - Define GoFood deep link dan web URL
    - Define GrabFood deep link dan web URL
    - Define ShopeeFood deep link dan web URL
    - _Requirements: 5.1, 5.2, 5.3_

- [x] 3. Implementasi data models







































  - [x] 3.1 Buat MenuCategory model




    - Implement class dengan properties: id, name, icon, items
    - Add toJson dan fromJson methods
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5_
  

  - [x] 3.2 Buat MenuItem model













    - Implement class dengan properties: id, name, description, price, imageUrl, categoryId
    - Add toJson dan fromJson methods
    - Add price formatting method (Rp XX.XXX)
    - _Requirements: 1.7_
  

  - [x] 3.3 Buat CateringOrder model








    - Implement class dengan properties: customerName, phoneNumber, email, numberOfPortions, deliveryDate, deliveryTime, deliveryAddress, notes, selectedMenuItems
    - Add validation methods untuk setiap field
    - Add toJson method untuk data submission
    - _Requirements: 6.3, 6.4, 6.5_

- [ ] 4. Buat sample menu data
  - [ ] 4.1 Buat file menu_data.dart dengan hardcoded menu
    - Create list untuk kategori "Nasi Goreng" dengan minimal 3 items
    - Create list untuk kategori "Aneka Mi" dengan minimal 3 items
    - Create list untuk kategori "Capcay" dengan minimal 2 items
    - Create list untuk kategori "Fu Yung Hai" dengan minimal 2 items
    - Create list untuk kategori "Aneka Olahan Ayam" dengan minimal 3 items
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7_

- [ ] 5. Implementasi providers untuk state management
  - [ ] 5.1 Buat MenuProvider
    - Implement provider untuk manage menu categories dan selected category
    - Add method untuk filter items by category
    - Add method untuk get all categories
    - _Requirements: 1.6_
  
  - [ ] 5.2 Buat PopupProvider
    - Implement provider dengan shared_preferences integration
    - Add method untuk check apakah popup sudah ditampilkan
    - Add method untuk mark popup as shown
    - Add method untuk reset popup state (untuk testing)
    - _Requirements: 3.1, 3.4_

- [ ] 6. Implementasi utility helpers
  - [ ] 6.1 Buat url_helper.dart
    - Implement function untuk launch URL dengan url_launcher
    - Add platform detection (mobile vs desktop)
    - Add deep link handling dengan fallback ke web URL
    - Add error handling dan logging
    - _Requirements: 5.4, 5.5, 5.6_

- [ ] 7. Implementasi reusable widgets
  - [ ] 7.1 Buat AppBarWidget
    - Implement custom app bar dengan logo BMW FOOD AND DRINK
    - Add navigation menu items (Home, Menu, About Us, Catering)
    - Implement responsive behavior (hamburger menu untuk mobile)
    - _Requirements: 2.4, 7.4_
  
  - [ ] 7.2 Buat MenuCard widget
    - Implement card untuk display menu item
    - Show image placeholder, nama, deskripsi, dan harga
    - Add tombol "Pesan" dengan styling yang jelas
    - Implement responsive sizing
    - _Requirements: 1.7, 4.1, 4.3_
  
  - [ ] 7.3 Buat CategoryTabs widget
    - Implement horizontal scrollable tabs untuk categories
    - Show semua 5 kategori menu
    - Add selected state styling
    - Handle category selection
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6_
  
  - [ ] 7.4 Buat DeliveryPlatformButtons widget
    - Implement buttons untuk GoFood, GrabFood, ShopeeFood
    - Add logo/icon untuk setiap platform
    - Integrate dengan url_helper untuk launch URLs
    - Add error handling dengan snackbar
    - _Requirements: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6_
  
  - [ ] 7.5 Buat PromoPopup widget
    - Implement modal dialog dengan semi-transparent overlay
    - Show promo message "Gratis Ongkir dengan Minimal 2 Pembelian"
    - Add close button (X)
    - Add optional CTA button "Pesan Sekarang"
    - Implement auto-dismiss setelah 10 detik
    - _Requirements: 3.1, 3.2, 3.3_
  
  - [ ] 7.6 Buat CateringForm widget
    - Implement form dengan semua required fields
    - Add text fields untuk nama, phone, email, address
    - Add number input untuk jumlah porsi
    - Add date picker dan time picker
    - Add multi-select untuk menu items
    - Implement real-time validation
    - Add submit button dengan loading state
    - _Requirements: 6.2, 6.3, 6.4, 6.5, 6.6_

- [ ] 8. Implementasi Home Screen
  - [ ] 8.1 Buat home_screen.dart
    - Implement hero section dengan gambar dan tagline
    - Add quick access grid untuk menu categories
    - Integrate DeliveryPlatformButtons widget
    - Add footer dengan informasi kontak
    - Implement responsive layout (mobile/tablet/desktop)
    - _Requirements: 7.1, 7.2, 7.3, 7.4_
  
  - [ ] 8.2 Integrate PromoPopup dengan PopupProvider
    - Check popup state saat screen load
    - Show popup jika belum pernah ditampilkan
    - Update popup state setelah ditutup
    - _Requirements: 3.1, 3.4_

- [ ] 9. Implementasi Menu Screen
  - [ ] 9.1 Buat menu_screen.dart
    - Integrate CategoryTabs widget
    - Implement grid/list view untuk menu items
    - Use MenuCard widget untuk setiap item
    - Connect dengan MenuProvider untuk data
    - Implement responsive grid (1/2/3 columns)
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7_
  
  - [ ] 9.2 Implement order action untuk tombol "Pesan"
    - Add onPressed handler untuk tombol "Pesan"
    - Show snackbar atau dialog untuk konfirmasi
    - (Placeholder untuk future shopping cart integration)
    - _Requirements: 4.1, 4.2, 4.3_

- [ ] 10. Implementasi About Us Screen
  - [ ] 10.1 Buat about_screen.dart
    - Implement header dengan judul "Tentang BMW FOOD AND DRINK"
    - Add section untuk latar belakang restoran (sample text)
    - Add section untuk sejarah awal berdirinya (sample text)
    - Add image gallery atau foto restoran (placeholders)
    - Add informasi kontak dan lokasi
    - Implement responsive layout
    - _Requirements: 2.1, 2.2, 2.3, 2.4_

- [ ] 11. Implementasi Catering Screen
  - [ ] 11.1 Buat catering_screen.dart
    - Integrate CateringForm widget
    - Add header dengan informasi catering service
    - Implement form submission handler
    - Show success message setelah submit
    - Add validation error handling
    - _Requirements: 6.1, 6.2, 6.6_

- [ ] 12. Setup routing dan navigation
  - [ ] 12.1 Configure go_router
    - Define routes untuk home, menu, about, catering screens
    - Setup initial route ke home screen
    - Add navigation transitions
    - _Requirements: 2.4, 7.4_
  
  - [ ] 12.2 Integrate routing dengan AppBarWidget
    - Connect navigation menu items dengan routes
    - Highlight active route
    - Handle navigation dari berbagai widgets
    - _Requirements: 2.4, 7.4_

- [ ] 13. Setup main.dart dan app.dart
  - [ ] 13.1 Configure main.dart
    - Initialize shared_preferences
    - Setup provider/riverpod
    - Run app dengan proper configuration
    - _Requirements: 7.1, 7.2_
  
  - [ ] 13.2 Buat app.dart dengan MaterialApp
    - Apply app theme
    - Configure router
    - Setup providers
    - Add app title "BMW FOOD AND DRINK"
    - _Requirements: 7.1, 7.2, 7.3, 7.4_

- [ ] 14. Implement responsive design adjustments
  - [ ] 14.1 Add responsive breakpoints helper
    - Create utility untuk detect screen size
    - Define breakpoints: mobile (<600px), tablet (600-1024px), desktop (>1024px)
    - _Requirements: 7.1, 7.2, 7.3_
  
  - [ ] 14.2 Apply responsive layouts ke semua screens
    - Update home screen dengan responsive grid
    - Update menu screen dengan adaptive columns
    - Update about screen dengan responsive text layout
    - Update catering screen dengan responsive form width
    - Test pada berbagai screen sizes
    - _Requirements: 7.1, 7.2, 7.3, 7.4_

- [ ] 15. Add placeholder assets
  - [ ] 15.1 Setup assets folder structure
    - Create assets/images/ folder
    - Create assets/icons/ folder
    - Update pubspec.yaml dengan asset declarations
    - _Requirements: 1.7_
  
  - [ ] 15.2 Add placeholder images
    - Add placeholder untuk menu item images
    - Add placeholder untuk category icons
    - Add placeholder untuk delivery platform logos
    - Add placeholder untuk hero section image
    - _Requirements: 1.7, 5.1, 5.2, 5.3_

- [ ] 16. Final testing dan polish
  - [ ] 16.1 Test semua navigation flows
    - Test navigation dari home ke semua screens
    - Test back navigation
    - Test deep linking untuk delivery platforms
    - _Requirements: 2.4, 5.4, 5.5, 5.6, 7.4_
  
  - [ ] 16.2 Test popup behavior
    - Test popup muncul saat first visit
    - Test popup tidak muncul lagi setelah ditutup
    - Test auto-dismiss setelah 10 detik
    - _Requirements: 3.1, 3.3, 3.4_
  
  - [ ] 16.3 Test catering form validation
    - Test semua validation rules
    - Test form submission
    - Test error messages display
    - _Requirements: 6.3, 6.4, 6.5, 6.6_
  
  - [ ] 16.4 Test responsive behavior
    - Test pada mobile viewport
    - Test pada tablet viewport
    - Test pada desktop viewport
    - Verify layout adaptations
    - _Requirements: 7.1, 7.2, 7.3, 7.4_

- [ ] 17. Build dan deploy preparation
  - [ ] 17.1 Build Flutter web
    - Run flutter build web
    - Verify build output
    - Test built version locally
    - _Requirements: 7.1, 7.2_
  
  - [ ] 17.2 Optimize untuk production
    - Minify assets
    - Optimize images
    - Check bundle size
    - Verify performance metrics
    - _Requirements: 7.1, 7.2, 7.3, 7.4_
