/// Response models for the Website Tech Stack Detector API.

/// API Response wrapper.
class TechstackdetectorResponse {
  final String status;
  final dynamic error;
  final TechstackdetectorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TechstackdetectorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TechstackdetectorResponse.fromJson(Map<String, dynamic> json) => TechstackdetectorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TechstackdetectorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Website Tech Stack Detector API.

class TechstackdetectorData {
  String? url;
  String? finalUrl;
  num? statusCode;
  String? mode;
  num? technologyCount;
  List<TechstackdetectorDataTechnologiesItem>? technologies;
  String? fingerprintsUpdatedAt;

  TechstackdetectorData({
    this.url,
    this.finalUrl,
    this.statusCode,
    this.mode,
    this.technologyCount,
    this.technologies,
    this.fingerprintsUpdatedAt,
  });

  factory TechstackdetectorData.fromJson(Map<String, dynamic> json) => TechstackdetectorData(
      url: json['url'],
      finalUrl: json['finalUrl'],
      statusCode: json['statusCode'],
      mode: json['mode'],
      technologyCount: json['technologyCount'],
      technologies: (json['technologies'] as List?)?.map((e) => TechstackdetectorDataTechnologiesItem.fromJson(e)).toList(),
      fingerprintsUpdatedAt: json['fingerprintsUpdatedAt'],
    );
}

class TechstackdetectorDataTechnologiesItem {
  String? name;
  String? slug;
  List<String>? categories;
  String? version;
  num? confidence;
  bool? implied;
  List<String>? detectedBy;
  String? website;
  String? icon;
  String? description;
  String? cpe;

  TechstackdetectorDataTechnologiesItem({
    this.name,
    this.slug,
    this.categories,
    this.version,
    this.confidence,
    this.implied,
    this.detectedBy,
    this.website,
    this.icon,
    this.description,
    this.cpe,
  });

  factory TechstackdetectorDataTechnologiesItem.fromJson(Map<String, dynamic> json) => TechstackdetectorDataTechnologiesItem(
      name: json['name'],
      slug: json['slug'],
      categories: (json['categories'] as List?)?.cast<String>(),
      version: json['version'],
      confidence: json['confidence'],
      implied: json['implied'],
      detectedBy: (json['detectedBy'] as List?)?.cast<String>(),
      website: json['website'],
      icon: json['icon'],
      description: json['description'],
      cpe: json['cpe'],
    );
}

class TechstackdetectorRequest {
  String url;
  bool? render;

  TechstackdetectorRequest({
    required this.url,
    this.render,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
      if (render != null) 'render': render,
    };
}
