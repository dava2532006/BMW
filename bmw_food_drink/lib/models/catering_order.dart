class CateringOrder {
  final String customerName;
  final String phoneNumber;
  final String email;
  final int numberOfPortions;
  final DateTime deliveryDate;
  final String deliveryTime;
  final String deliveryAddress;
  final String notes;
  final List<String> selectedMenuItems;

  CateringOrder({
    required this.customerName,
    required this.phoneNumber,
    required this.email,
    required this.numberOfPortions,
    required this.deliveryDate,
    required this.deliveryTime,
    required this.deliveryAddress,
    this.notes = '',
    this.selectedMenuItems = const [],
  });

  /// Validate customer name
  /// Returns null if valid, error message if invalid
  String? validateCustomerName() {
    if (customerName.trim().isEmpty) {
      return 'Nama pelanggan tidak boleh kosong';
    }
    if (customerName.trim().length < 3) {
      return 'Nama pelanggan minimal 3 karakter';
    }
    return null;
  }

  /// Validate phone number
  /// Returns null if valid, error message if invalid
  String? validatePhoneNumber() {
    if (phoneNumber.trim().isEmpty) {
      return 'Nomor telepon tidak boleh kosong';
    }
    
    // Remove any non-digit characters for validation
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');
    
    if (digitsOnly.length < 10 || digitsOnly.length > 13) {
      return 'Nomor telepon harus 10-13 digit';
    }
    
    return null;
  }

  /// Validate email
  /// Returns null if valid, error message if invalid
  String? validateEmail() {
    if (email.trim().isEmpty) {
      return 'Email tidak boleh kosong';
    }
    
    // Basic email validation regex
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(email.trim())) {
      return 'Format email tidak valid';
    }
    
    return null;
  }

  /// Validate number of portions
  /// Returns null if valid, error message if invalid
  String? validateNumberOfPortions() {
    if (numberOfPortions < 10) {
      return 'Jumlah porsi minimal 10';
    }
    
    if (numberOfPortions > 1000) {
      return 'Jumlah porsi maksimal 1000';
    }
    
    return null;
  }

  /// Validate delivery date
  /// Returns null if valid, error message if invalid
  String? validateDeliveryDate() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selectedDate = DateTime(
      deliveryDate.year,
      deliveryDate.month,
      deliveryDate.day,
    );
    
    if (selectedDate.isBefore(today)) {
      return 'Tanggal pengiriman tidak boleh di masa lampau';
    }
    
    return null;
  }

  /// Validate delivery time
  /// Returns null if valid, error message if invalid
  String? validateDeliveryTime() {
    if (deliveryTime.trim().isEmpty) {
      return 'Waktu pengiriman tidak boleh kosong';
    }
    
    return null;
  }

  /// Validate delivery address
  /// Returns null if valid, error message if invalid
  String? validateDeliveryAddress() {
    if (deliveryAddress.trim().isEmpty) {
      return 'Alamat pengiriman tidak boleh kosong';
    }
    
    if (deliveryAddress.trim().length < 10) {
      return 'Alamat pengiriman minimal 10 karakter';
    }
    
    return null;
  }

  /// Validate all fields
  /// Returns map of field names to error messages
  /// Empty map means all fields are valid
  Map<String, String> validateAll() {
    final errors = <String, String>{};
    
    final nameError = validateCustomerName();
    if (nameError != null) errors['customerName'] = nameError;
    
    final phoneError = validatePhoneNumber();
    if (phoneError != null) errors['phoneNumber'] = phoneError;
    
    final emailError = validateEmail();
    if (emailError != null) errors['email'] = emailError;
    
    final portionsError = validateNumberOfPortions();
    if (portionsError != null) errors['numberOfPortions'] = portionsError;
    
    final dateError = validateDeliveryDate();
    if (dateError != null) errors['deliveryDate'] = dateError;
    
    final timeError = validateDeliveryTime();
    if (timeError != null) errors['deliveryTime'] = timeError;
    
    final addressError = validateDeliveryAddress();
    if (addressError != null) errors['deliveryAddress'] = addressError;
    
    return errors;
  }

  /// Check if the order is valid
  bool get isValid => validateAll().isEmpty;

  /// Convert to JSON for data submission
  Map<String, dynamic> toJson() {
    return {
      'customerName': customerName,
      'phoneNumber': phoneNumber,
      'email': email,
      'numberOfPortions': numberOfPortions,
      'deliveryDate': deliveryDate.toIso8601String(),
      'deliveryTime': deliveryTime,
      'deliveryAddress': deliveryAddress,
      'notes': notes,
      'selectedMenuItems': selectedMenuItems,
    };
  }

  /// Create a copy with updated fields
  CateringOrder copyWith({
    String? customerName,
    String? phoneNumber,
    String? email,
    int? numberOfPortions,
    DateTime? deliveryDate,
    String? deliveryTime,
    String? deliveryAddress,
    String? notes,
    List<String>? selectedMenuItems,
  }) {
    return CateringOrder(
      customerName: customerName ?? this.customerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      numberOfPortions: numberOfPortions ?? this.numberOfPortions,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      notes: notes ?? this.notes,
      selectedMenuItems: selectedMenuItems ?? this.selectedMenuItems,
    );
  }
}
