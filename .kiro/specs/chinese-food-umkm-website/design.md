# Design Document - BMW FOOD AND DRINK Website

## Overview

BMW FOOD AND DRINK website adalah aplikasi web Flutter yang menyediakan platform digital untuk restoran Chinese Food. Website ini dirancang dengan pendekatan mobile-first dan responsif, memungkinkan pelanggan untuk menjelajahi menu, mempelajari restoran, dan melakukan pemesanan baik untuk porsi reguler maupun catering.

### Technology Stack
- **Frontend Framework**: Flutter Web
- **State Management**: Provider atau Riverpod
- **Routing**: go_router
- **Local Storage**: shared_preferences (untuk tracking pop-up)
- **UI Components**: Material Design 3
- **URL Launcher**: url_launcher (untuk deep links ke delivery apps)

## Architecture

### Application Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── delivery_platforms.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       └── url_helper.dart
├── models/
│   ├── menu_item.dart
│   ├── menu_category.dart
│   └── catering_order.dart
├── providers/
│   ├── menu_provider.dart
│   └── popup_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── menu_screen.dart
│   ├── about_screen.dart
│   └── catering_screen.dart
└── widgets/
    ├── promo_popup.dart
    ├── menu_card.dart
    ├── category_tabs.dart
    ├── delivery_platform_buttons.dart
    ├── app_bar_widget.dart
    └── catering_form.dart
```

### Navigation Flow

```mermaid
graph TD
    A[Home Screen] --> B[Menu Screen]
    A --> C[About Us Screen]
    A --> D[Catering Screen]
    B --> E[Category: Nasi Goreng]
    B --> F[Category: Aneka Mi]
    B --> G[Category: Capcay]
    B --> H[Category: Fu Yung Hai]
    B --> I[Category: Aneka Olahan Ayam]
    A --> J[Pop-up Promo]
    J --> A
    B --> K[Order Action]
    D --> L[Submit Catering Form]
```

## Components and Interfaces

### 1. Home Screen
**Purpose**: Landing page dengan hero section, quick access ke menu, dan delivery platform links

**Components**:
- App Bar dengan logo BMW FOOD AND DRINK dan navigation menu
- Hero section dengan gambar restoran dan tagline
- Quick menu categories grid
- Delivery platform buttons (GoFood, GrabFood, ShopeeFood)
- Footer dengan informasi kontak

**Interactions**:
- Menampilkan promo pop-up saat first visit
- Navigate ke menu screen saat kategori dipilih
- Navigate ke about screen via navigation menu
- Navigate ke catering screen via CTA button

### 2. Promo Pop-up Widget
**Purpose**: Menampilkan promosi gratis ongkir untuk first-time visitors

**Data Structure**:
```dart
class PopupState {
  bool hasShownPopup;
  DateTime? lastShownDate;
}
```

**Logic**:
- Check shared_preferences untuk status pop-up
- Tampilkan pop-up jika belum pernah ditampilkan dalam sesi ini
- Simpan status setelah pop-up ditutup
- Auto-dismiss setelah 10 detik atau manual close

**UI Elements**:
- Semi-transparent overlay
- Card dengan promo message: "Gratis Ongkir dengan Minimal 2 Pembelian"
- Close button (X)
- Optional CTA button "Pesan Sekarang"

### 3. Menu Screen
**Purpose**: Menampilkan menu makanan berdasarkan kategori

**Data Structure**:
```dart
class MenuCategory {
  String id;
  String name;
  String icon;
  List<MenuItem> items;
}

class MenuItem {
  String id;
  String name;
  String description;
  double price;
  String imageUrl;
  String categoryId;
}
```

**Components**:
- Category tabs/chips (horizontal scrollable)
- Grid/List view untuk menu items
- Menu card untuk setiap item
- Filter dan search functionality (optional enhancement)

**Menu Card Components**:
- Image placeholder
- Nama makanan
- Deskripsi singkat
- Harga (format: Rp XX.XXX)
- Tombol "Pesan"

### 4. About Us Screen
**Purpose**: Menampilkan informasi latar belakang dan sejarah restoran

**Content Sections**:
- Header dengan judul "Tentang BMW FOOD AND DRINK"
- Latar belakang restoran (text content)
- Sejarah awal berdirinya (timeline atau paragraf)
- Visi dan misi (optional)
- Foto-foto restoran (gallery)
- Informasi kontak dan lokasi

### 5. Catering Screen
**Purpose**: Form pemesanan untuk porsi banyak/catering

**Form Fields**:
```dart
class CateringOrder {
  String customerName;
  String phoneNumber;
  String email;
  int numberOfPortions;
  DateTime deliveryDate;
  TimeOfDay deliveryTime;
  String deliveryAddress;
  String notes;
  List<String> selectedMenuItems;
}
```

**Form Components**:
- Text fields untuk informasi kontak
- Number input untuk jumlah porsi
- Date picker untuk tanggal pengiriman
- Time picker untuk waktu pengiriman
- Text area untuk catatan tambahan
- Multi-select untuk menu items
- Submit button
- Form validation

**Validation Rules**:
- Nama: required, min 3 characters
- Phone: required, numeric, 10-13 digits
- Email: required, valid email format
- Portions: required, minimum 10 porsi
- Date: required, tidak boleh tanggal lampau
- Time: required

### 6. Delivery Platform Buttons
**Purpose**: Link ke aplikasi delivery eksternal

**Platform Data**:
```dart
class DeliveryPlatform {
  String name;
  String logoUrl;
  String deepLink;
  String webUrl;
}
```

**Platforms**:
- GoFood: `gofood://` atau web URL
- GrabFood: `grab://` atau web URL
- ShopeeFood: `shopee://` atau web URL

