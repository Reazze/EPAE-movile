class SyncItemResultModel {
  const SyncItemResultModel({
    required this.clientId,
    required this.accepted,
    this.message,
  });

  factory SyncItemResultModel.fromJson(Map<String, dynamic> json) {
    final status = (json['status'] as String?)?.toLowerCase();
    return SyncItemResultModel(
      clientId: json['client_id'].toString(),
      accepted: status == 'synced' || status == 'duplicate' || status == 'ok',
      message: json['message'] as String?,
    );
  }

  final String clientId;

  /// `true` si el servidor lo registró o ya lo tenía (idempotencia).
  final bool accepted;
  final String? message;
}