import '../i18n/vidhi_text.dart';

/// Represents a serviceable city supported by the Vidhi platform.
class CityModel {
  /// Unique city ID.
  final String id;

  /// Short city code (e.g. `BLR`).
  final String code;

  /// Display city name (e.g. `Bengaluru`).
  final String name;

  /// State name (e.g. `Karnataka`).
  final String state;

  /// Default language code for the city.
  final String defaultLanguage;

  /// List of supported language codes.
  final List<String> supportedLanguages;

  /// Creates a [CityModel].
  const CityModel({
    required this.id,
    required this.code,
    required this.name,
    required this.state,
    required this.defaultLanguage,
    required this.supportedLanguages,
  });

  /// Parses a [CityModel] from a JSON map.
  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      state: json['state'] as String,
      defaultLanguage: (json['defaultLanguage'] as String?) ?? 'hi',
      supportedLanguages: List<String>.from(
        (json['supportedLanguages'] as List?) ?? const ['hi', 'en'],
      ),
    );
  }
}

/// Represents a single samagri item and its quantity.
class SamagriItem {
  /// Item name.
  final String item;

  /// Required quantity description.
  final String quantity;

  /// Creates a [SamagriItem].
  const SamagriItem({required this.item, required this.quantity});

  /// Parses a [SamagriItem] from a JSON map.
  factory SamagriItem.fromJson(Map<String, dynamic> json) {
    return SamagriItem(
      item: (json['item'] as String?) ?? '',
      quantity: (json['quantity'] as String?) ?? '',
    );
  }
}

/// Represents a puja ritual in the catalog.
class PujaModel {
  final String id;
  final String slug;
  final String name;
  final String description;
  final String? whatIsNeeded;
  final int defaultDurationMinutes;
  final String samagriMode;
  final double basePriceInr;
  final List<SamagriItem> samagriChecklist;

  const PujaModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.description,
    this.whatIsNeeded,
    required this.defaultDurationMinutes,
    required this.samagriMode,
    required this.basePriceInr,
    required this.samagriChecklist,
  });

  factory PujaModel.fromJson(Map<String, dynamic> json) {
    final checklistRaw = (json['samagriChecklist'] as List?) ?? const [];
    return PujaModel(
      id: json['id'] as String,
      slug: json['slug'] as String,
      name: (json['name'] as String?) ?? json['slug'] as String,
      description: (json['description'] as String?) ?? '',
      whatIsNeeded: json['whatIsNeeded'] as String?,
      defaultDurationMinutes:
          (json['defaultDurationMinutes'] as num?)?.toInt() ?? 90,
      samagriMode: (json['samagriMode'] as String?) ?? 'CUSTOMER_ARRANGES',
      basePriceInr: (json['basePriceInr'] as num?)?.toDouble() ?? 0,
      samagriChecklist: checklistRaw
          .map((e) => SamagriItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

class AvailablePanditModel {
  final String panditId;
  final String name;
  final List<String> languages;
  final int experienceYears;
  final double avgRating;
  final int ratingCount;
  final String? photoUrl;

  /// Live, with photo, ID and references checked.
  final bool isVerified;
  final double estimatedDistanceKm;
  final int estimatedTravelMinutes;
  final double travelFeeInr;

  const AvailablePanditModel({
    required this.panditId,
    required this.name,
    required this.languages,
    required this.experienceYears,
    required this.avgRating,
    this.ratingCount = 0,
    this.photoUrl,
    this.isVerified = false,
    required this.estimatedDistanceKm,
    required this.estimatedTravelMinutes,
    required this.travelFeeInr,
  });

  factory AvailablePanditModel.fromJson(Map<String, dynamic> json) {
    return AvailablePanditModel(
      panditId: json['panditId'] as String,
      name: (json['name'] as String?) ?? tr('Panditji'),
      languages: List<String>.from(
        (json['languages'] as List?) ?? const ['hi'],
      ),
      experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
      avgRating: (json['avgRating'] as num?)?.toDouble() ?? 0,
      ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
      photoUrl: json['photoUrl'] as String?,
      isVerified: json['isVerified'] == true,
      estimatedDistanceKm:
          (json['estimatedDistanceKm'] as num?)?.toDouble() ?? 0,
      estimatedTravelMinutes:
          (json['estimatedTravelMinutes'] as num?)?.toInt() ?? 20,
      travelFeeInr: (json['travelFeeInr'] as num?)?.toDouble() ?? 0,
    );
  }
}

class AddressModel {
  final String id;
  final String cityId;
  final String label;
  final String addressLine;
  final String pincode;
  final String? contactName;
  final String? contactPhone;
  final double? latitude;
  final double? longitude;

  const AddressModel({
    required this.id,
    required this.cityId,
    required this.label,
    required this.addressLine,
    required this.pincode,
    this.contactName,
    this.contactPhone,
    this.latitude,
    this.longitude,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] as String,
      cityId: json['cityId'] as String,
      label: (json['label'] as String?) ?? 'Home',
      addressLine: json['addressLine'] as String,
      pincode: json['pincode'] as String,
      contactName: json['contactName'] as String?,
      contactPhone: json['contactPhone'] as String?,
      // The server sends decimals as text
      latitude: double.tryParse('${json['latitude']}'),
      longitude: double.tryParse('${json['longitude']}'),
    );
  }
}

class BookingModel {
  final String id;
  final String bookingCode;
  final String status;
  final String pujaStartTime;
  final double totalPriceInr;
  final double advanceAmountInr;
  final double balanceAmountInr;
  final String? orderId;
  final String? startOtp;
  final String? completionOtp;

  const BookingModel({
    required this.id,
    required this.bookingCode,
    required this.status,
    required this.pujaStartTime,
    required this.totalPriceInr,
    required this.advanceAmountInr,
    required this.balanceAmountInr,
    this.orderId,
    this.startOtp,
    this.completionOtp,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final order = json['order'] as Map<String, dynamic>?;
    final otps = json['customerOtps'] as Map<String, dynamic>?;
    return BookingModel(
      id: json['id'] as String,
      bookingCode: json['bookingCode'] as String,
      status: json['status'] as String,
      pujaStartTime: json['pujaStartTime'] as String,
      totalPriceInr: double.tryParse(json['totalPriceInr'].toString()) ?? 0,
      advanceAmountInr:
          double.tryParse(json['advanceAmountInr'].toString()) ?? 0,
      balanceAmountInr:
          double.tryParse(json['balanceAmountInr'].toString()) ?? 0,
      orderId: order?['id'] as String?,
      startOtp: otps?['startOtp'] as String?,
      completionOtp: otps?['completionOtp'] as String?,
    );
  }
}