**Logic**:
- Detect platform (mobile/desktop)
- Try deep link first (mobile)
- Fallback ke web URL jika deep link gagal
- Open in new tab untuk web

## Data Models

### Menu Data Structure
Menu akan di-hardcode dalam aplikasi atau bisa dimuat dari JSON file lokal:

```dart
final List<MenuCategory> menuCategories = [
  MenuCategory(
    id: 'nasi-goreng',
    name: 'Nasi Goreng',
    icon: 'assets/icons/nasi_goreng.png',
    items: [
      MenuItem(
        id: 'ng-001',
        name: 'Nasi Goreng Special',
        description: 'Nasi goreng dengan telur, ayam, dan sayuran',
        price: 25000,
        imageUrl: 'assets/images/nasi_goreng_special.jpg',
        categoryId: 'nasi-goreng',
      ),
      // ... more items
    ],
  ),
  // ... more categories
];
```

### Local Storage Schema
```dart
// SharedPreferences keys
const String KEY_POPUP_SHOWN = 'promo_popup_shown';
const String KEY_POPUP_SESSION = 'popup_session_id';
```

## Error Handling

### URL Launch Errors
- Catch exceptions saat membuka deep links
- Tampilkan snackbar dengan pesan error
- Fallback ke web URL
- Log error untuk debugging

### Form Validation Errors
- Real-time validation saat user mengetik
- Display error messages di bawah field
- Disable submit button jika form invalid
- Highlight invalid fields dengan warna merah

### Network/Loading States
- Show loading indicator saat memproses
- Timeout handling untuk operasi async
- Retry mechanism untuk failed operations

## Testing Strategy

### Unit Tests
- Model validation logic
- URL helper functions
- Form validation rules
- Date/time formatting utilities

### Widget Tests
- Menu card rendering
- Form input validation
- Pop-up display logic
- Navigation flows

### Integration Tests
- End-to-end user flows:
  - Browse menu → select item → order
  - Fill catering form → submit
  - Click delivery platform → open link
- Pop-up display on first visit
- Responsive layout pada berbagai screen sizes

## Responsive Design

### Breakpoints
- Mobile: < 600px
- Tablet: 600px - 1024px
- Desktop: > 1024px

### Layout Adaptations

**Mobile**:
- Single column layout
- Bottom navigation bar
- Stacked menu cards
- Full-width forms
- Hamburger menu

**Tablet**:
- Two column grid untuk menu
- Side navigation drawer
- Larger touch targets

**Desktop**:
- Three column grid untuk menu
- Persistent side navigation
- Horizontal navigation bar
- Max width container (1200px)
- Hover effects

## UI/UX Considerations

### Color Scheme
- Primary: Green (#4CAF50 atau sesuai preferensi)
- Secondary: Orange (#FF9800 atau sesuai preferensi)
- Accent: Light Orange/Yellow
- Background: White/Light gray
- Text: Dark gray/Black

### Typography
- Headers: Bold, larger size
- Body: Regular weight, readable size (16px)
- Prices: Bold, highlighted color

### Accessibility
- Sufficient color contrast (WCAG AA)
- Touch targets minimum 44x44px
- Keyboard navigation support
- Screen reader friendly labels
- Alt text untuk images

### Performance
- Lazy loading untuk images
- Optimize asset sizes
- Minimize initial bundle size
- Cache static assets
- Fast initial load time (< 3s)

## Future Enhancements
- Shopping cart functionality
- Payment integration
- Order tracking
- User authentication
- Order history
- Loyalty program
- Push notifications
- Multi-language support (Indonesian/Chinese)
