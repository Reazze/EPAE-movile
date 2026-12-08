# Contexto Técnico Unificado - Proyecto EPAE
Generado: 2026-12-07 15:35

---
# PARTE 1: APP FLUTTER (epae-movil)

## 1.1 pubspec.yaml
```yaml
name: epae
description: AplicaciÃ³n mÃ³vil institucional para el registro de asistencias del CETPRO EPAE.
publish_to: "none"
version: 1.0.0+1

environment:
  sdk: ">=3.3.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  flutter_riverpod: ^2.5.1
  go_router: ^13.2.0
  dio: ^5.4.3+1
  flutter_secure_storage: ^9.0.0
  hive_flutter: ^1.1.0
  mobile_scanner: ^5.0.0
  geolocator: ^11.0.0
  safe_device: ^1.1.4
  device_info_plus: ^10.1.0
  image_picker: ^1.0.7
  intl: ^0.20.2
  connectivity_plus: ^6.0.3
  equatable: ^2.0.5
  fpdart: ^1.1.0
  uuid: ^4.4.0
  qr_flutter: ^4.1.0
  wakelock_plus: ^1.5.2
  package_info_plus: ^9.0.1
  pdf: ^3.12.0
  path_provider: ^2.1.6
  share_plus: 10.1.4
  crypto: ^3.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  flutter_native_splash: ^2.4.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
dependency_overrides:
  image: ^4.11.1
  archive: ^4.4.0

```

## 1.2 Estructura de lib/ y mock_server/
```text
epae-movil\lib\app.dart
epae-movil\lib\main.dart
epae-movil\lib\core\constants\api_endpoints.dart
epae-movil\lib\core\constants\app_assets.dart
epae-movil\lib\core\constants\app_colors.dart
epae-movil\lib\core\constants\app_config.dart
epae-movil\lib\core\errors\error_banner.dart
epae-movil\lib\core\errors\exceptions.dart
epae-movil\lib\core\errors\failures.dart
epae-movil\lib\core\errors\failure_mapper.dart
epae-movil\lib\core\network\auth_interceptor.dart
epae-movil\lib\core\network\auth_token_storage.dart
epae-movil\lib\core\network\certificate_pinning.dart
epae-movil\lib\core\network\dio_client.dart
epae-movil\lib\core\network\error_interceptor.dart
epae-movil\lib\core\network\json_utils.dart
epae-movil\lib\core\network\mock_auth_interceptor.dart
epae-movil\lib\core\network\network_info.dart
epae-movil\lib\core\router\app_router.dart
epae-movil\lib\core\router\app_routes.dart
epae-movil\lib\core\router\placeholder_page.dart
epae-movil\lib\core\router\session_failure_handler.dart
epae-movil\lib\core\router\session_state.dart
epae-movil\lib\core\storage\local_storage_initializer.dart
epae-movil\lib\core\theme\app_theme.dart
epae-movil\lib\core\theme\theme_mode_provider.dart
epae-movil\lib\core\utils\device_info_service.dart
epae-movil\lib\core\utils\device_integrity_service.dart
epae-movil\lib\core\utils\location_service.dart
epae-movil\lib\core\utils\name_utils.dart
epae-movil\lib\core\utils\secure_storage_provider.dart
epae-movil\lib\core\widgets\brand_logo.dart
epae-movil\lib\core\widgets\integrity_blocked_app.dart
epae-movil\lib\core\widgets\network_background.dart
epae-movil\lib\features\attendance\attendance_providers.dart
epae-movil\lib\features\attendance\data\datasources\attendance_local_datasource.dart
epae-movil\lib\features\attendance\data\datasources\attendance_remote_datasource.dart
epae-movil\lib\features\attendance\data\models\attendance_record_model.dart
epae-movil\lib\features\attendance\data\models\attendance_wire_mappers.dart
epae-movil\lib\features\attendance\data\models\pending_attendance_model.dart
epae-movil\lib\features\attendance\data\models\sync_item_result_model.dart
epae-movil\lib\features\attendance\data\repositories\attendance_repository_impl.dart
epae-movil\lib\features\attendance\domain\entities\attendance_record.dart
epae-movil\lib\features\attendance\domain\entities\attendance_status.dart
epae-movil\lib\features\attendance\domain\entities\mark_result.dart
epae-movil\lib\features\attendance\domain\entities\mark_source.dart
epae-movil\lib\features\attendance\domain\entities\pending_attendance.dart
epae-movil\lib\features\attendance\domain\entities\qr_payload.dart
epae-movil\lib\features\attendance\domain\entities\sync_status.dart
epae-movil\lib\features\attendance\domain\entities\sync_summary.dart
epae-movil\lib\features\attendance\domain\repositories\attendance_repository.dart
epae-movil\lib\features\attendance\domain\usecases\discard_pending_attendance_usecase.dart
epae-movil\lib\features\attendance\domain\usecases\get_pending_queue_usecase.dart
epae-movil\lib\features\attendance\domain\usecases\mark_attendance_usecase.dart
epae-movil\lib\features\attendance\domain\usecases\sync_offline_attendance_usecase.dart
epae-movil\lib\features\attendance\domain\usecases\watch_pending_count_usecase.dart
epae-movil\lib\features\attendance\presentation\providers\mark_attendance_controller.dart
epae-movil\lib\features\attendance\presentation\providers\pending_count_provider.dart
epae-movil\lib\features\attendance\presentation\providers\pending_queue_provider.dart
epae-movil\lib\features\attendance\presentation\providers\sync_coordinator.dart
epae-movil\lib\features\attendance\presentation\screens\manual_code_screen.dart
epae-movil\lib\features\attendance\presentation\screens\offline_queue_screen.dart
epae-movil\lib\features\attendance\presentation\screens\qr_scanner_screen.dart
epae-movil\lib\features\attendance\presentation\widgets\attendance_result_card.dart
epae-movil\lib\features\attendance\presentation\widgets\attendance_status_ui.dart
epae-movil\lib\features\attendance\presentation\widgets\mark_outcome_panel.dart
epae-movil\lib\features\auth\auth_providers.dart
epae-movil\lib\features\auth\data\datasources\auth_local_datasource.dart
epae-movil\lib\features\auth\data\datasources\auth_remote_datasource.dart
epae-movil\lib\features\auth\data\datasources\remembered_dni_storage.dart
epae-movil\lib\features\auth\data\models\login_response_model.dart
epae-movil\lib\features\auth\data\models\user_model.dart
epae-movil\lib\features\auth\data\repositories\auth_repository_impl.dart
epae-movil\lib\features\auth\domain\entities\auth_session.dart
epae-movil\lib\features\auth\domain\entities\user.dart
epae-movil\lib\features\auth\domain\repositories\auth_repository.dart
epae-movil\lib\features\auth\domain\usecases\login_usecase.dart
epae-movil\lib\features\auth\domain\usecases\logout_usecase.dart
epae-movil\lib\features\auth\domain\usecases\restore_session_usecase.dart
epae-movil\lib\features\auth\presentation\providers\auth_controller.dart
epae-movil\lib\features\auth\presentation\providers\current_user_provider.dart
epae-movil\lib\features\auth\presentation\screens\device_binding_screen.dart
epae-movil\lib\features\auth\presentation\screens\login_screen.dart
epae-movil\lib\features\auth\presentation\screens\splash_screen.dart
epae-movil\lib\features\auth\presentation\widgets\logout_dialog.dart
epae-movil\lib\features\dashboard\dashboard_providers.dart
epae-movil\lib\features\dashboard\data\datasources\dashboard_remote_datasource.dart
epae-movil\lib\features\dashboard\data\models\attendance_summary_model.dart
epae-movil\lib\features\dashboard\data\models\history_page_model.dart
epae-movil\lib\features\dashboard\data\repositories\dashboard_repository_impl.dart
epae-movil\lib\features\dashboard\domain\entities\attendance_alert.dart
epae-movil\lib\features\dashboard\domain\entities\attendance_counts.dart
epae-movil\lib\features\dashboard\domain\entities\attendance_filter.dart
epae-movil\lib\features\dashboard\domain\entities\attendance_summary.dart
epae-movil\lib\features\dashboard\domain\entities\history_item.dart
epae-movil\lib\features\dashboard\domain\entities\history_page.dart
epae-movil\lib\features\dashboard\domain\entities\module_summary.dart
epae-movil\lib\features\dashboard\domain\repositories\dashboard_repository.dart
epae-movil\lib\features\dashboard\domain\usecases\evaluate_attendance_alert.dart
epae-movil\lib\features\dashboard\domain\usecases\get_attendance_history_usecase.dart
epae-movil\lib\features\dashboard\domain\usecases\get_attendance_summary_usecase.dart
epae-movil\lib\features\dashboard\presentation\providers\attendance_alert_provider.dart
epae-movil\lib\features\dashboard\presentation\providers\attendance_summary_provider.dart
epae-movil\lib\features\dashboard\presentation\providers\history_controller.dart
epae-movil\lib\features\dashboard\presentation\providers\history_filters.dart
epae-movil\lib\features\dashboard\presentation\screens\history_screen.dart
epae-movil\lib\features\dashboard\presentation\screens\student_home_screen.dart
epae-movil\lib\features\dashboard\presentation\screens\teacher_home_screen.dart
epae-movil\lib\features\dashboard\presentation\widgets\attendance_alert_banner.dart
epae-movil\lib\features\dashboard\presentation\widgets\attendance_donut.dart
epae-movil\lib\features\dashboard\presentation\widgets\attendance_summary_card.dart
epae-movil\lib\features\dashboard\presentation\widgets\inline_error.dart
epae-movil\lib\features\dashboard\presentation\widgets\student_shell.dart
epae-movil\lib\features\justification\justification_providers.dart
epae-movil\lib\features\justification\data\datasources\justification_remote_datasource.dart
epae-movil\lib\features\justification\data\datasources\justification_review_remote_datasource.dart
epae-movil\lib\features\justification\data\models\justification_model.dart
epae-movil\lib\features\justification\data\models\justification_review_model.dart
epae-movil\lib\features\justification\data\models\justification_status_mapper.dart
epae-movil\lib\features\justification\data\repositories\justification_repository_impl.dart
epae-movil\lib\features\justification\data\repositories\justification_review_repository_impl.dart
epae-movil\lib\features\justification\domain\entities\justification.dart
epae-movil\lib\features\justification\domain\entities\justification_review.dart
epae-movil\lib\features\justification\domain\entities\justification_status.dart
epae-movil\lib\features\justification\domain\entities\review_decision.dart
epae-movil\lib\features\justification\domain\repositories\justification_repository.dart
epae-movil\lib\features\justification\domain\repositories\justification_review_repository.dart
epae-movil\lib\features\justification\domain\usecases\create_justification_usecase.dart
epae-movil\lib\features\justification\domain\usecases\fetch_justification_attachment_usecase.dart
epae-movil\lib\features\justification\domain\usecases\get_justification_inbox_usecase.dart
epae-movil\lib\features\justification\domain\usecases\review_justification_usecase.dart
epae-movil\lib\features\justification\presentation\providers\justification_controller.dart
epae-movil\lib\features\justification\presentation\providers\justification_review_providers.dart
epae-movil\lib\features\justification\presentation\screens\justification_form_screen.dart
epae-movil\lib\features\justification\presentation\screens\justification_inbox_screen.dart
epae-movil\lib\features\justification\presentation\screens\justification_review_screen.dart
epae-movil\lib\features\justification\presentation\widgets\justification_status_chip.dart
epae-movil\lib\features\profile\profile_providers.dart
epae-movil\lib\features\profile\data\datasources\profile_remote_datasource.dart
epae-movil\lib\features\profile\data\models\user_profile_model.dart
epae-movil\lib\features\profile\data\repositories\profile_repository_impl.dart
epae-movil\lib\features\profile\domain\entities\module_info.dart
epae-movil\lib\features\profile\domain\entities\profile_details.dart
epae-movil\lib\features\profile\domain\entities\user_profile.dart
epae-movil\lib\features\profile\domain\repositories\profile_repository.dart
epae-movil\lib\features\profile\domain\usecases\fetch_profile_photo_usecase.dart
epae-movil\lib\features\profile\domain\usecases\get_profile_usecase.dart
epae-movil\lib\features\profile\domain\usecases\remove_profile_photo_usecase.dart
epae-movil\lib\features\profile\domain\usecases\update_profile_photo_usecase.dart
epae-movil\lib\features\profile\presentation\providers\profile_photo_providers.dart
epae-movil\lib\features\profile\presentation\providers\profile_provider.dart
epae-movil\lib\features\profile\presentation\screens\profile_screen.dart
epae-movil\lib\features\profile\presentation\widgets\profile_avatar.dart
epae-movil\lib\features\reports\report_providers.dart
epae-movil\lib\features\reports\data\datasources\report_remote_datasource.dart
epae-movil\lib\features\reports\data\models\teacher_report_models.dart
epae-movil\lib\features\reports\data\repositories\report_repository_impl.dart
epae-movil\lib\features\reports\data\services\justifications_pdf_service.dart
epae-movil\lib\features\reports\data\services\report_share_service.dart
epae-movil\lib\features\reports\domain\entities\justifications_report.dart
epae-movil\lib\features\reports\domain\entities\module_overview.dart
epae-movil\lib\features\reports\domain\entities\module_report.dart
epae-movil\lib\features\reports\domain\entities\student_attendance_row.dart
epae-movil\lib\features\reports\domain\repositories\report_repository.dart
epae-movil\lib\features\reports\domain\usecases\get_justifications_report_usecase.dart
epae-movil\lib\features\reports\domain\usecases\get_module_report_usecase.dart
epae-movil\lib\features\reports\domain\usecases\get_teacher_modules_usecase.dart
epae-movil\lib\features\reports\presentation\providers\teacher_reports_providers.dart
epae-movil\lib\features\reports\presentation\screens\justifications_report_screen.dart
epae-movil\lib\features\reports\presentation\screens\module_report_screen.dart
epae-movil\lib\features\reports\presentation\screens\teacher_reports_screen.dart
epae-movil\lib\features\reports\presentation\widgets\month_selector.dart
epae-movil\lib\features\sessions\session_providers.dart
epae-movil\lib\features\sessions\data\datasources\session_remote_datasource.dart
epae-movil\lib\features\sessions\data\models\class_session_model.dart
epae-movil\lib\features\sessions\data\models\qr_token_model.dart
epae-movil\lib\features\sessions\data\models\session_attendance_model.dart
epae-movil\lib\features\sessions\data\models\session_attendee_model.dart
epae-movil\lib\features\sessions\data\repositories\session_repository_impl.dart
epae-movil\lib\features\sessions\domain\entities\attendance_origin.dart
epae-movil\lib\features\sessions\domain\entities\class_session.dart
epae-movil\lib\features\sessions\domain\entities\qr_token.dart
epae-movil\lib\features\sessions\domain\entities\session_attendance.dart
epae-movil\lib\features\sessions\domain\entities\session_attendee.dart
epae-movil\lib\features\sessions\domain\entities\session_status.dart
epae-movil\lib\features\sessions\domain\repositories\session_repository.dart
epae-movil\lib\features\sessions\domain\usecases\adjust_attendance_usecase.dart
epae-movil\lib\features\sessions\domain\usecases\close_session_usecase.dart
epae-movil\lib\features\sessions\domain\usecases\fetch_qr_token_usecase.dart
epae-movil\lib\features\sessions\domain\usecases\get_session_attendance_usecase.dart
epae-movil\lib\features\sessions\domain\usecases\get_today_sessions_usecase.dart
epae-movil\lib\features\sessions\domain\usecases\open_session_usecase.dart
epae-movil\lib\features\sessions\presentation\providers\qr_display_controller.dart
epae-movil\lib\features\sessions\presentation\providers\session_actions_controller.dart
epae-movil\lib\features\sessions\presentation\providers\session_monitor_controller.dart
epae-movil\lib\features\sessions\presentation\providers\today_sessions_provider.dart
epae-movil\lib\features\sessions\presentation\screens\session_monitor_screen.dart
epae-movil\lib\features\sessions\presentation\screens\session_qr_screen.dart
epae-movil\mock_server\.gitignore
epae-movil\mock_server\package-lock.json
epae-movil\mock_server\package.json
epae-movil\mock_server\server.js
epae-movil\mock_server\node_modules\.package-lock.json
epae-movil\mock_server\node_modules\.bin\mime
epae-movil\mock_server\node_modules\.bin\mime.cmd
epae-movil\mock_server\node_modules\.bin\mime.ps1
epae-movil\mock_server\node_modules\.bin\mkdirp
epae-movil\mock_server\node_modules\.bin\mkdirp.cmd
epae-movil\mock_server\node_modules\.bin\mkdirp.ps1
epae-movil\mock_server\node_modules\.bin\qrcode
epae-movil\mock_server\node_modules\.bin\qrcode.cmd
epae-movil\mock_server\node_modules\.bin\qrcode.ps1
epae-movil\mock_server\node_modules\accepts\HISTORY.md
epae-movil\mock_server\node_modules\accepts\index.js
epae-movil\mock_server\node_modules\accepts\LICENSE
epae-movil\mock_server\node_modules\accepts\package.json
epae-movil\mock_server\node_modules\accepts\README.md
epae-movil\mock_server\node_modules\ansi-regex\index.d.ts
epae-movil\mock_server\node_modules\ansi-regex\index.js
epae-movil\mock_server\node_modules\ansi-regex\license
epae-movil\mock_server\node_modules\ansi-regex\package.json
epae-movil\mock_server\node_modules\ansi-regex\readme.md
epae-movil\mock_server\node_modules\ansi-styles\index.d.ts
epae-movil\mock_server\node_modules\ansi-styles\index.js
epae-movil\mock_server\node_modules\ansi-styles\license
epae-movil\mock_server\node_modules\ansi-styles\package.json
epae-movil\mock_server\node_modules\ansi-styles\readme.md
epae-movil\mock_server\node_modules\append-field\.npmignore
epae-movil\mock_server\node_modules\append-field\index.js
epae-movil\mock_server\node_modules\append-field\LICENSE
epae-movil\mock_server\node_modules\append-field\package.json
epae-movil\mock_server\node_modules\append-field\README.md
epae-movil\mock_server\node_modules\append-field\lib\parse-path.js
epae-movil\mock_server\node_modules\append-field\lib\set-value.js
epae-movil\mock_server\node_modules\append-field\test\forms.js
epae-movil\mock_server\node_modules\array-flatten\array-flatten.js
epae-movil\mock_server\node_modules\array-flatten\LICENSE
epae-movil\mock_server\node_modules\array-flatten\package.json
epae-movil\mock_server\node_modules\array-flatten\README.md
epae-movil\mock_server\node_modules\body-parser\HISTORY.md
epae-movil\mock_server\node_modules\body-parser\index.js
epae-movil\mock_server\node_modules\body-parser\LICENSE
epae-movil\mock_server\node_modules\body-parser\package.json
epae-movil\mock_server\node_modules\body-parser\README.md
epae-movil\mock_server\node_modules\body-parser\lib\read.js
epae-movil\mock_server\node_modules\body-parser\lib\types\json.js
epae-movil\mock_server\node_modules\body-parser\lib\types\raw.js
epae-movil\mock_server\node_modules\body-parser\lib\types\text.js
epae-movil\mock_server\node_modules\body-parser\lib\types\urlencoded.js
epae-movil\mock_server\node_modules\buffer-from\index.js
epae-movil\mock_server\node_modules\buffer-from\LICENSE
epae-movil\mock_server\node_modules\buffer-from\package.json
epae-movil\mock_server\node_modules\buffer-from\readme.md
epae-movil\mock_server\node_modules\busboy\.eslintrc.js
epae-movil\mock_server\node_modules\busboy\LICENSE
epae-movil\mock_server\node_modules\busboy\package.json
epae-movil\mock_server\node_modules\busboy\README.md
epae-movil\mock_server\node_modules\busboy\.github\workflows\ci.yml
epae-movil\mock_server\node_modules\busboy\.github\workflows\lint.yml
epae-movil\mock_server\node_modules\busboy\bench\bench-multipart-fields-100mb-big.js
epae-movil\mock_server\node_modules\busboy\bench\bench-multipart-fields-100mb-small.js
epae-movil\mock_server\node_modules\busboy\bench\bench-multipart-files-100mb-big.js
epae-movil\mock_server\node_modules\busboy\bench\bench-multipart-files-100mb-small.js
epae-movil\mock_server\node_modules\busboy\bench\bench-urlencoded-fields-100pairs-small.js
epae-movil\mock_server\node_modules\busboy\bench\bench-urlencoded-fields-900pairs-small-alt.js
epae-movil\mock_server\node_modules\busboy\lib\index.js
epae-movil\mock_server\node_modules\busboy\lib\utils.js
epae-movil\mock_server\node_modules\busboy\lib\types\multipart.js
epae-movil\mock_server\node_modules\busboy\lib\types\urlencoded.js
epae-movil\mock_server\node_modules\busboy\test\common.js
epae-movil\mock_server\node_modules\busboy\test\test-types-multipart-charsets.js
epae-movil\mock_server\node_modules\busboy\test\test-types-multipart-stream-pause.js
epae-movil\mock_server\node_modules\busboy\test\test-types-multipart.js
epae-movil\mock_server\node_modules\busboy\test\test-types-urlencoded.js
epae-movil\mock_server\node_modules\busboy\test\test.js
epae-movil\mock_server\node_modules\bytes\History.md
epae-movil\mock_server\node_modules\bytes\index.js
epae-movil\mock_server\node_modules\bytes\LICENSE
epae-movil\mock_server\node_modules\bytes\package.json
epae-movil\mock_server\node_modules\bytes\Readme.md
epae-movil\mock_server\node_modules\call-bind-apply-helpers\.eslintrc
epae-movil\mock_server\node_modules\call-bind-apply-helpers\.nycrc
epae-movil\mock_server\node_modules\call-bind-apply-helpers\actualApply.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\actualApply.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\applyBind.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\applyBind.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\CHANGELOG.md
epae-movil\mock_server\node_modules\call-bind-apply-helpers\functionApply.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\functionApply.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\functionCall.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\functionCall.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\index.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\index.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\LICENSE
epae-movil\mock_server\node_modules\call-bind-apply-helpers\package.json
epae-movil\mock_server\node_modules\call-bind-apply-helpers\README.md
epae-movil\mock_server\node_modules\call-bind-apply-helpers\reflectApply.d.ts
epae-movil\mock_server\node_modules\call-bind-apply-helpers\reflectApply.js
epae-movil\mock_server\node_modules\call-bind-apply-helpers\tsconfig.json
epae-movil\mock_server\node_modules\call-bind-apply-helpers\.github\FUNDING.yml
epae-movil\mock_server\node_modules\call-bind-apply-helpers\test\index.js
epae-movil\mock_server\node_modules\call-bound\.eslintrc
epae-movil\mock_server\node_modules\call-bound\.nycrc
epae-movil\mock_server\node_modules\call-bound\CHANGELOG.md
epae-movil\mock_server\node_modules\call-bound\index.d.ts
epae-movil\mock_server\node_modules\call-bound\index.js
epae-movil\mock_server\node_modules\call-bound\LICENSE
epae-movil\mock_server\node_modules\call-bound\package.json
epae-movil\mock_server\node_modules\call-bound\README.md
epae-movil\mock_server\node_modules\call-bound\tsconfig.json
epae-movil\mock_server\node_modules\call-bound\.github\FUNDING.yml
epae-movil\mock_server\node_modules\call-bound\test\index.js
epae-movil\mock_server\node_modules\camelcase\index.d.ts
epae-movil\mock_server\node_modules\camelcase\index.js
epae-movil\mock_server\node_modules\camelcase\license
epae-movil\mock_server\node_modules\camelcase\package.json
epae-movil\mock_server\node_modules\camelcase\readme.md
epae-movil\mock_server\node_modules\cliui\CHANGELOG.md
epae-movil\mock_server\node_modules\cliui\index.js
epae-movil\mock_server\node_modules\cliui\LICENSE.txt
epae-movil\mock_server\node_modules\cliui\package.json
epae-movil\mock_server\node_modules\cliui\README.md
epae-movil\mock_server\node_modules\color-convert\CHANGELOG.md
epae-movil\mock_server\node_modules\color-convert\conversions.js
epae-movil\mock_server\node_modules\color-convert\index.js
epae-movil\mock_server\node_modules\color-convert\LICENSE
epae-movil\mock_server\node_modules\color-convert\package.json
epae-movil\mock_server\node_modules\color-convert\README.md
epae-movil\mock_server\node_modules\color-convert\route.js
epae-movil\mock_server\node_modules\color-name\index.js
epae-movil\mock_server\node_modules\color-name\LICENSE
epae-movil\mock_server\node_modules\color-name\package.json
epae-movil\mock_server\node_modules\color-name\README.md
epae-movil\mock_server\node_modules\concat-stream\index.js
epae-movil\mock_server\node_modules\concat-stream\LICENSE
epae-movil\mock_server\node_modules\concat-stream\package.json
epae-movil\mock_server\node_modules\concat-stream\readme.md
epae-movil\mock_server\node_modules\content-disposition\HISTORY.md
epae-movil\mock_server\node_modules\content-disposition\index.js
epae-movil\mock_server\node_modules\content-disposition\LICENSE
epae-movil\mock_server\node_modules\content-disposition\package.json
epae-movil\mock_server\node_modules\content-disposition\README.md
epae-movil\mock_server\node_modules\content-type\HISTORY.md
epae-movil\mock_server\node_modules\content-type\index.js
epae-movil\mock_server\node_modules\content-type\LICENSE
epae-movil\mock_server\node_modules\content-type\package.json
epae-movil\mock_server\node_modules\content-type\README.md
epae-movil\mock_server\node_modules\cookie\index.js
epae-movil\mock_server\node_modules\cookie\LICENSE
epae-movil\mock_server\node_modules\cookie\package.json
epae-movil\mock_server\node_modules\cookie\README.md
epae-movil\mock_server\node_modules\cookie\SECURITY.md
epae-movil\mock_server\node_modules\cookie-signature\History.md
epae-movil\mock_server\node_modules\cookie-signature\index.js
epae-movil\mock_server\node_modules\cookie-signature\package.json
epae-movil\mock_server\node_modules\cookie-signature\Readme.md
epae-movil\mock_server\node_modules\core-util-is\LICENSE
epae-movil\mock_server\node_modules\core-util-is\package.json
epae-movil\mock_server\node_modules\core-util-is\README.md
epae-movil\mock_server\node_modules\core-util-is\lib\util.js
epae-movil\mock_server\node_modules\debug\.coveralls.yml
epae-movil\mock_server\node_modules\debug\.eslintrc
epae-movil\mock_server\node_modules\debug\.npmignore
epae-movil\mock_server\node_modules\debug\.travis.yml
epae-movil\mock_server\node_modules\debug\CHANGELOG.md
epae-movil\mock_server\node_modules\debug\component.json
epae-movil\mock_server\node_modules\debug\karma.conf.js
epae-movil\mock_server\node_modules\debug\LICENSE
epae-movil\mock_server\node_modules\debug\Makefile
epae-movil\mock_server\node_modules\debug\node.js
epae-movil\mock_server\node_modules\debug\package.json
epae-movil\mock_server\node_modules\debug\README.md
epae-movil\mock_server\node_modules\debug\src\browser.js
epae-movil\mock_server\node_modules\debug\src\debug.js
epae-movil\mock_server\node_modules\debug\src\index.js
epae-movil\mock_server\node_modules\debug\src\inspector-log.js
epae-movil\mock_server\node_modules\debug\src\node.js
epae-movil\mock_server\node_modules\decamelize\index.js
epae-movil\mock_server\node_modules\decamelize\license
epae-movil\mock_server\node_modules\decamelize\package.json
epae-movil\mock_server\node_modules\decamelize\readme.md
epae-movil\mock_server\node_modules\depd\History.md
epae-movil\mock_server\node_modules\depd\index.js
epae-movil\mock_server\node_modules\depd\LICENSE
epae-movil\mock_server\node_modules\depd\package.json
epae-movil\mock_server\node_modules\depd\Readme.md
epae-movil\mock_server\node_modules\depd\lib\browser\index.js
epae-movil\mock_server\node_modules\destroy\index.js
epae-movil\mock_server\node_modules\destroy\LICENSE
epae-movil\mock_server\node_modules\destroy\package.json
epae-movil\mock_server\node_modules\destroy\README.md
epae-movil\mock_server\node_modules\dijkstrajs\.travis.yml
epae-movil\mock_server\node_modules\dijkstrajs\CONTRIBUTING.md
epae-movil\mock_server\node_modules\dijkstrajs\dijkstra.js
epae-movil\mock_server\node_modules\dijkstrajs\LICENSE.md
epae-movil\mock_server\node_modules\dijkstrajs\package.json
epae-movil\mock_server\node_modules\dijkstrajs\README.md
epae-movil\mock_server\node_modules\dijkstrajs\test\dijkstra.test.js
epae-movil\mock_server\node_modules\dunder-proto\.eslintrc
epae-movil\mock_server\node_modules\dunder-proto\.nycrc
epae-movil\mock_server\node_modules\dunder-proto\CHANGELOG.md
epae-movil\mock_server\node_modules\dunder-proto\get.d.ts
epae-movil\mock_server\node_modules\dunder-proto\get.js
epae-movil\mock_server\node_modules\dunder-proto\LICENSE
epae-movil\mock_server\node_modules\dunder-proto\package.json
epae-movil\mock_server\node_modules\dunder-proto\README.md
epae-movil\mock_server\node_modules\dunder-proto\set.d.ts
epae-movil\mock_server\node_modules\dunder-proto\set.js
epae-movil\mock_server\node_modules\dunder-proto\tsconfig.json
epae-movil\mock_server\node_modules\dunder-proto\.github\FUNDING.yml
epae-movil\mock_server\node_modules\dunder-proto\test\get.js
epae-movil\mock_server\node_modules\dunder-proto\test\index.js
epae-movil\mock_server\node_modules\dunder-proto\test\set.js
epae-movil\mock_server\node_modules\ee-first\index.js
epae-movil\mock_server\node_modules\ee-first\LICENSE
epae-movil\mock_server\node_modules\ee-first\package.json
epae-movil\mock_server\node_modules\ee-first\README.md
epae-movil\mock_server\node_modules\emoji-regex\index.d.ts
epae-movil\mock_server\node_modules\emoji-regex\index.js
epae-movil\mock_server\node_modules\emoji-regex\LICENSE-MIT.txt
epae-movil\mock_server\node_modules\emoji-regex\package.json
epae-movil\mock_server\node_modules\emoji-regex\README.md
epae-movil\mock_server\node_modules\emoji-regex\text.js
epae-movil\mock_server\node_modules\emoji-regex\es2015\index.js
epae-movil\mock_server\node_modules\emoji-regex\es2015\text.js
epae-movil\mock_server\node_modules\encodeurl\index.js
epae-movil\mock_server\node_modules\encodeurl\LICENSE
epae-movil\mock_server\node_modules\encodeurl\package.json
epae-movil\mock_server\node_modules\encodeurl\README.md
epae-movil\mock_server\node_modules\es-define-property\.eslintrc
epae-movil\mock_server\node_modules\es-define-property\.nycrc
epae-movil\mock_server\node_modules\es-define-property\CHANGELOG.md
epae-movil\mock_server\node_modules\es-define-property\index.d.ts
epae-movil\mock_server\node_modules\es-define-property\index.js
epae-movil\mock_server\node_modules\es-define-property\LICENSE
epae-movil\mock_server\node_modules\es-define-property\package.json
epae-movil\mock_server\node_modules\es-define-property\README.md
epae-movil\mock_server\node_modules\es-define-property\tsconfig.json
epae-movil\mock_server\node_modules\es-define-property\.github\FUNDING.yml
epae-movil\mock_server\node_modules\es-define-property\test\index.js
epae-movil\mock_server\node_modules\es-errors\.eslintrc
epae-movil\mock_server\node_modules\es-errors\CHANGELOG.md
epae-movil\mock_server\node_modules\es-errors\eval.d.ts
epae-movil\mock_server\node_modules\es-errors\eval.js
epae-movil\mock_server\node_modules\es-errors\index.d.ts
epae-movil\mock_server\node_modules\es-errors\index.js
epae-movil\mock_server\node_modules\es-errors\LICENSE
epae-movil\mock_server\node_modules\es-errors\package.json
epae-movil\mock_server\node_modules\es-errors\range.d.ts
epae-movil\mock_server\node_modules\es-errors\range.js
epae-movil\mock_server\node_modules\es-errors\README.md
epae-movil\mock_server\node_modules\es-errors\ref.d.ts
epae-movil\mock_server\node_modules\es-errors\ref.js
epae-movil\mock_server\node_modules\es-errors\syntax.d.ts
epae-movil\mock_server\node_modules\es-errors\syntax.js
epae-movil\mock_server\node_modules\es-errors\tsconfig.json
epae-movil\mock_server\node_modules\es-errors\type.d.ts
epae-movil\mock_server\node_modules\es-errors\type.js
epae-movil\mock_server\node_modules\es-errors\uri.d.ts
epae-movil\mock_server\node_modules\es-errors\uri.js
epae-movil\mock_server\node_modules\es-errors\.github\FUNDING.yml
epae-movil\mock_server\node_modules\es-errors\test\index.js
epae-movil\mock_server\node_modules\es-object-atoms\.eslintrc
epae-movil\mock_server\node_modules\es-object-atoms\CHANGELOG.md
epae-movil\mock_server\node_modules\es-object-atoms\index.d.ts
epae-movil\mock_server\node_modules\es-object-atoms\index.js
epae-movil\mock_server\node_modules\es-object-atoms\isObject.d.ts
epae-movil\mock_server\node_modules\es-object-atoms\isObject.js
epae-movil\mock_server\node_modules\es-object-atoms\LICENSE
epae-movil\mock_server\node_modules\es-object-atoms\package.json
epae-movil\mock_server\node_modules\es-object-atoms\README.md
epae-movil\mock_server\node_modules\es-object-atoms\RequireObjectCoercible.d.ts
epae-movil\mock_server\node_modules\es-object-atoms\RequireObjectCoercible.js
epae-movil\mock_server\node_modules\es-object-atoms\ToObject.d.ts
epae-movil\mock_server\node_modules\es-object-atoms\ToObject.js
epae-movil\mock_server\node_modules\es-object-atoms\tsconfig.json
epae-movil\mock_server\node_modules\es-object-atoms\.github\FUNDING.yml
epae-movil\mock_server\node_modules\es-object-atoms\test\index.js
epae-movil\mock_server\node_modules\escape-html\index.js
epae-movil\mock_server\node_modules\escape-html\LICENSE
epae-movil\mock_server\node_modules\escape-html\package.json
epae-movil\mock_server\node_modules\escape-html\Readme.md
epae-movil\mock_server\node_modules\etag\HISTORY.md
epae-movil\mock_server\node_modules\etag\index.js
epae-movil\mock_server\node_modules\etag\LICENSE
epae-movil\mock_server\node_modules\etag\package.json
epae-movil\mock_server\node_modules\etag\README.md
epae-movil\mock_server\node_modules\express\History.md
epae-movil\mock_server\node_modules\express\index.js
epae-movil\mock_server\node_modules\express\LICENSE
epae-movil\mock_server\node_modules\express\package.json
epae-movil\mock_server\node_modules\express\Readme.md
epae-movil\mock_server\node_modules\express\lib\application.js
epae-movil\mock_server\node_modules\express\lib\express.js
epae-movil\mock_server\node_modules\express\lib\request.js
epae-movil\mock_server\node_modules\express\lib\response.js
epae-movil\mock_server\node_modules\express\lib\utils.js
epae-movil\mock_server\node_modules\express\lib\view.js
epae-movil\mock_server\node_modules\express\lib\middleware\init.js
epae-movil\mock_server\node_modules\express\lib\middleware\query.js
epae-movil\mock_server\node_modules\express\lib\router\index.js
epae-movil\mock_server\node_modules\express\lib\router\layer.js
epae-movil\mock_server\node_modules\express\lib\router\route.js
epae-movil\mock_server\node_modules\finalhandler\HISTORY.md
epae-movil\mock_server\node_modules\finalhandler\index.js
epae-movil\mock_server\node_modules\finalhandler\LICENSE
epae-movil\mock_server\node_modules\finalhandler\package.json
epae-movil\mock_server\node_modules\finalhandler\README.md
epae-movil\mock_server\node_modules\finalhandler\SECURITY.md
epae-movil\mock_server\node_modules\find-up\index.d.ts
epae-movil\mock_server\node_modules\find-up\index.js
epae-movil\mock_server\node_modules\find-up\license
epae-movil\mock_server\node_modules\find-up\package.json
epae-movil\mock_server\node_modules\find-up\readme.md
epae-movil\mock_server\node_modules\forwarded\HISTORY.md
epae-movil\mock_server\node_modules\forwarded\index.js
epae-movil\mock_server\node_modules\forwarded\LICENSE
epae-movil\mock_server\node_modules\forwarded\package.json
epae-movil\mock_server\node_modules\forwarded\README.md
epae-movil\mock_server\node_modules\fresh\HISTORY.md
epae-movil\mock_server\node_modules\fresh\index.js
epae-movil\mock_server\node_modules\fresh\LICENSE
epae-movil\mock_server\node_modules\fresh\package.json
epae-movil\mock_server\node_modules\fresh\README.md
epae-movil\mock_server\node_modules\function-bind\.eslintrc
epae-movil\mock_server\node_modules\function-bind\.nycrc
epae-movil\mock_server\node_modules\function-bind\CHANGELOG.md
epae-movil\mock_server\node_modules\function-bind\implementation.js
epae-movil\mock_server\node_modules\function-bind\index.js
epae-movil\mock_server\node_modules\function-bind\LICENSE
epae-movil\mock_server\node_modules\function-bind\package.json
epae-movil\mock_server\node_modules\function-bind\README.md
epae-movil\mock_server\node_modules\function-bind\.github\FUNDING.yml
epae-movil\mock_server\node_modules\function-bind\.github\SECURITY.md
epae-movil\mock_server\node_modules\function-bind\test\.eslintrc
epae-movil\mock_server\node_modules\function-bind\test\index.js
epae-movil\mock_server\node_modules\get-caller-file\index.d.ts
epae-movil\mock_server\node_modules\get-caller-file\index.js
epae-movil\mock_server\node_modules\get-caller-file\index.js.map
epae-movil\mock_server\node_modules\get-caller-file\LICENSE.md
epae-movil\mock_server\node_modules\get-caller-file\package.json
epae-movil\mock_server\node_modules\get-caller-file\README.md
epae-movil\mock_server\node_modules\get-intrinsic\.eslintrc
epae-movil\mock_server\node_modules\get-intrinsic\.nycrc
epae-movil\mock_server\node_modules\get-intrinsic\CHANGELOG.md
epae-movil\mock_server\node_modules\get-intrinsic\index.js
epae-movil\mock_server\node_modules\get-intrinsic\LICENSE
epae-movil\mock_server\node_modules\get-intrinsic\package.json
epae-movil\mock_server\node_modules\get-intrinsic\README.md
epae-movil\mock_server\node_modules\get-intrinsic\.github\FUNDING.yml
epae-movil\mock_server\node_modules\get-intrinsic\test\GetIntrinsic.js
epae-movil\mock_server\node_modules\get-proto\.eslintrc
epae-movil\mock_server\node_modules\get-proto\.nycrc
epae-movil\mock_server\node_modules\get-proto\CHANGELOG.md
epae-movil\mock_server\node_modules\get-proto\index.d.ts
epae-movil\mock_server\node_modules\get-proto\index.js
epae-movil\mock_server\node_modules\get-proto\LICENSE
epae-movil\mock_server\node_modules\get-proto\Object.getPrototypeOf.d.ts
epae-movil\mock_server\node_modules\get-proto\Object.getPrototypeOf.js
epae-movil\mock_server\node_modules\get-proto\package.json
epae-movil\mock_server\node_modules\get-proto\README.md
epae-movil\mock_server\node_modules\get-proto\Reflect.getPrototypeOf.d.ts
epae-movil\mock_server\node_modules\get-proto\Reflect.getPrototypeOf.js
epae-movil\mock_server\node_modules\get-proto\tsconfig.json
epae-movil\mock_server\node_modules\get-proto\.github\FUNDING.yml
epae-movil\mock_server\node_modules\get-proto\test\index.js
epae-movil\mock_server\node_modules\gopd\.eslintrc
epae-movil\mock_server\node_modules\gopd\CHANGELOG.md
epae-movil\mock_server\node_modules\gopd\gOPD.d.ts
epae-movil\mock_server\node_modules\gopd\gOPD.js
epae-movil\mock_server\node_modules\gopd\index.d.ts
epae-movil\mock_server\node_modules\gopd\index.js
epae-movil\mock_server\node_modules\gopd\LICENSE
epae-movil\mock_server\node_modules\gopd\package.json
epae-movil\mock_server\node_modules\gopd\README.md
epae-movil\mock_server\node_modules\gopd\tsconfig.json
epae-movil\mock_server\node_modules\gopd\.github\FUNDING.yml
epae-movil\mock_server\node_modules\gopd\test\index.js
epae-movil\mock_server\node_modules\has-symbols\.eslintrc
epae-movil\mock_server\node_modules\has-symbols\.nycrc
epae-movil\mock_server\node_modules\has-symbols\CHANGELOG.md
epae-movil\mock_server\node_modules\has-symbols\index.d.ts
epae-movil\mock_server\node_modules\has-symbols\index.js
epae-movil\mock_server\node_modules\has-symbols\LICENSE
epae-movil\mock_server\node_modules\has-symbols\package.json
epae-movil\mock_server\node_modules\has-symbols\README.md
epae-movil\mock_server\node_modules\has-symbols\shams.d.ts
epae-movil\mock_server\node_modules\has-symbols\shams.js
epae-movil\mock_server\node_modules\has-symbols\tsconfig.json
epae-movil\mock_server\node_modules\has-symbols\.github\FUNDING.yml
epae-movil\mock_server\node_modules\has-symbols\test\index.js
epae-movil\mock_server\node_modules\has-symbols\test\tests.js
epae-movil\mock_server\node_modules\has-symbols\test\shams\core-js.js
epae-movil\mock_server\node_modules\has-symbols\test\shams\get-own-property-symbols.js
epae-movil\mock_server\node_modules\hasown\.nycrc
epae-movil\mock_server\node_modules\hasown\CHANGELOG.md
epae-movil\mock_server\node_modules\hasown\eslint.config.mjs
epae-movil\mock_server\node_modules\hasown\index.d.ts
epae-movil\mock_server\node_modules\hasown\index.js
epae-movil\mock_server\node_modules\hasown\LICENSE
epae-movil\mock_server\node_modules\hasown\package.json
epae-movil\mock_server\node_modules\hasown\README.md
epae-movil\mock_server\node_modules\hasown\tsconfig.json
epae-movil\mock_server\node_modules\hasown\.github\FUNDING.yml
epae-movil\mock_server\node_modules\http-errors\HISTORY.md
epae-movil\mock_server\node_modules\http-errors\index.js
epae-movil\mock_server\node_modules\http-errors\LICENSE
epae-movil\mock_server\node_modules\http-errors\package.json
epae-movil\mock_server\node_modules\http-errors\README.md
epae-movil\mock_server\node_modules\iconv-lite\Changelog.md
epae-movil\mock_server\node_modules\iconv-lite\LICENSE
epae-movil\mock_server\node_modules\iconv-lite\package.json
epae-movil\mock_server\node_modules\iconv-lite\README.md
epae-movil\mock_server\node_modules\iconv-lite\encodings\dbcs-codec.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\dbcs-data.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\index.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\internal.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\sbcs-codec.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\sbcs-data-generated.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\sbcs-data.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\utf16.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\utf7.js
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\big5-added.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\cp936.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\cp949.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\cp950.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\eucjp.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\gb18030-ranges.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\gbk-added.json
epae-movil\mock_server\node_modules\iconv-lite\encodings\tables\shiftjis.json
epae-movil\mock_server\node_modules\iconv-lite\lib\bom-handling.js
epae-movil\mock_server\node_modules\iconv-lite\lib\extend-node.js
epae-movil\mock_server\node_modules\iconv-lite\lib\index.d.ts
epae-movil\mock_server\node_modules\iconv-lite\lib\index.js
epae-movil\mock_server\node_modules\iconv-lite\lib\streams.js
epae-movil\mock_server\node_modules\inherits\inherits.js
epae-movil\mock_server\node_modules\inherits\inherits_browser.js
epae-movil\mock_server\node_modules\inherits\LICENSE
epae-movil\mock_server\node_modules\inherits\package.json
epae-movil\mock_server\node_modules\inherits\README.md
epae-movil\mock_server\node_modules\ipaddr.js\ipaddr.min.js
epae-movil\mock_server\node_modules\ipaddr.js\LICENSE
epae-movil\mock_server\node_modules\ipaddr.js\package.json
epae-movil\mock_server\node_modules\ipaddr.js\README.md
epae-movil\mock_server\node_modules\ipaddr.js\lib\ipaddr.js
epae-movil\mock_server\node_modules\ipaddr.js\lib\ipaddr.js.d.ts
epae-movil\mock_server\node_modules\is-fullwidth-code-point\index.d.ts
epae-movil\mock_server\node_modules\is-fullwidth-code-point\index.js
epae-movil\mock_server\node_modules\is-fullwidth-code-point\license
epae-movil\mock_server\node_modules\is-fullwidth-code-point\package.json
epae-movil\mock_server\node_modules\is-fullwidth-code-point\readme.md
epae-movil\mock_server\node_modules\isarray\.npmignore
epae-movil\mock_server\node_modules\isarray\.travis.yml
epae-movil\mock_server\node_modules\isarray\component.json
epae-movil\mock_server\node_modules\isarray\index.js
epae-movil\mock_server\node_modules\isarray\Makefile
epae-movil\mock_server\node_modules\isarray\package.json
epae-movil\mock_server\node_modules\isarray\README.md
epae-movil\mock_server\node_modules\isarray\test.js
epae-movil\mock_server\node_modules\locate-path\index.d.ts
epae-movil\mock_server\node_modules\locate-path\index.js
epae-movil\mock_server\node_modules\locate-path\license
epae-movil\mock_server\node_modules\locate-path\package.json
epae-movil\mock_server\node_modules\locate-path\readme.md
epae-movil\mock_server\node_modules\math-intrinsics\.eslintrc
epae-movil\mock_server\node_modules\math-intrinsics\abs.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\abs.js
epae-movil\mock_server\node_modules\math-intrinsics\CHANGELOG.md
epae-movil\mock_server\node_modules\math-intrinsics\floor.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\floor.js
epae-movil\mock_server\node_modules\math-intrinsics\isFinite.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\isFinite.js
epae-movil\mock_server\node_modules\math-intrinsics\isInteger.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\isInteger.js
epae-movil\mock_server\node_modules\math-intrinsics\isNaN.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\isNaN.js
epae-movil\mock_server\node_modules\math-intrinsics\isNegativeZero.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\isNegativeZero.js
epae-movil\mock_server\node_modules\math-intrinsics\LICENSE
epae-movil\mock_server\node_modules\math-intrinsics\max.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\max.js
epae-movil\mock_server\node_modules\math-intrinsics\min.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\min.js
epae-movil\mock_server\node_modules\math-intrinsics\mod.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\mod.js
epae-movil\mock_server\node_modules\math-intrinsics\package.json
epae-movil\mock_server\node_modules\math-intrinsics\pow.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\pow.js
epae-movil\mock_server\node_modules\math-intrinsics\README.md
epae-movil\mock_server\node_modules\math-intrinsics\round.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\round.js
epae-movil\mock_server\node_modules\math-intrinsics\sign.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\sign.js
epae-movil\mock_server\node_modules\math-intrinsics\tsconfig.json
epae-movil\mock_server\node_modules\math-intrinsics\.github\FUNDING.yml
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxArrayLength.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxArrayLength.js
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxSafeInteger.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxSafeInteger.js
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxValue.d.ts
epae-movil\mock_server\node_modules\math-intrinsics\constants\maxValue.js
epae-movil\mock_server\node_modules\math-intrinsics\test\index.js
epae-movil\mock_server\node_modules\media-typer\HISTORY.md
epae-movil\mock_server\node_modules\media-typer\index.js
epae-movil\mock_server\node_modules\media-typer\LICENSE
epae-movil\mock_server\node_modules\media-typer\package.json
epae-movil\mock_server\node_modules\media-typer\README.md
epae-movil\mock_server\node_modules\merge-descriptors\HISTORY.md
epae-movil\mock_server\node_modules\merge-descriptors\index.js
epae-movil\mock_server\node_modules\merge-descriptors\LICENSE
epae-movil\mock_server\node_modules\merge-descriptors\package.json
epae-movil\mock_server\node_modules\merge-descriptors\README.md
epae-movil\mock_server\node_modules\methods\HISTORY.md
epae-movil\mock_server\node_modules\methods\index.js
epae-movil\mock_server\node_modules\methods\LICENSE
epae-movil\mock_server\node_modules\methods\package.json
epae-movil\mock_server\node_modules\methods\README.md
epae-movil\mock_server\node_modules\mime\.npmignore
epae-movil\mock_server\node_modules\mime\CHANGELOG.md
epae-movil\mock_server\node_modules\mime\cli.js
epae-movil\mock_server\node_modules\mime\LICENSE
epae-movil\mock_server\node_modules\mime\mime.js
epae-movil\mock_server\node_modules\mime\package.json
epae-movil\mock_server\node_modules\mime\README.md
epae-movil\mock_server\node_modules\mime\types.json
epae-movil\mock_server\node_modules\mime\src\build.js
epae-movil\mock_server\node_modules\mime\src\test.js
epae-movil\mock_server\node_modules\mime-db\db.json
epae-movil\mock_server\node_modules\mime-db\HISTORY.md
epae-movil\mock_server\node_modules\mime-db\index.js
epae-movil\mock_server\node_modules\mime-db\LICENSE
epae-movil\mock_server\node_modules\mime-db\package.json
epae-movil\mock_server\node_modules\mime-db\README.md
epae-movil\mock_server\node_modules\mime-types\HISTORY.md
epae-movil\mock_server\node_modules\mime-types\index.js
epae-movil\mock_server\node_modules\mime-types\LICENSE
epae-movil\mock_server\node_modules\mime-types\package.json
epae-movil\mock_server\node_modules\mime-types\README.md
epae-movil\mock_server\node_modules\minimist\.eslintrc
epae-movil\mock_server\node_modules\minimist\.nycrc
epae-movil\mock_server\node_modules\minimist\CHANGELOG.md
epae-movil\mock_server\node_modules\minimist\index.js
epae-movil\mock_server\node_modules\minimist\LICENSE
epae-movil\mock_server\node_modules\minimist\package.json
epae-movil\mock_server\node_modules\minimist\README.md
epae-movil\mock_server\node_modules\minimist\.github\FUNDING.yml
epae-movil\mock_server\node_modules\minimist\example\parse.js
epae-movil\mock_server\node_modules\minimist\test\all_bool.js
epae-movil\mock_server\node_modules\minimist\test\bool.js
epae-movil\mock_server\node_modules\minimist\test\dash.js
epae-movil\mock_server\node_modules\minimist\test\default_bool.js
epae-movil\mock_server\node_modules\minimist\test\dotted.js
epae-movil\mock_server\node_modules\minimist\test\kv_short.js
epae-movil\mock_server\node_modules\minimist\test\long.js
epae-movil\mock_server\node_modules\minimist\test\num.js
epae-movil\mock_server\node_modules\minimist\test\parse.js
epae-movil\mock_server\node_modules\minimist\test\parse_modified.js
epae-movil\mock_server\node_modules\minimist\test\proto.js
epae-movil\mock_server\node_modules\minimist\test\short.js
epae-movil\mock_server\node_modules\minimist\test\stop_early.js
epae-movil\mock_server\node_modules\minimist\test\unknown.js
epae-movil\mock_server\node_modules\minimist\test\whitespace.js
epae-movil\mock_server\node_modules\mkdirp\index.js
epae-movil\mock_server\node_modules\mkdirp\LICENSE
epae-movil\mock_server\node_modules\mkdirp\package.json
epae-movil\mock_server\node_modules\mkdirp\readme.markdown
epae-movil\mock_server\node_modules\mkdirp\bin\cmd.js
epae-movil\mock_server\node_modules\mkdirp\bin\usage.txt
epae-movil\mock_server\node_modules\ms\index.js
epae-movil\mock_server\node_modules\ms\license.md
epae-movil\mock_server\node_modules\ms\package.json
epae-movil\mock_server\node_modules\ms\readme.md
epae-movil\mock_server\node_modules\multer\index.js
epae-movil\mock_server\node_modules\multer\LICENSE
epae-movil\mock_server\node_modules\multer\package.json
epae-movil\mock_server\node_modules\multer\README.md
epae-movil\mock_server\node_modules\multer\lib\counter.js
epae-movil\mock_server\node_modules\multer\lib\file-appender.js
epae-movil\mock_server\node_modules\multer\lib\make-middleware.js
epae-movil\mock_server\node_modules\multer\lib\multer-error.js
epae-movil\mock_server\node_modules\multer\lib\remove-uploaded-files.js
epae-movil\mock_server\node_modules\multer\storage\disk.js
epae-movil\mock_server\node_modules\multer\storage\memory.js
epae-movil\mock_server\node_modules\negotiator\HISTORY.md
epae-movil\mock_server\node_modules\negotiator\index.js
epae-movil\mock_server\node_modules\negotiator\LICENSE
epae-movil\mock_server\node_modules\negotiator\package.json
epae-movil\mock_server\node_modules\negotiator\README.md
epae-movil\mock_server\node_modules\negotiator\lib\charset.js
epae-movil\mock_server\node_modules\negotiator\lib\encoding.js
epae-movil\mock_server\node_modules\negotiator\lib\language.js
epae-movil\mock_server\node_modules\negotiator\lib\mediaType.js
epae-movil\mock_server\node_modules\object-assign\index.js
epae-movil\mock_server\node_modules\object-assign\license
epae-movil\mock_server\node_modules\object-assign\package.json
epae-movil\mock_server\node_modules\object-assign\readme.md
epae-movil\mock_server\node_modules\object-inspect\CHANGELOG.md
epae-movil\mock_server\node_modules\object-inspect\index.js
epae-movil\mock_server\node_modules\object-inspect\LICENSE
epae-movil\mock_server\node_modules\object-inspect\package-support.json
epae-movil\mock_server\node_modules\object-inspect\package.json
epae-movil\mock_server\node_modules\object-inspect\readme.markdown
epae-movil\mock_server\node_modules\object-inspect\stringWidth.js
epae-movil\mock_server\node_modules\object-inspect\stringWidthRanges.js
epae-movil\mock_server\node_modules\object-inspect\util.inspect.js
epae-movil\mock_server\node_modules\object-inspect\.github\FUNDING.yml
epae-movil\mock_server\node_modules\on-finished\index.js
epae-movil\mock_server\node_modules\on-finished\LICENSE
epae-movil\mock_server\node_modules\on-finished\package.json
epae-movil\mock_server\node_modules\on-finished\README.md
epae-movil\mock_server\node_modules\p-limit\index.d.ts
epae-movil\mock_server\node_modules\p-limit\index.js
epae-movil\mock_server\node_modules\p-limit\license
epae-movil\mock_server\node_modules\p-limit\package.json
epae-movil\mock_server\node_modules\p-limit\readme.md
epae-movil\mock_server\node_modules\p-locate\index.d.ts
epae-movil\mock_server\node_modules\p-locate\index.js
epae-movil\mock_server\node_modules\p-locate\license
epae-movil\mock_server\node_modules\p-locate\package.json
epae-movil\mock_server\node_modules\p-locate\readme.md
epae-movil\mock_server\node_modules\p-try\index.d.ts
epae-movil\mock_server\node_modules\p-try\index.js
epae-movil\mock_server\node_modules\p-try\license
epae-movil\mock_server\node_modules\p-try\package.json
epae-movil\mock_server\node_modules\p-try\readme.md
epae-movil\mock_server\node_modules\parseurl\HISTORY.md
epae-movil\mock_server\node_modules\parseurl\index.js
epae-movil\mock_server\node_modules\parseurl\LICENSE
epae-movil\mock_server\node_modules\parseurl\package.json
epae-movil\mock_server\node_modules\parseurl\README.md
epae-movil\mock_server\node_modules\path-exists\index.d.ts
epae-movil\mock_server\node_modules\path-exists\index.js
epae-movil\mock_server\node_modules\path-exists\license
epae-movil\mock_server\node_modules\path-exists\package.json
epae-movil\mock_server\node_modules\path-exists\readme.md
epae-movil\mock_server\node_modules\path-to-regexp\index.js
epae-movil\mock_server\node_modules\path-to-regexp\LICENSE
epae-movil\mock_server\node_modules\path-to-regexp\package.json
epae-movil\mock_server\node_modules\path-to-regexp\Readme.md
epae-movil\mock_server\node_modules\pngjs\.eslintignore
epae-movil\mock_server\node_modules\pngjs\.eslintrc.json
epae-movil\mock_server\node_modules\pngjs\.prettierignore
epae-movil\mock_server\node_modules\pngjs\browser.js
epae-movil\mock_server\node_modules\pngjs\LICENSE
epae-movil\mock_server\node_modules\pngjs\package.json
epae-movil\mock_server\node_modules\pngjs\README.md
epae-movil\mock_server\node_modules\pngjs\coverage\lcov.info
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\base.css
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\bitmapper.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\bitpacker.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\block-navigation.js
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\chunkstream.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\constants.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\crc.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\favicon.png
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\filter-pack.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\filter-parse-async.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\filter-parse-sync.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\filter-parse.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\format-normaliser.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\index.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\interlace.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\packer-async.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\packer-sync.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\packer.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\paeth-predictor.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\parser-async.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\parser-sync.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\parser.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\png-sync.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\png.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\prettify.css
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\prettify.js
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\sort-arrow-sprite.png
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\sorter.js
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\sync-inflate.js.html
epae-movil\mock_server\node_modules\pngjs\coverage\lcov-report\sync-reader.js.html
epae-movil\mock_server\node_modules\pngjs\lib\bitmapper.js
epae-movil\mock_server\node_modules\pngjs\lib\bitpacker.js
epae-movil\mock_server\node_modules\pngjs\lib\chunkstream.js
epae-movil\mock_server\node_modules\pngjs\lib\constants.js
epae-movil\mock_server\node_modules\pngjs\lib\crc.js
epae-movil\mock_server\node_modules\pngjs\lib\filter-pack.js
epae-movil\mock_server\node_modules\pngjs\lib\filter-parse-async.js
epae-movil\mock_server\node_modules\pngjs\lib\filter-parse-sync.js
epae-movil\mock_server\node_modules\pngjs\lib\filter-parse.js
epae-movil\mock_server\node_modules\pngjs\lib\format-normaliser.js
epae-movil\mock_server\node_modules\pngjs\lib\interlace.js
epae-movil\mock_server\node_modules\pngjs\lib\packer-async.js
epae-movil\mock_server\node_modules\pngjs\lib\packer-sync.js
epae-movil\mock_server\node_modules\pngjs\lib\packer.js
epae-movil\mock_server\node_modules\pngjs\lib\paeth-predictor.js
epae-movil\mock_server\node_modules\pngjs\lib\parser-async.js
epae-movil\mock_server\node_modules\pngjs\lib\parser-sync.js
epae-movil\mock_server\node_modules\pngjs\lib\parser.js
epae-movil\mock_server\node_modules\pngjs\lib\png-sync.js
epae-movil\mock_server\node_modules\pngjs\lib\png.js
epae-movil\mock_server\node_modules\pngjs\lib\sync-inflate.js
epae-movil\mock_server\node_modules\pngjs\lib\sync-reader.js
epae-movil\mock_server\node_modules\process-nextick-args\index.js
epae-movil\mock_server\node_modules\process-nextick-args\license.md
epae-movil\mock_server\node_modules\process-nextick-args\package.json
epae-movil\mock_server\node_modules\process-nextick-args\readme.md
epae-movil\mock_server\node_modules\proxy-addr\HISTORY.md
epae-movil\mock_server\node_modules\proxy-addr\index.js
epae-movil\mock_server\node_modules\proxy-addr\LICENSE
epae-movil\mock_server\node_modules\proxy-addr\package.json
epae-movil\mock_server\node_modules\proxy-addr\README.md
epae-movil\mock_server\node_modules\qrcode\license
epae-movil\mock_server\node_modules\qrcode\package.json
epae-movil\mock_server\node_modules\qrcode\README.md
epae-movil\mock_server\node_modules\qrcode\bin\qrcode
epae-movil\mock_server\node_modules\qrcode\helper\to-sjis-browser.js
epae-movil\mock_server\node_modules\qrcode\helper\to-sjis.js
epae-movil\mock_server\node_modules\qrcode\lib\browser.js
epae-movil\mock_server\node_modules\qrcode\lib\can-promise.js
epae-movil\mock_server\node_modules\qrcode\lib\index.js
epae-movil\mock_server\node_modules\qrcode\lib\server.js
epae-movil\mock_server\node_modules\qrcode\lib\core\alignment-pattern.js
epae-movil\mock_server\node_modules\qrcode\lib\core\alphanumeric-data.js
epae-movil\mock_server\node_modules\qrcode\lib\core\bit-buffer.js
epae-movil\mock_server\node_modules\qrcode\lib\core\bit-matrix.js
epae-movil\mock_server\node_modules\qrcode\lib\core\byte-data.js
epae-movil\mock_server\node_modules\qrcode\lib\core\error-correction-code.js
epae-movil\mock_server\node_modules\qrcode\lib\core\error-correction-level.js
epae-movil\mock_server\node_modules\qrcode\lib\core\finder-pattern.js
epae-movil\mock_server\node_modules\qrcode\lib\core\format-info.js
epae-movil\mock_server\node_modules\qrcode\lib\core\galois-field.js
epae-movil\mock_server\node_modules\qrcode\lib\core\kanji-data.js
epae-movil\mock_server\node_modules\qrcode\lib\core\mask-pattern.js
epae-movil\mock_server\node_modules\qrcode\lib\core\mode.js
epae-movil\mock_server\node_modules\qrcode\lib\core\numeric-data.js
epae-movil\mock_server\node_modules\qrcode\lib\core\polynomial.js
epae-movil\mock_server\node_modules\qrcode\lib\core\qrcode.js
epae-movil\mock_server\node_modules\qrcode\lib\core\reed-solomon-encoder.js
epae-movil\mock_server\node_modules\qrcode\lib\core\regex.js
epae-movil\mock_server\node_modules\qrcode\lib\core\segments.js
epae-movil\mock_server\node_modules\qrcode\lib\core\utils.js
epae-movil\mock_server\node_modules\qrcode\lib\core\version-check.js
epae-movil\mock_server\node_modules\qrcode\lib\core\version.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\canvas.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\png.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\svg-tag.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\svg.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\terminal.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\utf8.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\utils.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\terminal\terminal-small.js
epae-movil\mock_server\node_modules\qrcode\lib\renderer\terminal\terminal.js
epae-movil\mock_server\node_modules\qs\.editorconfig
epae-movil\mock_server\node_modules\qs\.nycrc
epae-movil\mock_server\node_modules\qs\CHANGELOG.md
epae-movil\mock_server\node_modules\qs\eslint.config.mjs
epae-movil\mock_server\node_modules\qs\LICENSE.md
epae-movil\mock_server\node_modules\qs\package.json
epae-movil\mock_server\node_modules\qs\README.md
epae-movil\mock_server\node_modules\qs\.github\FUNDING.yml
epae-movil\mock_server\node_modules\qs\.github\SECURITY.md
epae-movil\mock_server\node_modules\qs\.github\THREAT_MODEL.md
epae-movil\mock_server\node_modules\qs\dist\qs.js
epae-movil\mock_server\node_modules\qs\lib\formats.js
epae-movil\mock_server\node_modules\qs\lib\index.js
epae-movil\mock_server\node_modules\qs\lib\parse.js
epae-movil\mock_server\node_modules\qs\lib\stringify.js
epae-movil\mock_server\node_modules\qs\lib\utils.js
epae-movil\mock_server\node_modules\qs\test\empty-keys-cases.js
epae-movil\mock_server\node_modules\qs\test\parse.js
epae-movil\mock_server\node_modules\qs\test\stringify.js
epae-movil\mock_server\node_modules\qs\test\utils.js
epae-movil\mock_server\node_modules\range-parser\HISTORY.md
epae-movil\mock_server\node_modules\range-parser\index.js
epae-movil\mock_server\node_modules\range-parser\LICENSE
epae-movil\mock_server\node_modules\range-parser\package.json
epae-movil\mock_server\node_modules\range-parser\README.md
epae-movil\mock_server\node_modules\raw-body\index.d.ts
epae-movil\mock_server\node_modules\raw-body\index.js
epae-movil\mock_server\node_modules\raw-body\LICENSE
epae-movil\mock_server\node_modules\raw-body\package.json
epae-movil\mock_server\node_modules\raw-body\README.md
epae-movil\mock_server\node_modules\readable-stream\.travis.yml
epae-movil\mock_server\node_modules\readable-stream\CONTRIBUTING.md
epae-movil\mock_server\node_modules\readable-stream\duplex-browser.js
epae-movil\mock_server\node_modules\readable-stream\duplex.js
epae-movil\mock_server\node_modules\readable-stream\GOVERNANCE.md
epae-movil\mock_server\node_modules\readable-stream\LICENSE
epae-movil\mock_server\node_modules\readable-stream\package.json
epae-movil\mock_server\node_modules\readable-stream\passthrough.js
epae-movil\mock_server\node_modules\readable-stream\readable-browser.js
epae-movil\mock_server\node_modules\readable-stream\readable.js
epae-movil\mock_server\node_modules\readable-stream\README.md
epae-movil\mock_server\node_modules\readable-stream\transform.js
epae-movil\mock_server\node_modules\readable-stream\writable-browser.js
epae-movil\mock_server\node_modules\readable-stream\writable.js
epae-movil\mock_server\node_modules\readable-stream\doc\wg-meetings\2015-01-30.md
epae-movil\mock_server\node_modules\readable-stream\lib\_stream_duplex.js
epae-movil\mock_server\node_modules\readable-stream\lib\_stream_passthrough.js
epae-movil\mock_server\node_modules\readable-stream\lib\_stream_readable.js
epae-movil\mock_server\node_modules\readable-stream\lib\_stream_transform.js
epae-movil\mock_server\node_modules\readable-stream\lib\_stream_writable.js
epae-movil\mock_server\node_modules\readable-stream\lib\internal\streams\BufferList.js
epae-movil\mock_server\node_modules\readable-stream\lib\internal\streams\destroy.js
epae-movil\mock_server\node_modules\readable-stream\lib\internal\streams\stream-browser.js
epae-movil\mock_server\node_modules\readable-stream\lib\internal\streams\stream.js
epae-movil\mock_server\node_modules\readable-stream\node_modules\safe-buffer\index.d.ts
epae-movil\mock_server\node_modules\readable-stream\node_modules\safe-buffer\index.js
epae-movil\mock_server\node_modules\readable-stream\node_modules\safe-buffer\LICENSE
epae-movil\mock_server\node_modules\readable-stream\node_modules\safe-buffer\package.json
epae-movil\mock_server\node_modules\readable-stream\node_modules\safe-buffer\README.md
epae-movil\mock_server\node_modules\require-directory\.jshintrc
epae-movil\mock_server\node_modules\require-directory\.npmignore
epae-movil\mock_server\node_modules\require-directory\.travis.yml
epae-movil\mock_server\node_modules\require-directory\index.js
epae-movil\mock_server\node_modules\require-directory\LICENSE
epae-movil\mock_server\node_modules\require-directory\package.json
epae-movil\mock_server\node_modules\require-directory\README.markdown
epae-movil\mock_server\node_modules\require-main-filename\CHANGELOG.md
epae-movil\mock_server\node_modules\require-main-filename\index.js
epae-movil\mock_server\node_modules\require-main-filename\LICENSE.txt
epae-movil\mock_server\node_modules\require-main-filename\package.json
epae-movil\mock_server\node_modules\require-main-filename\README.md
epae-movil\mock_server\node_modules\safe-buffer\index.d.ts
epae-movil\mock_server\node_modules\safe-buffer\index.js
epae-movil\mock_server\node_modules\safe-buffer\LICENSE
epae-movil\mock_server\node_modules\safe-buffer\package.json
epae-movil\mock_server\node_modules\safe-buffer\README.md
epae-movil\mock_server\node_modules\safer-buffer\dangerous.js
epae-movil\mock_server\node_modules\safer-buffer\LICENSE
epae-movil\mock_server\node_modules\safer-buffer\package.json
epae-movil\mock_server\node_modules\safer-buffer\Porting-Buffer.md
epae-movil\mock_server\node_modules\safer-buffer\Readme.md
epae-movil\mock_server\node_modules\safer-buffer\safer.js
epae-movil\mock_server\node_modules\safer-buffer\tests.js
epae-movil\mock_server\node_modules\send\HISTORY.md
epae-movil\mock_server\node_modules\send\index.js
epae-movil\mock_server\node_modules\send\LICENSE
epae-movil\mock_server\node_modules\send\package.json
epae-movil\mock_server\node_modules\send\README.md
epae-movil\mock_server\node_modules\send\SECURITY.md
epae-movil\mock_server\node_modules\send\node_modules\ms\index.js
epae-movil\mock_server\node_modules\send\node_modules\ms\license.md
epae-movil\mock_server\node_modules\send\node_modules\ms\package.json
epae-movil\mock_server\node_modules\send\node_modules\ms\readme.md
epae-movil\mock_server\node_modules\serve-static\HISTORY.md
epae-movil\mock_server\node_modules\serve-static\index.js
epae-movil\mock_server\node_modules\serve-static\LICENSE
epae-movil\mock_server\node_modules\serve-static\package.json
epae-movil\mock_server\node_modules\serve-static\README.md
epae-movil\mock_server\node_modules\set-blocking\CHANGELOG.md
epae-movil\mock_server\node_modules\set-blocking\index.js
epae-movil\mock_server\node_modules\set-blocking\LICENSE.txt
epae-movil\mock_server\node_modules\set-blocking\package.json
epae-movil\mock_server\node_modules\set-blocking\README.md
epae-movil\mock_server\node_modules\setprototypeof\index.d.ts
epae-movil\mock_server\node_modules\setprototypeof\index.js
epae-movil\mock_server\node_modules\setprototypeof\LICENSE
epae-movil\mock_server\node_modules\setprototypeof\package.json
epae-movil\mock_server\node_modules\setprototypeof\README.md
epae-movil\mock_server\node_modules\setprototypeof\test\index.js
epae-movil\mock_server\node_modules\side-channel\.editorconfig
epae-movil\mock_server\node_modules\side-channel\.eslintrc
epae-movil\mock_server\node_modules\side-channel\.nycrc
epae-movil\mock_server\node_modules\side-channel\CHANGELOG.md
epae-movil\mock_server\node_modules\side-channel\index.d.ts
epae-movil\mock_server\node_modules\side-channel\index.js
epae-movil\mock_server\node_modules\side-channel\LICENSE
epae-movil\mock_server\node_modules\side-channel\package.json
epae-movil\mock_server\node_modules\side-channel\README.md
epae-movil\mock_server\node_modules\side-channel\tsconfig.json
epae-movil\mock_server\node_modules\side-channel\.github\FUNDING.yml
epae-movil\mock_server\node_modules\side-channel\test\index.js
epae-movil\mock_server\node_modules\side-channel-list\.editorconfig
epae-movil\mock_server\node_modules\side-channel-list\.eslintrc
epae-movil\mock_server\node_modules\side-channel-list\.nycrc
epae-movil\mock_server\node_modules\side-channel-list\CHANGELOG.md
epae-movil\mock_server\node_modules\side-channel-list\index.d.ts
epae-movil\mock_server\node_modules\side-channel-list\index.js
epae-movil\mock_server\node_modules\side-channel-list\LICENSE
epae-movil\mock_server\node_modules\side-channel-list\list.d.ts
epae-movil\mock_server\node_modules\side-channel-list\package.json
epae-movil\mock_server\node_modules\side-channel-list\README.md
epae-movil\mock_server\node_modules\side-channel-list\tsconfig.json
epae-movil\mock_server\node_modules\side-channel-list\.github\FUNDING.yml
epae-movil\mock_server\node_modules\side-channel-list\test\index.js
epae-movil\mock_server\node_modules\side-channel-map\.editorconfig
epae-movil\mock_server\node_modules\side-channel-map\.eslintrc
epae-movil\mock_server\node_modules\side-channel-map\.nycrc
epae-movil\mock_server\node_modules\side-channel-map\CHANGELOG.md
epae-movil\mock_server\node_modules\side-channel-map\index.d.ts
epae-movil\mock_server\node_modules\side-channel-map\index.js
epae-movil\mock_server\node_modules\side-channel-map\LICENSE
epae-movil\mock_server\node_modules\side-channel-map\package.json
epae-movil\mock_server\node_modules\side-channel-map\README.md
epae-movil\mock_server\node_modules\side-channel-map\tsconfig.json
epae-movil\mock_server\node_modules\side-channel-map\.github\FUNDING.yml
epae-movil\mock_server\node_modules\side-channel-map\test\index.js
epae-movil\mock_server\node_modules\side-channel-weakmap\.editorconfig
epae-movil\mock_server\node_modules\side-channel-weakmap\.eslintrc
epae-movil\mock_server\node_modules\side-channel-weakmap\.nycrc
epae-movil\mock_server\node_modules\side-channel-weakmap\CHANGELOG.md
epae-movil\mock_server\node_modules\side-channel-weakmap\index.d.ts
epae-movil\mock_server\node_modules\side-channel-weakmap\index.js
epae-movil\mock_server\node_modules\side-channel-weakmap\LICENSE
epae-movil\mock_server\node_modules\side-channel-weakmap\package.json
epae-movil\mock_server\node_modules\side-channel-weakmap\README.md
epae-movil\mock_server\node_modules\side-channel-weakmap\tsconfig.json
epae-movil\mock_server\node_modules\side-channel-weakmap\.github\FUNDING.yml
epae-movil\mock_server\node_modules\side-channel-weakmap\test\index.js
epae-movil\mock_server\node_modules\statuses\codes.json
epae-movil\mock_server\node_modules\statuses\HISTORY.md
epae-movil\mock_server\node_modules\statuses\index.js
epae-movil\mock_server\node_modules\statuses\LICENSE
epae-movil\mock_server\node_modules\statuses\package.json
epae-movil\mock_server\node_modules\statuses\README.md
epae-movil\mock_server\node_modules\streamsearch\.eslintrc.js
epae-movil\mock_server\node_modules\streamsearch\LICENSE
epae-movil\mock_server\node_modules\streamsearch\package.json
epae-movil\mock_server\node_modules\streamsearch\README.md
epae-movil\mock_server\node_modules\streamsearch\.github\workflows\ci.yml
epae-movil\mock_server\node_modules\streamsearch\.github\workflows\lint.yml
epae-movil\mock_server\node_modules\streamsearch\lib\sbmh.js
epae-movil\mock_server\node_modules\streamsearch\test\test.js
epae-movil\mock_server\node_modules\string-width\index.d.ts
epae-movil\mock_server\node_modules\string-width\index.js
epae-movil\mock_server\node_modules\string-width\license
epae-movil\mock_server\node_modules\string-width\package.json
epae-movil\mock_server\node_modules\string-width\readme.md
epae-movil\mock_server\node_modules\string_decoder\.travis.yml
epae-movil\mock_server\node_modules\string_decoder\LICENSE
epae-movil\mock_server\node_modules\string_decoder\package.json
epae-movil\mock_server\node_modules\string_decoder\README.md
epae-movil\mock_server\node_modules\string_decoder\lib\string_decoder.js
epae-movil\mock_server\node_modules\string_decoder\node_modules\safe-buffer\index.d.ts
epae-movil\mock_server\node_modules\string_decoder\node_modules\safe-buffer\index.js
epae-movil\mock_server\node_modules\string_decoder\node_modules\safe-buffer\LICENSE
epae-movil\mock_server\node_modules\string_decoder\node_modules\safe-buffer\package.json
epae-movil\mock_server\node_modules\string_decoder\node_modules\safe-buffer\README.md
epae-movil\mock_server\node_modules\strip-ansi\index.d.ts
epae-movil\mock_server\node_modules\strip-ansi\index.js
epae-movil\mock_server\node_modules\strip-ansi\license
epae-movil\mock_server\node_modules\strip-ansi\package.json
epae-movil\mock_server\node_modules\strip-ansi\readme.md
epae-movil\mock_server\node_modules\toidentifier\HISTORY.md
epae-movil\mock_server\node_modules\toidentifier\index.js
epae-movil\mock_server\node_modules\toidentifier\LICENSE
epae-movil\mock_server\node_modules\toidentifier\package.json
epae-movil\mock_server\node_modules\toidentifier\README.md
epae-movil\mock_server\node_modules\type-is\HISTORY.md
epae-movil\mock_server\node_modules\type-is\index.js
epae-movil\mock_server\node_modules\type-is\LICENSE
epae-movil\mock_server\node_modules\type-is\package.json
epae-movil\mock_server\node_modules\type-is\README.md
epae-movil\mock_server\node_modules\typedarray\.travis.yml
epae-movil\mock_server\node_modules\typedarray\index.js
epae-movil\mock_server\node_modules\typedarray\LICENSE
epae-movil\mock_server\node_modules\typedarray\package.json
epae-movil\mock_server\node_modules\typedarray\readme.markdown
epae-movil\mock_server\node_modules\typedarray\example\tarray.js
epae-movil\mock_server\node_modules\typedarray\test\tarray.js
epae-movil\mock_server\node_modules\typedarray\test\server\undef_globals.js
epae-movil\mock_server\node_modules\unpipe\HISTORY.md
epae-movil\mock_server\node_modules\unpipe\index.js
epae-movil\mock_server\node_modules\unpipe\LICENSE
epae-movil\mock_server\node_modules\unpipe\package.json
epae-movil\mock_server\node_modules\unpipe\README.md
epae-movil\mock_server\node_modules\util-deprecate\browser.js
epae-movil\mock_server\node_modules\util-deprecate\History.md
epae-movil\mock_server\node_modules\util-deprecate\LICENSE
epae-movil\mock_server\node_modules\util-deprecate\node.js
epae-movil\mock_server\node_modules\util-deprecate\package.json
epae-movil\mock_server\node_modules\util-deprecate\README.md
epae-movil\mock_server\node_modules\utils-merge\.npmignore
epae-movil\mock_server\node_modules\utils-merge\index.js
epae-movil\mock_server\node_modules\utils-merge\LICENSE
epae-movil\mock_server\node_modules\utils-merge\package.json
epae-movil\mock_server\node_modules\utils-merge\README.md
epae-movil\mock_server\node_modules\vary\HISTORY.md
epae-movil\mock_server\node_modules\vary\index.js
epae-movil\mock_server\node_modules\vary\LICENSE
epae-movil\mock_server\node_modules\vary\package.json
epae-movil\mock_server\node_modules\vary\README.md
epae-movil\mock_server\node_modules\which-module\index.js
epae-movil\mock_server\node_modules\which-module\LICENSE
epae-movil\mock_server\node_modules\which-module\package.json
epae-movil\mock_server\node_modules\which-module\README.md
epae-movil\mock_server\node_modules\wrap-ansi\index.js
epae-movil\mock_server\node_modules\wrap-ansi\license
epae-movil\mock_server\node_modules\wrap-ansi\package.json
epae-movil\mock_server\node_modules\wrap-ansi\readme.md
epae-movil\mock_server\node_modules\xtend\.jshintrc
epae-movil\mock_server\node_modules\xtend\immutable.js
epae-movil\mock_server\node_modules\xtend\LICENSE
epae-movil\mock_server\node_modules\xtend\mutable.js
epae-movil\mock_server\node_modules\xtend\package.json
epae-movil\mock_server\node_modules\xtend\README.md
epae-movil\mock_server\node_modules\xtend\test.js
epae-movil\mock_server\node_modules\y18n\CHANGELOG.md
epae-movil\mock_server\node_modules\y18n\index.js
epae-movil\mock_server\node_modules\y18n\LICENSE
epae-movil\mock_server\node_modules\y18n\package.json
epae-movil\mock_server\node_modules\y18n\README.md
epae-movil\mock_server\node_modules\yargs\CHANGELOG.md
epae-movil\mock_server\node_modules\yargs\index.js
epae-movil\mock_server\node_modules\yargs\LICENSE
epae-movil\mock_server\node_modules\yargs\package.json
epae-movil\mock_server\node_modules\yargs\README.md
epae-movil\mock_server\node_modules\yargs\yargs.js
epae-movil\mock_server\node_modules\yargs\build\lib\apply-extends.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\apply-extends.js
epae-movil\mock_server\node_modules\yargs\build\lib\argsert.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\argsert.js
epae-movil\mock_server\node_modules\yargs\build\lib\command.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\command.js
epae-movil\mock_server\node_modules\yargs\build\lib\common-types.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\common-types.js
epae-movil\mock_server\node_modules\yargs\build\lib\completion-templates.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\completion-templates.js
epae-movil\mock_server\node_modules\yargs\build\lib\completion.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\completion.js
epae-movil\mock_server\node_modules\yargs\build\lib\is-promise.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\is-promise.js
epae-movil\mock_server\node_modules\yargs\build\lib\levenshtein.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\levenshtein.js
epae-movil\mock_server\node_modules\yargs\build\lib\middleware.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\middleware.js
epae-movil\mock_server\node_modules\yargs\build\lib\obj-filter.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\obj-filter.js
epae-movil\mock_server\node_modules\yargs\build\lib\parse-command.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\parse-command.js
epae-movil\mock_server\node_modules\yargs\build\lib\process-argv.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\process-argv.js
epae-movil\mock_server\node_modules\yargs\build\lib\usage.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\usage.js
epae-movil\mock_server\node_modules\yargs\build\lib\validation.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\validation.js
epae-movil\mock_server\node_modules\yargs\build\lib\yargs.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\yargs.js
epae-movil\mock_server\node_modules\yargs\build\lib\yerror.d.ts
epae-movil\mock_server\node_modules\yargs\build\lib\yerror.js
epae-movil\mock_server\node_modules\yargs\locales\be.json
epae-movil\mock_server\node_modules\yargs\locales\de.json
epae-movil\mock_server\node_modules\yargs\locales\en.json
epae-movil\mock_server\node_modules\yargs\locales\es.json
epae-movil\mock_server\node_modules\yargs\locales\fi.json
epae-movil\mock_server\node_modules\yargs\locales\fr.json
epae-movil\mock_server\node_modules\yargs\locales\hi.json
epae-movil\mock_server\node_modules\yargs\locales\hu.json
epae-movil\mock_server\node_modules\yargs\locales\id.json
epae-movil\mock_server\node_modules\yargs\locales\it.json
epae-movil\mock_server\node_modules\yargs\locales\ja.json
epae-movil\mock_server\node_modules\yargs\locales\ko.json
epae-movil\mock_server\node_modules\yargs\locales\nb.json
epae-movil\mock_server\node_modules\yargs\locales\nl.json
epae-movil\mock_server\node_modules\yargs\locales\nn.json
epae-movil\mock_server\node_modules\yargs\locales\pirate.json
epae-movil\mock_server\node_modules\yargs\locales\pl.json
epae-movil\mock_server\node_modules\yargs\locales\pt.json
epae-movil\mock_server\node_modules\yargs\locales\pt_BR.json
epae-movil\mock_server\node_modules\yargs\locales\ru.json
epae-movil\mock_server\node_modules\yargs\locales\th.json
epae-movil\mock_server\node_modules\yargs\locales\tr.json
epae-movil\mock_server\node_modules\yargs\locales\zh_CN.json
epae-movil\mock_server\node_modules\yargs\locales\zh_TW.json
epae-movil\mock_server\node_modules\yargs-parser\CHANGELOG.md
epae-movil\mock_server\node_modules\yargs-parser\index.js
epae-movil\mock_server\node_modules\yargs-parser\LICENSE.txt
epae-movil\mock_server\node_modules\yargs-parser\package.json
epae-movil\mock_server\node_modules\yargs-parser\README.md
epae-movil\mock_server\node_modules\yargs-parser\lib\tokenize-arg-string.js
```

## 1.3 Archivos de mock_server/

### epae-movil\mock_server\.gitignore
```
node_modules/
```

### epae-movil\mock_server\package-lock.json
```
{
  "name": "epae-mock-server",
  "version": "1.0.0",
  "lockfileVersion": 3,
  "requires": true,
  "packages": {
    "": {
      "name": "epae-mock-server",
      "version": "1.0.0",
      "dependencies": {
        "express": "^4.19.2",
        "multer": "^1.4.5-lts.1",
        "qrcode": "^1.5.3"
      },
      "engines": {
        "node": ">=18"
      }
    },
    "node_modules/accepts": {
      "version": "1.3.8",
      "resolved": "https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz",
      "integrity": "sha512-PYAthTa2m2VKxuvSD3DPC/Gy+U+sOA1LAuT8mkmRuvw+NACSaeXEQ+NHcVF7rONl6qcaxV3Uuemwawk+7+SJLw==",
      "license": "MIT",
      "dependencies": {
        "mime-types": "~2.1.34",
        "negotiator": "0.6.3"
      },
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/ansi-regex": {
      "version": "5.0.1",
      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz",
      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ==",
      "license": "MIT",
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/ansi-styles": {
      "version": "4.3.0",
      "resolved": "https://registry.npmjs.org/ansi-styles/-/ansi-styles-4.3.0.tgz",
      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg==",
      "license": "MIT",
      "dependencies": {
        "color-convert": "^2.0.1"
      },
      "engines": {
        "node": ">=8"
      },
      "funding": {
        "url": "https://github.com/chalk/ansi-styles?sponsor=1"
      }
    },
    "node_modules/append-field": {
      "version": "1.0.0",
      "resolved": "https://registry.npmjs.org/append-field/-/append-field-1.0.0.tgz",
      "integrity": "sha512-klpgFSWLW1ZEs8svjfb7g4qWY0YS5imI82dTg+QahUvJ8YqAY0P10Uk8tTyh9ZGuYEZEMaeJYCF5BFuX552hsw==",
      "license": "MIT"
    },
    "node_modules/array-flatten": {
      "version": "1.1.1",
      "resolved": "https://registry.npmjs.org/array-flatten/-/array-flatten-1.1.1.tgz",
      "integrity": "sha512-PCVAQswWemu6UdxsDFFX/+gVeYqKAod3D3UVm91jHwynguOwAvYPhx8nNlM++NqRcK6CxxpUafjmhIdKiHibqg==",
      "license": "MIT"
    },
    "node_modules/body-parser": {
      "version": "1.20.9",
      "resolved": "https://registry.npmjs.org/body-parser/-/body-parser-1.20.9.tgz",
      "integrity": "sha512-FISIQxV5u91Y9gvuFq3q/tA/qTqLJn3AhRcEvyozyhJTh5OBFFtv827AdHU7Rbyct4r+Ba1/99oFa1Y3yuFsdw==",
      "license": "MIT",
      "dependencies": {
        "bytes": "~3.1.2",
        "content-type": "~1.0.5",
        "debug": "2.6.9",
        "depd": "2.0.0",
        "destroy": "~1.2.0",
        "http-errors": "~2.0.1",
        "iconv-lite": "~0.4.24",
        "on-finished": "~2.4.1",
        "qs": "~6.16.0",
        "raw-body": "~2.5.3",
        "type-is": "~1.6.18",
        "unpipe": "~1.0.0"
      },
      "engines": {
        "node": ">= 0.8",
        "npm": "1.2.8000 || >= 1.4.16"
      }
    },
    "node_modules/buffer-from": {
      "version": "1.1.2",
      "resolved": "https://registry.npmjs.org/buffer-from/-/buffer-from-1.1.2.tgz",
      "integrity": "sha512-E+XQCRwSbaaiChtv6k6Dwgc+bx+Bs6vuKJHHl5kox/BaKbhiXzqQOwK4cO22yElGp2OCmjwVhT3HmxgyPGnJfQ==",
      "license": "MIT"
    },
    "node_modules/busboy": {
      "version": "1.6.0",
      "resolved": "https://registry.npmjs.org/busboy/-/busboy-1.6.0.tgz",
      "integrity": "sha512-8SFQbg/0hQ9xy3UNTB0YEnsNBbWfhf7RtnzpL7TkBiTBRfrQ9Fxcnz7VJsleJpyp6rVLvXiuORqjlHi5q+PYuA==",
      "dependencies": {
        "streamsearch": "^1.1.0"
      },
      "engines": {
        "node": ">=10.16.0"
      }
    },
    "node_modules/bytes": {
      "version": "3.1.2",
      "resolved": "https://registry.npmjs.org/bytes/-/bytes-3.1.2.tgz",
      "integrity": "sha512-/Nf7TyzTx6S3yRJObOAV7956r8cr2+Oj8AC5dt8wSP3BQAoeX58NoHyCU8P8zGkNXStjTSi6fzO6F0pBdcYbEg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/call-bind-apply-helpers": {
      "version": "1.0.2",
      "resolved": "https://registry.npmjs.org/call-bind-apply-helpers/-/call-bind-apply-helpers-1.0.2.tgz",
      "integrity": "sha512-Sp1ablJ0ivDkSzjcaJdxEunN5/XvksFJ2sMBFfq6x0ryhQV/2b/KwFe21cMpmHtPOSij8K99/wSfoEuTObmuMQ==",
      "license": "MIT",
      "dependencies": {
        "es-errors": "^1.3.0",
        "function-bind": "^1.1.2"
      },
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/call-bound": {
      "version": "1.0.4",
      "resolved": "https://registry.npmjs.org/call-bound/-/call-bound-1.0.4.tgz",
      "integrity": "sha512-+ys997U96po4Kx/ABpBCqhA9EuxJaQWDQg7295H4hBphv3IZg0boBKuwYpt4YXp6MZ5AmZQnU/tyMTlRpaSejg==",
      "license": "MIT",
      "dependencies": {
        "call-bind-apply-helpers": "^1.0.2",
        "get-intrinsic": "^1.3.0"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/camelcase": {
      "version": "5.3.1",
      "resolved": "https://registry.npmjs.org/camelcase/-/camelcase-5.3.1.tgz",
      "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg==",
      "license": "MIT",
      "engines": {
        "node": ">=6"
      }
    },
    "node_modules/cliui": {
      "version": "6.0.0",
      "resolved": "https://registry.npmjs.org/cliui/-/cliui-6.0.0.tgz",
      "integrity": "sha512-t6wbgtoCXvAzst7QgXxJYqPt0usEfbgQdftEPbLL/cvv6HPE5VgvqCuAIDR0NgU52ds6rFwqrgakNLrHEjCbrQ==",
      "license": "ISC",
      "dependencies": {
        "string-width": "^4.2.0",
        "strip-ansi": "^6.0.0",
        "wrap-ansi": "^6.2.0"
      }
    },
    "node_modules/color-convert": {
      "version": "2.0.1",
      "resolved": "https://registry.npmjs.org/color-convert/-/color-convert-2.0.1.tgz",
      "integrity": "sha512-RRECPsj7iu/xb5oKYcsFHSppFNnsj/52OVTRKb4zP5onXwVF3zVmmToNcOfGC+CRDpfK/U584fMg38ZHCaElKQ==",
      "license": "MIT",
      "dependencies": {
        "color-name": "~1.1.4"
      },
      "engines": {
        "node": ">=7.0.0"
      }
    },
    "node_modules/color-name": {
      "version": "1.1.4",
      "resolved": "https://registry.npmjs.org/color-name/-/color-name-1.1.4.tgz",
      "integrity": "sha512-dOy+3AuW3a2wNbZHIuMZpTcgjGuLU/uBL/ubcZF9OXbDo8ff4O8yVp5Bf0efS8uEoYo5q4Fx7dY9OgQGXgAsQA==",
      "license": "MIT"
    },
    "node_modules/concat-stream": {
      "version": "1.6.2",
      "resolved": "https://registry.npmjs.org/concat-stream/-/concat-stream-1.6.2.tgz",
      "integrity": "sha512-27HBghJxjiZtIk3Ycvn/4kbJk/1uZuJFfuPEns6LaEvpvG1f0hTea8lilrouyo9mVc2GWdcEZ8OLoGmSADlrCw==",
      "engines": [
        "node >= 0.8"
      ],
      "license": "MIT",
      "dependencies": {
        "buffer-from": "^1.0.0",
        "inherits": "^2.0.3",
        "readable-stream": "^2.2.2",
        "typedarray": "^0.0.6"
      }
    },
    "node_modules/content-disposition": {
      "version": "0.5.4",
      "resolved": "https://registry.npmjs.org/content-disposition/-/content-disposition-0.5.4.tgz",
      "integrity": "sha512-FveZTNuGw04cxlAiWbzi6zTAL/lhehaWbTtgluJh4/E95DqMwTmha3KZN1aAWA8cFIhHzMZUvLevkw5Rqk+tSQ==",
      "license": "MIT",
      "dependencies": {
        "safe-buffer": "5.2.1"
      },
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/content-type": {
      "version": "1.0.5",
      "resolved": "https://registry.npmjs.org/content-type/-/content-type-1.0.5.tgz",
      "integrity": "sha512-nTjqfcBFEipKdXCv4YDQWCfmcLZKm81ldF0pAopTvyrFGVbcR6P/VAAd5G7N+0tTr8QqiU0tFadD6FK4NtJwOA==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/cookie": {
      "version": "0.7.2",
      "resolved": "https://registry.npmjs.org/cookie/-/cookie-0.7.2.tgz",
      "integrity": "sha512-yki5XnKuf750l50uGTllt6kKILY4nQ1eNIQatoXEByZ5dWgnKqbnqmTrBE5B4N7lrMJKQ2ytWMiTO2o0v6Ew/w==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/cookie-signature": {
      "version": "1.0.7",
      "resolved": "https://registry.npmjs.org/cookie-signature/-/cookie-signature-1.0.7.tgz",
      "integrity": "sha512-NXdYc3dLr47pBkpUCHtKSwIOQXLVn8dZEuywboCOJY/osA0wFSLlSawr3KN8qXJEyX66FcONTH8EIlVuK0yyFA==",
      "license": "MIT"
    },
    "node_modules/core-util-is": {
      "version": "1.0.3",
      "resolved": "https://registry.npmjs.org/core-util-is/-/core-util-is-1.0.3.tgz",
      "integrity": "sha512-ZQBvi1DcpJ4GDqanjucZ2Hj3wEO5pZDS89BWbkcrvdxksJorwUDDZamX9ldFkp9aw2lmBDLgkObEA4DWNJ9FYQ==",
      "license": "MIT"
    },
    "node_modules/debug": {
      "version": "2.6.9",
      "resolved": "https://registry.npmjs.org/debug/-/debug-2.6.9.tgz",
      "integrity": "sha512-bC7ElrdJaJnPbAP+1EotYvqZsb3ecl5wi6Bfi6BJTUcNowp6cvspg0jXznRTKDjm/E7AdgFBVeAPVMNcKGsHMA==",
      "license": "MIT",
      "dependencies": {
        "ms": "2.0.0"
      }
    },
    "node_modules/decamelize": {
      "version": "1.2.0",
      "resolved": "https://registry.npmjs.org/decamelize/-/decamelize-1.2.0.tgz",
      "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA==",
      "license": "MIT",
      "engines": {
        "node": ">=0.10.0"
      }
    },
    "node_modules/depd": {
      "version": "2.0.0",
      "resolved": "https://registry.npmjs.org/depd/-/depd-2.0.0.tgz",
      "integrity": "sha512-g7nH6P6dyDioJogAAGprGpCtVImJhpPk/roCzdb3fIh61/s/nPsfR6onyMwkCAR/OlC3yBC0lESvUoQEAssIrw==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/destroy": {
      "version": "1.2.0",
      "resolved": "https://registry.npmjs.org/destroy/-/destroy-1.2.0.tgz",
      "integrity": "sha512-2sJGJTaXIIaR1w4iJSNoN0hnMY7Gpc/n8D4qSCJw8QqFWXf7cuAgnEHxBpweaVcPevC2l3KpjYCx3NypQQgaJg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8",
        "npm": "1.2.8000 || >= 1.4.16"
      }
    },
    "node_modules/dijkstrajs": {
      "version": "1.0.3",
      "resolved": "https://registry.npmjs.org/dijkstrajs/-/dijkstrajs-1.0.3.tgz",
      "integrity": "sha512-qiSlmBq9+BCdCA/L46dw8Uy93mloxsPSbwnm5yrKn2vMPiy8KyAskTF6zuV/j5BMsmOGZDPs7KjU+mjb670kfA==",
      "license": "MIT"
    },
    "node_modules/dunder-proto": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/dunder-proto/-/dunder-proto-1.0.1.tgz",
      "integrity": "sha512-KIN/nDJBQRcXw0MLVhZE9iQHmG68qAVIBg9CqmUYjmQIhgij9U5MFvrqkUL5FbtyyzZuOeOt0zdeRe4UY7ct+A==",
      "license": "MIT",
      "dependencies": {
        "call-bind-apply-helpers": "^1.0.1",
        "es-errors": "^1.3.0",
        "gopd": "^1.2.0"
      },
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/ee-first": {
      "version": "1.1.1",
      "resolved": "https://registry.npmjs.org/ee-first/-/ee-first-1.1.1.tgz",
      "integrity": "sha512-WMwm9LhRUo+WUaRN+vRuETqG89IgZphVSNkdFgeb6sS/E4OrDIN7t48CAewSHXc6C8lefD8KKfr5vY61brQlow==",
      "license": "MIT"
    },
    "node_modules/emoji-regex": {
      "version": "8.0.0",
      "resolved": "https://registry.npmjs.org/emoji-regex/-/emoji-regex-8.0.0.tgz",
      "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A==",
      "license": "MIT"
    },
    "node_modules/encodeurl": {
      "version": "2.0.3",
      "resolved": "https://registry.npmjs.org/encodeurl/-/encodeurl-2.0.3.tgz",
      "integrity": "sha512-mIteYONiEfc4xWf2F1WXovh1c8npzS00vNeiUPdwFF+QlVJni+gNvpQltLMQhob8rew/bWWc/bGTuUr0EUGt0w==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      },
      "funding": {
        "type": "opencollective",
        "url": "https://opencollective.com/express"
      }
    },
    "node_modules/es-define-property": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/es-define-property/-/es-define-property-1.0.1.tgz",
      "integrity": "sha512-e3nRfgfUZ4rNGL232gUgX06QNyyez04KdjFrF+LTRoOXmrOgFKDg4BCdsjW8EnT69eqdYGmRpJwiPVYNrCaW3g==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/es-errors": {
      "version": "1.3.0",
      "resolved": "https://registry.npmjs.org/es-errors/-/es-errors-1.3.0.tgz",
      "integrity": "sha512-Zf5H2Kxt2xjTvbJvP2ZWLEICxA6j+hAmMzIlypy4xcBg1vKVnx89Wy0GbS+kf5cwCVFFzdCFh2XSCFNULS6csw==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/es-object-atoms": {
      "version": "1.1.2",
      "resolved": "https://registry.npmjs.org/es-object-atoms/-/es-object-atoms-1.1.2.tgz",
      "integrity": "sha512-HWcBoN6NileqtSydK2FqHbS/LoDd2pqrnQHLyJzBj4kOp/ky2MWMN694xOfkK8/SnUsW2DH7EfyVlydKCsm1Zw==",
      "license": "MIT",
      "dependencies": {
        "es-errors": "^1.3.0"
      },
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/escape-html": {
      "version": "1.0.3",
      "resolved": "https://registry.npmjs.org/escape-html/-/escape-html-1.0.3.tgz",
      "integrity": "sha512-NiSupZ4OeuGwr68lGIeym/ksIZMJodUGOSCZ/FSnTxcrekbvqrgdUxlJOMpijaKZVjAJrWrGs/6Jy8OMuyj9ow==",
      "license": "MIT"
    },
    "node_modules/etag": {
      "version": "1.8.1",
      "resolved": "https://registry.npmjs.org/etag/-/etag-1.8.1.tgz",
      "integrity": "sha512-aIL5Fx7mawVa300al2BnEE4iNvo1qETxLrPI/o05L7z6go7fCw1J6EQmbK4FmJ2AS7kgVF/KEZWufBfdClMcPg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/express": {
      "version": "4.22.3",
      "resolved": "https://registry.npmjs.org/express/-/express-4.22.3.tgz",
      "integrity": "sha512-Bdcs4+3qlpVlx2NRn6fgX2Ue2/gGRaPeawebgclM0ERSCqDpA+owF1fdPwjJUTAJWMTuAaxjDf+hzb0/4eKvvw==",
      "license": "MIT",
      "dependencies": {
        "accepts": "~1.3.8",
        "array-flatten": "1.1.1",
        "body-parser": "~1.20.5",
        "content-disposition": "~0.5.4",
        "content-type": "~1.0.4",
        "cookie": "~0.7.1",
        "cookie-signature": "~1.0.6",
        "debug": "2.6.9",
        "depd": "2.0.0",
        "encodeurl": "~2.0.0",
        "escape-html": "~1.0.3",
        "etag": "~1.8.1",
        "finalhandler": "~1.3.1",
        "fresh": "~0.5.2",
        "http-errors": "~2.0.0",
        "merge-descriptors": "1.0.3",
        "methods": "~1.1.2",
        "on-finished": "~2.4.1",
        "parseurl": "~1.3.3",
        "path-to-regexp": "~0.1.13",
        "proxy-addr": "~2.0.7",
        "qs": "~6.16.0",
        "range-parser": "~1.2.1",
        "safe-buffer": "5.2.1",
        "send": "~0.19.0",
        "serve-static": "~1.16.2",
        "setprototypeof": "1.2.0",
        "statuses": "~2.0.1",
        "type-is": "~1.6.18",
        "utils-merge": "1.0.1",
        "vary": "~1.1.2"
      },
      "engines": {
        "node": ">= 0.10.0"
      },
      "funding": {
        "type": "opencollective",
        "url": "https://opencollective.com/express"
      }
    },
    "node_modules/finalhandler": {
      "version": "1.3.2",
      "resolved": "https://registry.npmjs.org/finalhandler/-/finalhandler-1.3.2.tgz",
      "integrity": "sha512-aA4RyPcd3badbdABGDuTXCMTtOneUCAYH/gxoYRTZlIJdF0YPWuGqiAsIrhNnnqdXGswYk6dGujem4w80UJFhg==",
      "license": "MIT",
      "dependencies": {
        "debug": "2.6.9",
        "encodeurl": "~2.0.0",
        "escape-html": "~1.0.3",
        "on-finished": "~2.4.1",
        "parseurl": "~1.3.3",
        "statuses": "~2.0.2",
        "unpipe": "~1.0.0"
      },
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/find-up": {
      "version": "4.1.0",
      "resolved": "https://registry.npmjs.org/find-up/-/find-up-4.1.0.tgz",
      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw==",
      "license": "MIT",
      "dependencies": {
        "locate-path": "^5.0.0",
        "path-exists": "^4.0.0"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/forwarded": {
      "version": "0.2.0",
      "resolved": "https://registry.npmjs.org/forwarded/-/forwarded-0.2.0.tgz",
      "integrity": "sha512-buRG0fpBtRHSTCOASe6hD258tEubFoRLb4ZNA6NxMVHNw2gOcwHo9wyablzMzOA5z9xA9L1KNjk/Nt6MT9aYow==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/fresh": {
      "version": "0.5.2",
      "resolved": "https://registry.npmjs.org/fresh/-/fresh-0.5.2.tgz",
      "integrity": "sha512-zJ2mQYM18rEFOudeV4GShTGIQ7RbzA7ozbU9I/XBpm7kqgMywgmylMwXHxZJmkVoYkna9d2pVXVXPdYTP9ej8Q==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/function-bind": {
      "version": "1.1.2",
      "resolved": "https://registry.npmjs.org/function-bind/-/function-bind-1.1.2.tgz",
      "integrity": "sha512-7XHNxH7qX9xG5mIwxkhumTox/MIRNcOgDrxWsMt2pAr23WHp6MrRlN7FBSFpCpr+oVO0F744iUgR82nJMfG2SA==",
      "license": "MIT",
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/get-caller-file": {
      "version": "2.0.5",
      "resolved": "https://registry.npmjs.org/get-caller-file/-/get-caller-file-2.0.5.tgz",
      "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg==",
      "license": "ISC",
      "engines": {
        "node": "6.* || 8.* || >= 10.*"
      }
    },
    "node_modules/get-intrinsic": {
      "version": "1.3.0",
      "resolved": "https://registry.npmjs.org/get-intrinsic/-/get-intrinsic-1.3.0.tgz",
      "integrity": "sha512-9fSjSaos/fRIVIp+xSJlE6lfwhES7LNtKaCBIamHsjr2na1BiABJPo0mOjjz8GJDURarmCPGqaiVg5mfjb98CQ==",
      "license": "MIT",
      "dependencies": {
        "call-bind-apply-helpers": "^1.0.2",
        "es-define-property": "^1.0.1",
        "es-errors": "^1.3.0",
        "es-object-atoms": "^1.1.1",
        "function-bind": "^1.1.2",
        "get-proto": "^1.0.1",
        "gopd": "^1.2.0",
        "has-symbols": "^1.1.0",
        "hasown": "^2.0.2",
        "math-intrinsics": "^1.1.0"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/get-proto": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/get-proto/-/get-proto-1.0.1.tgz",
      "integrity": "sha512-sTSfBjoXBp89JvIKIefqw7U2CCebsc74kiY6awiGogKtoSGbgjYE/G/+l9sF3MWFPNc9IcoOC4ODfKHfxFmp0g==",
      "license": "MIT",
      "dependencies": {
        "dunder-proto": "^1.0.1",
        "es-object-atoms": "^1.0.0"
      },
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/gopd": {
      "version": "1.2.0",
      "resolved": "https://registry.npmjs.org/gopd/-/gopd-1.2.0.tgz",
      "integrity": "sha512-ZUKRh6/kUFoAiTAtTYPZJ3hw9wNxx+BIBOijnlG9PnrJsCcSjs1wyyD6vJpaYtgnzDrKYRSqf3OO6Rfa93xsRg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/has-symbols": {
      "version": "1.1.0",
      "resolved": "https://registry.npmjs.org/has-symbols/-/has-symbols-1.1.0.tgz",
      "integrity": "sha512-1cDNdwJ2Jaohmb3sg4OmKaMBwuC48sYni5HUw2DvsC8LjGTLK9h+eb1X6RyuOHe4hT0ULCW68iomhjUoKUqlPQ==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/hasown": {
      "version": "2.0.4",
      "resolved": "https://registry.npmjs.org/hasown/-/hasown-2.0.4.tgz",
      "integrity": "sha512-T2UbfbBEF32wiepXIsMlTW9+dDYC6wMh/t/vYA4tuOMKqWz/n3vr1NFSxQiyP+zk2mXsoMA/i/7qV6LKut1t1A==",
      "license": "MIT",
      "dependencies": {
        "function-bind": "^1.1.2"
      },
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/http-errors": {
      "version": "2.0.1",
      "resolved": "https://registry.npmjs.org/http-errors/-/http-errors-2.0.1.tgz",
      "integrity": "sha512-4FbRdAX+bSdmo4AUFuS0WNiPz8NgFt+r8ThgNWmlrjQjt1Q7ZR9+zTlce2859x4KSXrwIsaeTqDoKQmtP8pLmQ==",
      "license": "MIT",
      "dependencies": {
        "depd": "~2.0.0",
        "inherits": "~2.0.4",
        "setprototypeof": "~1.2.0",
        "statuses": "~2.0.2",
        "toidentifier": "~1.0.1"
      },
      "engines": {
        "node": ">= 0.8"
      },
      "funding": {
        "type": "opencollective",
        "url": "https://opencollective.com/express"
      }
    },
    "node_modules/iconv-lite": {
      "version": "0.4.24",
      "resolved": "https://registry.npmjs.org/iconv-lite/-/iconv-lite-0.4.24.tgz",
      "integrity": "sha512-v3MXnZAcvnywkTUEZomIActle7RXXeedOR31wwl7VlyoXO4Qi9arvSenNQWne1TcRwhCL1HwLI21bEqdpj8/rA==",
      "license": "MIT",
      "dependencies": {
        "safer-buffer": ">= 2.1.2 < 3"
      },
      "engines": {
        "node": ">=0.10.0"
      }
    },
    "node_modules/inherits": {
      "version": "2.0.4",
      "resolved": "https://registry.npmjs.org/inherits/-/inherits-2.0.4.tgz",
      "integrity": "sha512-k/vGaX4/Yla3WzyMCvTQOXYeIHvqOKtnqBduzTHpzpQZzAskKMhZ2K+EnBiSM9zGSoIFeMpXKxa4dYeZIQqewQ==",
      "license": "ISC"
    },
    "node_modules/ipaddr.js": {
      "version": "1.9.1",
      "resolved": "https://registry.npmjs.org/ipaddr.js/-/ipaddr.js-1.9.1.tgz",
      "integrity": "sha512-0KI/607xoxSToH7GjN1FfSbLoU0+btTicjsQSWQlh/hZykN8KpmMf7uYwPW3R+akZ6R/w18ZlXSHBYXiYUPO3g==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.10"
      }
    },
    "node_modules/is-fullwidth-code-point": {
      "version": "3.0.0",
      "resolved": "https://registry.npmjs.org/is-fullwidth-code-point/-/is-fullwidth-code-point-3.0.0.tgz",
      "integrity": "sha512-zymm5+u+sCsSWyD9qNaejV3DFvhCKclKdizYaJUuHA83RLjb7nSuGnddCHGv0hk+KY7BMAlsWeK4Ueg6EV6XQg==",
      "license": "MIT",
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/isarray": {
      "version": "1.0.0",
      "resolved": "https://registry.npmjs.org/isarray/-/isarray-1.0.0.tgz",
      "integrity": "sha512-VLghIWNM6ELQzo7zwmcg0NmTVyWKYjvIeM83yjp0wRDTmUnrM678fQbcKBo6n2CJEF0szoG//ytg+TKla89ALQ==",
      "license": "MIT"
    },
    "node_modules/locate-path": {
      "version": "5.0.0",
      "resolved": "https://registry.npmjs.org/locate-path/-/locate-path-5.0.0.tgz",
      "integrity": "sha512-t7hw9pI+WvuwNJXwk5zVHpyhIqzg2qTlklJOf0mVxGSbe3Fp2VieZcduNYjaLDoy6p9uGpQEGWG87WpMKlNq8g==",
      "license": "MIT",
      "dependencies": {
        "p-locate": "^4.1.0"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/math-intrinsics": {
      "version": "1.1.0",
      "resolved": "https://registry.npmjs.org/math-intrinsics/-/math-intrinsics-1.1.0.tgz",
      "integrity": "sha512-/IXtbwEk5HTPyEwyKX6hGkYXxM9nbj64B+ilVJnC/R6B0pH5G4V3b0pVbL7DBj4tkhBAppbQUlf6F6Xl9LHu1g==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      }
    },
    "node_modules/media-typer": {
      "version": "0.3.0",
      "resolved": "https://registry.npmjs.org/media-typer/-/media-typer-0.3.0.tgz",
      "integrity": "sha512-dq+qelQ9akHpcOl/gUVRTxVIOkAJ1wR3QAvb4RsVjS8oVoFjDGTc679wJYmUmknUF5HwMLOgb5O+a3KxfWapPQ==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/merge-descriptors": {
      "version": "1.0.3",
      "resolved": "https://registry.npmjs.org/merge-descriptors/-/merge-descriptors-1.0.3.tgz",
      "integrity": "sha512-gaNvAS7TZ897/rVaZ0nMtAyxNyi/pdbjbAwUpFQpN70GqnVfOiXpeUUMKRBmzXaSQ8DdTX4/0ms62r2K+hE6mQ==",
      "license": "MIT",
      "funding": {
        "url": "https://github.com/sponsors/sindresorhus"
      }
    },
    "node_modules/methods": {
      "version": "1.1.2",
      "resolved": "https://registry.npmjs.org/methods/-/methods-1.1.2.tgz",
      "integrity": "sha512-iclAHeNqNm68zFtnZ0e+1L2yUIdvzNoauKU4WBA3VvH/vPFieF7qfRlwUZU+DA9P9bPXIS90ulxoUoCH23sV2w==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/mime": {
      "version": "1.6.0",
      "resolved": "https://registry.npmjs.org/mime/-/mime-1.6.0.tgz",
      "integrity": "sha512-x0Vn8spI+wuJ1O6S7gnbaQg8Pxh4NNHb7KSINmEWKiPE4RKOplvijn+NkmYmmRgP68mc70j2EbeTFRsrswaQeg==",
      "license": "MIT",
      "bin": {
        "mime": "cli.js"
      },
      "engines": {
        "node": ">=4"
      }
    },
    "node_modules/mime-db": {
      "version": "1.52.0",
      "resolved": "https://registry.npmjs.org/mime-db/-/mime-db-1.52.0.tgz",
      "integrity": "sha512-sPU4uV7dYlvtWJxwwxHD0PuihVNiE7TyAbQ5SWxDCB9mUYvOgroQOwYQQOKPJ8CIbE+1ETVlOoK1UC2nU3gYvg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/mime-types": {
      "version": "2.1.35",
      "resolved": "https://registry.npmjs.org/mime-types/-/mime-types-2.1.35.tgz",
      "integrity": "sha512-ZDY+bPm5zTTF+YpCrAU9nK0UgICYPT0QtT1NZWFv4s++TNkcgVaT0g6+4R2uI4MjQjzysHB1zxuWL50hzaeXiw==",
      "license": "MIT",
      "dependencies": {
        "mime-db": "1.52.0"
      },
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/minimist": {
      "version": "1.2.8",
      "resolved": "https://registry.npmjs.org/minimist/-/minimist-1.2.8.tgz",
      "integrity": "sha512-2yyAR8qBkN3YuheJanUpWC5U3bb5osDywNB8RzDVlDwDHbocAJveqqj1u8+SVD7jkWT4yvsHCpWqqWqAxb0zCA==",
      "license": "MIT",
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/mkdirp": {
      "version": "0.5.6",
      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-0.5.6.tgz",
      "integrity": "sha512-FP+p8RB8OWpF3YZBCrP5gtADmtXApB5AMLn+vdyA+PyxCjrCs00mjyUozssO33cwDeT3wNGdLxJ5M//YqtHAJw==",
      "license": "MIT",
      "dependencies": {
        "minimist": "^1.2.6"
      },
      "bin": {
        "mkdirp": "bin/cmd.js"
      }
    },
    "node_modules/ms": {
      "version": "2.0.0",
      "resolved": "https://registry.npmjs.org/ms/-/ms-2.0.0.tgz",
      "integrity": "sha512-Tpp60P6IUJDTuOq/5Z8cdskzJujfwqfOTkrwIwj7IRISpnkJnT6SyJ4PCPnGMoFjC9ddhal5KVIYtAt97ix05A==",
      "license": "MIT"
    },
    "node_modules/multer": {
      "version": "1.4.5-lts.2",
      "resolved": "https://registry.npmjs.org/multer/-/multer-1.4.5-lts.2.tgz",
      "integrity": "sha512-VzGiVigcG9zUAoCNU+xShztrlr1auZOlurXynNvO9GiWD1/mTBbUljOKY+qMeazBqXgRnjzeEgJI/wyjJUHg9A==",
      "deprecated": "Multer 1.x is impacted by a number of vulnerabilities, which have been patched in 2.x. You should upgrade to the latest 2.x version.",
      "license": "MIT",
      "dependencies": {
        "append-field": "^1.0.0",
        "busboy": "^1.0.0",
        "concat-stream": "^1.5.2",
        "mkdirp": "^0.5.4",
        "object-assign": "^4.1.1",
        "type-is": "^1.6.4",
        "xtend": "^4.0.0"
      },
      "engines": {
        "node": ">= 6.0.0"
      }
    },
    "node_modules/negotiator": {
      "version": "0.6.3",
      "resolved": "https://registry.npmjs.org/negotiator/-/negotiator-0.6.3.tgz",
      "integrity": "sha512-+EUsqGPLsM+j/zdChZjsnX51g4XrHFOIXwfnCVPGlQk/k5giakcKsuxCObBRu6DSm9opw/O6slWbJdghQM4bBg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/object-assign": {
      "version": "4.1.1",
      "resolved": "https://registry.npmjs.org/object-assign/-/object-assign-4.1.1.tgz",
      "integrity": "sha512-rJgTQnkUnH1sFw8yT6VSU3zD3sWmu6sZhIseY8VX+GRu3P6F7Fu+JNDoXfklElbLJSnc3FUQHVe4cU5hj+BcUg==",
      "license": "MIT",
      "engines": {
        "node": ">=0.10.0"
      }
    },
    "node_modules/object-inspect": {
      "version": "1.14.0",
      "resolved": "https://registry.npmjs.org/object-inspect/-/object-inspect-1.14.0.tgz",
      "integrity": "sha512-IVgHNlp/jwQX271+Xzoq9LZNTWXxZK+cEOrGBOBxXNbn7fapnZ+Ts6TVMgNOuAezwG2wdtnMX97tTPK6VEnuOQ==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/on-finished": {
      "version": "2.4.2",
      "resolved": "https://registry.npmjs.org/on-finished/-/on-finished-2.4.2.tgz",
      "integrity": "sha512-ATWUv387i+nLD49EiDoOft5scf32Vsdz3ktrQJG9bi7jRFmaXTssvyvj1EmeKVVgvesbqUtvQQvaS2TpTukAZQ==",
      "license": "MIT",
      "dependencies": {
        "ee-first": "1.1.1"
      },
      "engines": {
        "node": ">= 0.8"
      },
      "funding": {
        "type": "opencollective",
        "url": "https://opencollective.com/express"
      }
    },
    "node_modules/p-limit": {
      "version": "2.3.0",
      "resolved": "https://registry.npmjs.org/p-limit/-/p-limit-2.3.0.tgz",
      "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
      "license": "MIT",
      "dependencies": {
        "p-try": "^2.0.0"
      },
      "engines": {
        "node": ">=6"
      },
      "funding": {
        "url": "https://github.com/sponsors/sindresorhus"
      }
    },
    "node_modules/p-locate": {
      "version": "4.1.0",
      "resolved": "https://registry.npmjs.org/p-locate/-/p-locate-4.1.0.tgz",
      "integrity": "sha512-R79ZZ/0wAxKGu3oYMlz8jy/kbhsNrS7SKZ7PxEHBgJ5+F2mtFW2fK2cOtBh1cHYkQsbzFV7I+EoRKe6Yt0oK7A==",
      "license": "MIT",
      "dependencies": {
        "p-limit": "^2.2.0"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/p-try": {
      "version": "2.2.0",
      "resolved": "https://registry.npmjs.org/p-try/-/p-try-2.2.0.tgz",
      "integrity": "sha512-R4nPAVTAU0B9D35/Gk3uJf/7XYbQcyohSKdvAxIRSNghFl4e71hVoGnBNQz9cWaXxO2I10KTC+3jMdvvoKw6dQ==",
      "license": "MIT",
      "engines": {
        "node": ">=6"
      }
    },
    "node_modules/parseurl": {
      "version": "1.3.3",
      "resolved": "https://registry.npmjs.org/parseurl/-/parseurl-1.3.3.tgz",
      "integrity": "sha512-CiyeOxFT/JZyN5m0z9PfXw4SCBJ6Sygz1Dpl0wqjlhDEGGBP1GnsUVEL0p63hoG1fcj3fHynXi9NYO4nWOL+qQ==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/path-exists": {
      "version": "4.0.0",
      "resolved": "https://registry.npmjs.org/path-exists/-/path-exists-4.0.0.tgz",
      "integrity": "sha512-ak9Qy5Q7jYb2Wwcey5Fpvg2KoAc/ZIhLSLOSBmRmygPsGwkVVt0fZa0qrtMz+m6tJTAHfZQ8FnmB4MG4LWy7/w==",
      "license": "MIT",
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/path-to-regexp": {
      "version": "0.1.13",
      "resolved": "https://registry.npmjs.org/path-to-regexp/-/path-to-regexp-0.1.13.tgz",
      "integrity": "sha512-A/AGNMFN3c8bOlvV9RreMdrv7jsmF9XIfDeCd87+I8RNg6s78BhJxMu69NEMHBSJFxKidViTEdruRwEk/WIKqA==",
      "license": "MIT"
    },
    "node_modules/pngjs": {
      "version": "5.0.0",
      "resolved": "https://registry.npmjs.org/pngjs/-/pngjs-5.0.0.tgz",
      "integrity": "sha512-40QW5YalBNfQo5yRYmiw7Yz6TKKVr3h6970B2YE+3fQpsWcrbj1PzJgxeJ19DRQjhMbKPIuMY8rFaXc8moolVw==",
      "license": "MIT",
      "engines": {
        "node": ">=10.13.0"
      }
    },
    "node_modules/process-nextick-args": {
      "version": "2.0.1",
      "resolved": "https://registry.npmjs.org/process-nextick-args/-/process-nextick-args-2.0.1.tgz",
      "integrity": "sha512-3ouUOpQhtgrbOa17J7+uxOTpITYWaGP7/AhoR3+A+/1e9skrzelGi/dXzEYyvbxubEF6Wn2ypscTKiKJFFn1ag==",
      "license": "MIT"
    },
    "node_modules/proxy-addr": {
      "version": "2.0.8",
      "resolved": "https://registry.npmjs.org/proxy-addr/-/proxy-addr-2.0.8.tgz",
      "integrity": "sha512-5nnx0yGyVUcY6t9RnWcARWtwT9F1D8O9rt08htPvnd49W1IgZtmLkhu9WfMzQj1cFxjHIO6connUNVW5k7AVyQ==",
      "license": "MIT",
      "dependencies": {
        "forwarded": "0.2.0",
        "ipaddr.js": "1.9.1"
      },
      "engines": {
        "node": ">= 0.10"
      },
      "funding": {
        "type": "opencollective",
        "url": "https://opencollective.com/express"
      }
    },
    "node_modules/qrcode": {
      "version": "1.5.4",
      "resolved": "https://registry.npmjs.org/qrcode/-/qrcode-1.5.4.tgz",
      "integrity": "sha512-1ca71Zgiu6ORjHqFBDpnSMTR2ReToX4l1Au1VFLyVeBTFavzQnv5JxMFr3ukHVKpSrSA2MCk0lNJSykjUfz7Zg==",
      "license": "MIT",
      "dependencies": {
        "dijkstrajs": "^1.0.1",
        "pngjs": "^5.0.0",
        "yargs": "^15.3.1"
      },
      "bin": {
        "qrcode": "bin/qrcode"
      },
      "engines": {
        "node": ">=10.13.0"
      }
    },
    "node_modules/qs": {
      "version": "6.16.2",
      "resolved": "https://registry.npmjs.org/qs/-/qs-6.16.2.tgz",
      "integrity": "sha512-VYdnB5S7/0IeXzBacUtwNAaM6d7Y/PgYnNC7bJCI6meqA/OgnsQbZMtVW8Dt2D1PHgbHGtYmhSoEIgvt7xZ2ZA==",
      "license": "BSD-3-Clause",
      "dependencies": {
        "es-define-property": "^1.0.1",
        "side-channel": "^1.1.1"
      },
      "engines": {
        "node": ">=0.6"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/range-parser": {
      "version": "1.2.1",
      "resolved": "https://registry.npmjs.org/range-parser/-/range-parser-1.2.1.tgz",
      "integrity": "sha512-Hrgsx+orqoygnmhFbKaHE6c296J+HTAQXoxEF6gNupROmmGJRoyzfG3ccAveqCBrwr/2yxQ5BVd/GTl5agOwSg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/raw-body": {
      "version": "2.5.3",
      "resolved": "https://registry.npmjs.org/raw-body/-/raw-body-2.5.3.tgz",
      "integrity": "sha512-s4VSOf6yN0rvbRZGxs8Om5CWj6seneMwK3oDb4lWDH0UPhWcxwOWw5+qk24bxq87szX1ydrwylIOp2uG1ojUpA==",
      "license": "MIT",
      "dependencies": {
        "bytes": "~3.1.2",
        "http-errors": "~2.0.1",
        "iconv-lite": "~0.4.24",
        "unpipe": "~1.0.0"
      },
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/readable-stream": {
      "version": "2.3.8",
      "resolved": "https://registry.npmjs.org/readable-stream/-/readable-stream-2.3.8.tgz",
      "integrity": "sha512-8p0AUk4XODgIewSi0l8Epjs+EVnWiK7NoDIEGU0HhE7+ZyY8D1IMY7odu5lRrFXGg71L15KG8QrPmum45RTtdA==",
      "license": "MIT",
      "dependencies": {
        "core-util-is": "~1.0.0",
        "inherits": "~2.0.3",
        "isarray": "~1.0.0",
        "process-nextick-args": "~2.0.0",
        "safe-buffer": "~5.1.1",
        "string_decoder": "~1.1.1",
        "util-deprecate": "~1.0.1"
      }
    },
    "node_modules/readable-stream/node_modules/safe-buffer": {
      "version": "5.1.2",
      "resolved": "https://registry.npmjs.org/safe-buffer/-/safe-buffer-5.1.2.tgz",
      "integrity": "sha512-Gd2UZBJDkXlY7GbJxfsE8/nvKkUEU1G38c1siN6QP6a9PT9MmHB8GnpscSmMJSoF8LOIrt8ud/wPtojys4G6+g==",
      "license": "MIT"
    },
    "node_modules/require-directory": {
      "version": "2.1.1",
      "resolved": "https://registry.npmjs.org/require-directory/-/require-directory-2.1.1.tgz",
      "integrity": "sha512-fGxEI7+wsG9xrvdjsrlmL22OMTTiHRwAMroiEeMgq8gzoLC/PQr7RsRDSTLUg/bZAZtF+TVIkHc6/4RIKrui+Q==",
      "license": "MIT",
      "engines": {
        "node": ">=0.10.0"
      }
    },
    "node_modules/require-main-filename": {
      "version": "2.0.0",
      "resolved": "https://registry.npmjs.org/require-main-filename/-/require-main-filename-2.0.0.tgz",
      "integrity": "sha512-NKN5kMDylKuldxYLSUfrbo5Tuzh4hd+2E8NPPX02mZtn1VuREQToYe/ZdlJy+J3uCpfaiGF05e7B8W0iXbQHmg==",
      "license": "ISC"
    },
    "node_modules/safe-buffer": {
      "version": "5.2.1",
      "resolved": "https://registry.npmjs.org/safe-buffer/-/safe-buffer-5.2.1.tgz",
      "integrity": "sha512-rp3So07KcdmmKbGvgaNxQSJr7bGVSVk5S9Eq1F+ppbRo70+YeaDxkw5Dd8NPN+GD6bjnYm2VuPuCXmpuYvmCXQ==",
      "funding": [
        {
          "type": "github",
          "url": "https://github.com/sponsors/feross"
        },
        {
          "type": "patreon",
          "url": "https://www.patreon.com/feross"
        },
        {
          "type": "consulting",
          "url": "https://feross.org/support"
        }
      ],
      "license": "MIT"
    },
    "node_modules/safer-buffer": {
      "version": "2.1.2",
      "resolved": "https://registry.npmjs.org/safer-buffer/-/safer-buffer-2.1.2.tgz",
      "integrity": "sha512-YZo3K82SD7Riyi0E1EQPojLz7kpepnSQI9IyPbHHg1XXXevb5dJI7tpyN2ADxGcQbHG7vcyRHk0cbwqcQriUtg==",
      "license": "MIT"
    },
    "node_modules/send": {
      "version": "0.19.2",
      "resolved": "https://registry.npmjs.org/send/-/send-0.19.2.tgz",
      "integrity": "sha512-VMbMxbDeehAxpOtWJXlcUS5E8iXh6QmN+BkRX1GARS3wRaXEEgzCcB10gTQazO42tpNIya8xIyNx8fll1OFPrg==",
      "license": "MIT",
      "dependencies": {
        "debug": "2.6.9",
        "depd": "2.0.0",
        "destroy": "1.2.0",
        "encodeurl": "~2.0.0",
        "escape-html": "~1.0.3",
        "etag": "~1.8.1",
        "fresh": "~0.5.2",
        "http-errors": "~2.0.1",
        "mime": "1.6.0",
        "ms": "2.1.3",
        "on-finished": "~2.4.1",
        "range-parser": "~1.2.1",
        "statuses": "~2.0.2"
      },
      "engines": {
        "node": ">= 0.8.0"
      }
    },
    "node_modules/send/node_modules/ms": {
      "version": "2.1.3",
      "resolved": "https://registry.npmjs.org/ms/-/ms-2.1.3.tgz",
      "integrity": "sha512-6FlzubTLZG3J2a/NVCAleEhjzq5oxgHyaCU9yYXvcLsvoVaHJq/s5xXI6/XXP6tz7R9xAOtHnSO/tXtF3WRTlA==",
      "license": "MIT"
    },
    "node_modules/serve-static": {
      "version": "1.16.3",
      "resolved": "https://registry.npmjs.org/serve-static/-/serve-static-1.16.3.tgz",
      "integrity": "sha512-x0RTqQel6g5SY7Lg6ZreMmsOzncHFU7nhnRWkKgWuMTu5NN0DR5oruckMqRvacAN9d5w6ARnRBXl9xhDCgfMeA==",
      "license": "MIT",
      "dependencies": {
        "encodeurl": "~2.0.0",
        "escape-html": "~1.0.3",
        "parseurl": "~1.3.3",
        "send": "~0.19.1"
      },
      "engines": {
        "node": ">= 0.8.0"
      }
    },
    "node_modules/set-blocking": {
      "version": "2.0.0",
      "resolved": "https://registry.npmjs.org/set-blocking/-/set-blocking-2.0.0.tgz",
      "integrity": "sha512-KiKBS8AnWGEyLzofFfmvKwpdPzqiy16LvQfK3yv/fVH7Bj13/wl3JSR1J+rfgRE9q7xUJK4qvgS8raSOeLUehw==",
      "license": "ISC"
    },
    "node_modules/setprototypeof": {
      "version": "1.2.0",
      "resolved": "https://registry.npmjs.org/setprototypeof/-/setprototypeof-1.2.0.tgz",
      "integrity": "sha512-E5LDX7Wrp85Kil5bhZv46j8jOeboKq5JMmYM3gVGdGH8xFpPWXUMsNrlODCrkoxMEeNi/XZIwuRvY4XNwYMJpw==",
      "license": "ISC"
    },
    "node_modules/side-channel": {
      "version": "1.1.1",
      "resolved": "https://registry.npmjs.org/side-channel/-/side-channel-1.1.1.tgz",
      "integrity": "sha512-6x6dK6zJdpTzF4sQeNYxwtvBzf6Eg4GtlesS94HOvTudUeyK2WXAaIfmDgsyslYrRBeFIlsi54AYsFGUuhmvrQ==",
      "license": "MIT",
      "dependencies": {
        "es-errors": "^1.3.0",
        "object-inspect": "^1.13.4",
        "side-channel-list": "^1.0.1",
        "side-channel-map": "^1.0.1",
        "side-channel-weakmap": "^1.0.2"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/side-channel-list": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/side-channel-list/-/side-channel-list-1.0.1.tgz",
      "integrity": "sha512-mjn/0bi/oUURjc5Xl7IaWi/OJJJumuoJFQJfDDyO46+hBWsfaVM65TBHq2eoZBhzl9EchxOijpkbRC8SVBQU0w==",
      "license": "MIT",
      "dependencies": {
        "es-errors": "^1.3.0",
        "object-inspect": "^1.13.4"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/side-channel-map": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/side-channel-map/-/side-channel-map-1.0.1.tgz",
      "integrity": "sha512-VCjCNfgMsby3tTdo02nbjtM/ewra6jPHmpThenkTYh8pG9ucZ/1P8So4u4FGBek/BjpOVsDCMoLA/iuBKIFXRA==",
      "license": "MIT",
      "dependencies": {
        "call-bound": "^1.0.2",
        "es-errors": "^1.3.0",
        "get-intrinsic": "^1.2.5",
        "object-inspect": "^1.13.3"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/side-channel-weakmap": {
      "version": "1.0.2",
      "resolved": "https://registry.npmjs.org/side-channel-weakmap/-/side-channel-weakmap-1.0.2.tgz",
      "integrity": "sha512-WPS/HvHQTYnHisLo9McqBHOJk2FkHO/tlpvldyrnem4aeQp4hai3gythswg6p01oSoTl58rcpiFAjF2br2Ak2A==",
      "license": "MIT",
      "dependencies": {
        "call-bound": "^1.0.2",
        "es-errors": "^1.3.0",
        "get-intrinsic": "^1.2.5",
        "object-inspect": "^1.13.3",
        "side-channel-map": "^1.0.1"
      },
      "engines": {
        "node": ">= 0.4"
      },
      "funding": {
        "url": "https://github.com/sponsors/ljharb"
      }
    },
    "node_modules/statuses": {
      "version": "2.0.2",
      "resolved": "https://registry.npmjs.org/statuses/-/statuses-2.0.2.tgz",
      "integrity": "sha512-DvEy55V3DB7uknRo+4iOGT5fP1slR8wQohVdknigZPMpMstaKJQWhwiYBACJE3Ul2pTnATihhBYnRhZQHGBiRw==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/streamsearch": {
      "version": "1.1.0",
      "resolved": "https://registry.npmjs.org/streamsearch/-/streamsearch-1.1.0.tgz",
      "integrity": "sha512-Mcc5wHehp9aXz1ax6bZUyY5afg9u2rv5cqQI3mRrYkGC8rW2hM02jWuwjtL++LS5qinSyhj2QfLyNsuc+VsExg==",
      "engines": {
        "node": ">=10.0.0"
      }
    },
    "node_modules/string_decoder": {
      "version": "1.1.1",
      "resolved": "https://registry.npmjs.org/string_decoder/-/string_decoder-1.1.1.tgz",
      "integrity": "sha512-n/ShnvDi6FHbbVfviro+WojiFzv+s8MPMHBczVePfUpDJLwoLT0ht1l4YwBCbi8pJAveEEdnkHyPyTP/mzRfwg==",
      "license": "MIT",
      "dependencies": {
        "safe-buffer": "~5.1.0"
      }
    },
    "node_modules/string_decoder/node_modules/safe-buffer": {
      "version": "5.1.2",
      "resolved": "https://registry.npmjs.org/safe-buffer/-/safe-buffer-5.1.2.tgz",
      "integrity": "sha512-Gd2UZBJDkXlY7GbJxfsE8/nvKkUEU1G38c1siN6QP6a9PT9MmHB8GnpscSmMJSoF8LOIrt8ud/wPtojys4G6+g==",
      "license": "MIT"
    },
    "node_modules/string-width": {
      "version": "4.2.3",
      "resolved": "https://registry.npmjs.org/string-width/-/string-width-4.2.3.tgz",
      "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
      "license": "MIT",
      "dependencies": {
        "emoji-regex": "^8.0.0",
        "is-fullwidth-code-point": "^3.0.0",
        "strip-ansi": "^6.0.1"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/strip-ansi": {
      "version": "6.0.1",
      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-6.0.1.tgz",
      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
      "license": "MIT",
      "dependencies": {
        "ansi-regex": "^5.0.1"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/toidentifier": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/toidentifier/-/toidentifier-1.0.1.tgz",
      "integrity": "sha512-o5sSPKEkg/DIQNmH43V0/uerLrpzVedkUh8tGNvaeXpfpuwjKenlSox/2O/BTlZUtEe+JG7s5YhEz608PlAHRA==",
      "license": "MIT",
      "engines": {
        "node": ">=0.6"
      }
    },
    "node_modules/type-is": {
      "version": "1.6.18",
      "resolved": "https://registry.npmjs.org/type-is/-/type-is-1.6.18.tgz",
      "integrity": "sha512-TkRKr9sUTxEH8MdfuCSP7VizJyzRNMjj2J2do2Jr3Kym598JVdEksuzPQCnlFPW4ky9Q+iA+ma9BGm06XQBy8g==",
      "license": "MIT",
      "dependencies": {
        "media-typer": "0.3.0",
        "mime-types": "~2.1.24"
      },
      "engines": {
        "node": ">= 0.6"
      }
    },
    "node_modules/typedarray": {
      "version": "0.0.6",
      "resolved": "https://registry.npmjs.org/typedarray/-/typedarray-0.0.6.tgz",
      "integrity": "sha512-/aCDEGatGvZ2BIk+HmLf4ifCJFwvKFNb9/JeZPMulfgFracn9QFcAf5GO8B/mweUjSoblS5In0cWhqpfs/5PQA==",
      "license": "MIT"
    },
    "node_modules/unpipe": {
      "version": "1.0.0",
      "resolved": "https://registry.npmjs.org/unpipe/-/unpipe-1.0.0.tgz",
      "integrity": "sha512-pjy2bYhSsufwWlKwPc+l3cN7+wuJlK6uz0YdJEOlQDbl6jo/YlPi4mb8agUkVC8BF7V8NuzeyPNqRksA3hztKQ==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/util-deprecate": {
      "version": "1.0.2",
      "resolved": "https://registry.npmjs.org/util-deprecate/-/util-deprecate-1.0.2.tgz",
      "integrity": "sha512-EPD5q1uXyFxJpCrLnCc1nHnq3gOa6DZBocAIiI2TaSCA7VCJ1UJDMagCzIkXNsUYfD1daK//LTEQ8xiIbrHtcw==",
      "license": "MIT"
    },
    "node_modules/utils-merge": {
      "version": "1.0.1",
      "resolved": "https://registry.npmjs.org/utils-merge/-/utils-merge-1.0.1.tgz",
      "integrity": "sha512-pMZTvIkT1d+TFGvDOqodOclx0QWkkgi6Tdoa8gC8ffGAAqz9pzPTZWAybbsHHoED/ztMtkv/VoYTYyShUn81hA==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.4.0"
      }
    },
    "node_modules/vary": {
      "version": "1.1.2",
      "resolved": "https://registry.npmjs.org/vary/-/vary-1.1.2.tgz",
      "integrity": "sha512-BNGbWLfd0eUPabhkXUVm0j8uuvREyTh5ovRa/dyow/BqAbZJyC+5fU+IzQOzmAKzYqYRAISoRhdQr3eIZ/PXqg==",
      "license": "MIT",
      "engines": {
        "node": ">= 0.8"
      }
    },
    "node_modules/which-module": {
      "version": "2.0.1",
      "resolved": "https://registry.npmjs.org/which-module/-/which-module-2.0.1.tgz",
      "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ==",
      "license": "ISC"
    },
    "node_modules/wrap-ansi": {
      "version": "6.2.0",
      "resolved": "https://registry.npmjs.org/wrap-ansi/-/wrap-ansi-6.2.0.tgz",
      "integrity": "sha512-r6lPcBGxZXlIcymEu7InxDMhdW0KDxpLgoFLcguasxCaJ/SOIZwINatK9KY/tf+ZrlywOKU0UDj3ATXUBfxJXA==",
      "license": "MIT",
      "dependencies": {
        "ansi-styles": "^4.0.0",
        "string-width": "^4.1.0",
        "strip-ansi": "^6.0.0"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/xtend": {
      "version": "4.0.2",
      "resolved": "https://registry.npmjs.org/xtend/-/xtend-4.0.2.tgz",
      "integrity": "sha512-LKYU1iAXJXUgAXn9URjiu+MWhyUXHsvfp7mcuYm9dSUKK0/CjtrUwFAxD82/mCWbtLsGjFIad0wIsod4zrTAEQ==",
      "license": "MIT",
      "engines": {
        "node": ">=0.4"
      }
    },
    "node_modules/y18n": {
      "version": "4.0.3",
      "resolved": "https://registry.npmjs.org/y18n/-/y18n-4.0.3.tgz",
      "integrity": "sha512-JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ==",
      "license": "ISC"
    },
    "node_modules/yargs": {
      "version": "15.4.1",
      "resolved": "https://registry.npmjs.org/yargs/-/yargs-15.4.1.tgz",
      "integrity": "sha512-aePbxDmcYW++PaqBsJ+HYUFwCdv4LVvdnhBy78E57PIor8/OVvhMrADFFEDh8DHDFRv/O9i3lPhsENjO7QX0+A==",
      "license": "MIT",
      "dependencies": {
        "cliui": "^6.0.0",
        "decamelize": "^1.2.0",
        "find-up": "^4.1.0",
        "get-caller-file": "^2.0.1",
        "require-directory": "^2.1.1",
        "require-main-filename": "^2.0.0",
        "set-blocking": "^2.0.0",
        "string-width": "^4.2.0",
        "which-module": "^2.0.0",
        "y18n": "^4.0.0",
        "yargs-parser": "^18.1.2"
      },
      "engines": {
        "node": ">=8"
      }
    },
    "node_modules/yargs-parser": {
      "version": "18.1.3",
      "resolved": "https://registry.npmjs.org/yargs-parser/-/yargs-parser-18.1.3.tgz",
      "integrity": "sha512-o50j0JeToy/4K6OZcaQmW6lyXXKhq7csREXcDwk2omFPJEwUNOVtJKvmDr9EI1fAJZUyZcRF7kxGBWmRXudrCQ==",
      "license": "ISC",
      "dependencies": {
        "camelcase": "^5.0.0",
        "decamelize": "^1.2.0"
      },
      "engines": {
        "node": ">=6"
      }
    }
  }
}

```

### epae-movil\mock_server\package.json
```
{
  "name": "epae-mock-server",
  "version": "1.0.0",
  "private": true,
  "description": "Mock server de desarrollo para la app EPAE Asistencia",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "node --watch server.js"
  },
  "engines": { "node": ">=18" },
  "dependencies": {
    "express": "^4.19.2",
    "multer": "^1.4.5-lts.1",
    "qrcode": "^1.5.3"
  }
}
```

### epae-movil\mock_server\server.js
```
"use strict";

const crypto = require("crypto");
const express = require("express");
const multer = require("multer");
const QRCode = require("qrcode");

// ---------- ConfiguraciÃ³n ----------
const PORT = Number(process.env.PORT || 8000);
const SECRET = process.env.MOCK_SECRET || "mock-secret-solo-desarrollo";
const GEOFENCE = {
  enabled: process.env.GEOFENCE_ENABLED === "true",
  lat: Number(process.env.GEOFENCE_LAT || -12.0653),
  lng: Number(process.env.GEOFENCE_LNG || -75.2049),
  radius: Number(process.env.GEOFENCE_RADIUS || 300),
};
const QR_TTL_SECONDS = 20;
const QR_GRACE_SECONDS = 5;
const ON_TIME_MINUTES = 10;
const LATE_MINUTES = 30;
const MODULES = [
  "MecÃ¡nica Automotriz",
  "ComputaciÃ³n e InformÃ¡tica",
  "AdministraciÃ³n de Empresas",
  "DiseÃ±o GrÃ¡fico",
];
const FAKE_STUDENTS = [
  "ANA LUCÃA TORRES",
  "LUIS ALBERTO MENDOZA",
  "ROSA MARÃA CAMPOS",
  "JORGE LUIS PAREDES",
  "LUCÃA FERNANDA ROJAS",
  "DIEGO ARMANDO SOTO",
  "CARMEN ROSA VEGA",
  "MIGUEL ÃNGEL RÃOS",
  "PAOLA ANDREA LUNA",
  "RAÃšL ENRIQUE CASTRO",
].map((full_name, i) => ({ id: `f${i + 1}`, dni: `4000000${i}`, full_name }));

const config = {
  latencyMs: Number(process.env.MOCK_LATENCY_MS || 300),
  tokenTtlSeconds: Number(process.env.TOKEN_TTL_SECONDS || 900),
};

// ---------- Estado en memoria ----------
function seedHistory(userId) {
  let seed = 42;
  const rnd = () =>
    (seed = (seed * 1664525 + 1013904223) % 4294967296) / 4294967296;
  const items = [];

  for (let d = 1; d <= 45; d++) {
    const date = new Date();
    date.setDate(date.getDate() - d);
    if ([0, 6].includes(date.getDay())) continue;

    const r = rnd();
    const status = r < 0.7 ? "ON_TIME" : r < 0.85 ? "LATE" : "ABSENT";
    const iso = date.toISOString().slice(0, 10);

    items.push({
      id: `h-${d}`,
      user_id: userId,
      session_id: `past-${d}`,
      client_id: `seed-${d}`,
      module_name: MODULES[d % MODULES.length],
      status,
      session_date: iso,
      marked_at: status === "ABSENT" ? null : `${iso}T14:05:00.000Z`,
      sync_status: "ONLINE",
      justification_status: null,
    });
  }
  return items;
}

function createState() {
  const now = Date.now();
  const session = (id, module_name, classroom, startMin, durMin, status) => ({
    id,
    module_name,
    classroom,
    starts_at: new Date(now + startMin * 60000).toISOString(),
    ends_at: new Date(now + (startMin + durMin) * 60000).toISOString(),
    status,
  });
  const attendance = seedHistory("1");
  const reasons = [
    "Cita mÃ©dica programada con especialista.",
    "Problemas de transporte por bloqueo de la carretera central.",
    "Enfermedad respiratoria con indicaciÃ³n de reposo.",
    "Emergencia familiar que requiriÃ³ mi presencia.",
  ];
  const justifications = attendance
    .filter((a) => a.status !== "ON_TIME")
    .slice(0, 6)
    .map((a, i) => {
      const status = i < 4 ? "PENDING" : i === 4 ? "APPROVED" : "REJECTED";
      a.justification_status = status;
      return {
        id: `j-seed-${i + 1}`,
        attendance_id: a.id,
        user_id: "1",
        reason: reasons[i % reasons.length],
        created_at: new Date(Date.now() - (i + 1) * 3600000).toISOString(),
        status,
        review_comment:
          status === "REJECTED"
            ? "El certificado presentado no corresponde a la fecha de la inasistencia."
            : status === "APPROVED"
              ? "Documento verificado."
              : null,
        reviewed_at: status === "PENDING" ? null : new Date().toISOString(),
        attachment: i % 2 === 0 ? "DEMO" : null,
      };
    });

  return {
    users: [
      {
        id: "1",
        dni: "12345678",
        password: "123456",
        full_name: "JOSÃ‰ MANUEL PALOMINO BARBA",
        role: "student",
        email: "jose@epae.edu.pe",
        phone: "+51 987 654 321",
        birth_date: "2000-04-12",
        address: "Jr. Los Ãngeles 123, Huancayo",
        device_uid: null,
      },
      {
        id: "2",
        dni: "87654321",
        password: "123456",
        full_name: "MARÃA ELENA QUISPE ROJAS",
        role: "teacher",
        email: "maria@epae.edu.pe",
        phone: "+51 964 123 456",
        birth_date: "1985-09-03",
        address: "Av. Ferrocarril 456, Huancayo",
        device_uid: null,
      },
      {
        id: "3",
        dni: "11111111",
        password: "123456",
        full_name: "CARLOS TORRES LEÃ“N",
        role: "student",
        email: "carlos@epae.edu.pe",
        phone: "+51 955 222 333",
        birth_date: "1999-01-20",
        address: "Calle Real 789, El Tambo",
        device_uid: "otro-dispositivo-registrado",
      },
    ],
    sessions: [
      session("s1", MODULES[0], "Taller 1", -5, 120, "SCHEDULED"),
      session("s2", MODULES[1], "Lab. 2", 150, 120, "SCHEDULED"),
      session("s3", MODULES[2], "Aula 4", -300, 120, "CLOSED"),
    ],
    tokens: new Map(),
    refresh: new Map(),
    manualCodes: new Map(),
    attendance,
    justifications,
    counter: 0,
  };
}

let db = createState();

// ---------- Utilidades ----------
const ok = (res, data, status = 200) => res.status(status).json({ data });
const fail = (res, status, message, code) =>
  res.status(status).json({ message, ...(code ? { code } : {}) });
const publicUser = ({ id, dni, full_name, role, email }) => ({
  id,
  dni,
  full_name,
  role,
  email,
});
const sign = (payload) =>
  crypto.createHmac("sha256", SECRET).update(payload).digest("base64url");
const nextId = (prefix) => `${prefix}-${++db.counter}`;

function distanceMeters(lat1, lng1, lat2, lng2) {
  const R = 6371000;
  const rad = (d) => (d * Math.PI) / 180;
  const dLat = rad(lat2 - lat1);
  const dLng = rad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(rad(lat1)) * Math.cos(rad(lat2)) * Math.sin(dLng / 2) ** 2;
  return 2 * R * Math.asin(Math.sqrt(a));
}

function issueTokens(user) {
  const access = `at_${crypto.randomBytes(24).toString("hex")}`;
  const refresh = `rt_${crypto.randomBytes(24).toString("hex")}`;
  db.tokens.set(access, {
    userId: user.id,
    exp: Date.now() + config.tokenTtlSeconds * 1000,
  });
  db.refresh.set(refresh, user.id);
  return { access_token: access, refresh_token: refresh };
}

// ---------- QR dinÃ¡mico ----------
const INVALID_QR = {
  http: 422,
  code: "QR_INVALID",
  message: "El cÃ³digo no es vÃ¡lido.",
};

function issueQr(sessionId) {
  const now = Date.now();
  for (const [code, v] of db.manualCodes) {
    if (v.exp + QR_GRACE_SECONDS * 1000 < now) db.manualCodes.delete(code);
  }

  const exp = now + QR_TTL_SECONDS * 1000;
  const payload = Buffer.from(
    JSON.stringify({
      sid: sessionId,
      exp,
      n: crypto.randomBytes(4).toString("hex"),
    }),
  ).toString("base64url");
  const manual = String(crypto.randomInt(0, 1000000)).padStart(6, "0");
  db.manualCodes.set(manual, { sid: sessionId, exp });

  return {
    token: `${payload}.${sign(payload)}`,
    manual_code: manual,
    ttl_seconds: QR_TTL_SECONDS,
  };
}

function resolveCredential(raw, refMs) {
  const value = String(raw || "").trim();
  let sid;
  let exp;

  if (value.includes(".")) {
    const [payload, signature] = value.split(".");
    const a = Buffer.from(signature || "");
    const b = Buffer.from(sign(payload));
    if (a.length !== b.length || !crypto.timingSafeEqual(a, b))
      return { error: INVALID_QR };
    try {
      ({ sid, exp } = JSON.parse(Buffer.from(payload, "base64url").toString()));
    } catch {
      return { error: INVALID_QR };
    }
  } else {
    const entry = db.manualCodes.get(value);
    if (!entry) return { error: INVALID_QR };
    ({ sid, exp } = entry);
  }

  if (refMs > exp + QR_GRACE_SECONDS * 1000) {
    return {
      error: {
        http: 422,
        code: "QR_EXPIRED",
        message: "El cÃ³digo expirÃ³. Usa el cÃ³digo actualizado.",
      },
    };
  }
  return { sid };
}

// ---------- MarcaciÃ³n ----------
const rejected = (http, code, message) => ({
  kind: "error",
  http,
  code,
  message,
});
const STATUS_MESSAGES = {
  ON_TIME: "Llegaste a tiempo.",
  LATE: "Llegaste con tardanza.",
  ABSENT: "Se registrÃ³ falta por llegada fuera de tiempo.",
};
const statusFor = (session, refMs) => {
  const minutes = (refMs - Date.parse(session.starts_at)) / 60000;
  return minutes <= ON_TIME_MINUTES
    ? "ON_TIME"
    : minutes <= LATE_MINUTES
      ? "LATE"
      : "ABSENT";
};

function enrolledStudents() {
  const real = db.users
    .filter((u) => u.role === "student")
    .map(({ id, dni, full_name }) => ({ id, dni, full_name }));
  return [...real, ...FAKE_STUDENTS];
}

function attendeeOf(session, student) {
  const record = db.attendance.find(
    (a) => a.session_id === session.id && a.user_id === student.id,
  );
  return {
    student_id: student.id,
    full_name: student.full_name,
    dni: student.dni,
    status: record ? record.status : null,
    marked_at: record ? record.marked_at : null,
    source: record ? record.source || "QR" : null,
  };
}

function simulateArrivals(session) {
  if (process.env.SIMULATE_ARRIVALS === "false") return;

  FAKE_STUDENTS.slice(0, 7).forEach((student, i) => {
    setTimeout(
      () => {
        const current = db.sessions.find((s) => s.id === session.id);
        if (!current || current.status !== "OPEN") return;
        if (
          db.attendance.some(
            (a) => a.session_id === session.id && a.user_id === student.id,
          )
        )
          return;

        db.attendance.push({
          id: nextId("a"),
          user_id: student.id,
          session_id: session.id,
          client_id: null,
          module_name: session.module_name,
          status: statusFor(session, Date.now()),
          session_date: new Date().toISOString().slice(0, 10),
          marked_at: new Date().toISOString(),
          sync_status: "ONLINE",
          justification_status: null,
          source: "QR",
        });
      },
      4000 + i * 6000,
    );
  });
}

function markCore(user, body, { refMs, offline }) {
  const existing = db.attendance.find(
    (a) =>
      body.client_id && a.client_id === body.client_id && a.user_id === user.id,
  );
  if (existing) return { kind: "idempotent", record: existing };

  const credential = resolveCredential(body.qr_payload, refMs);
  if (credential.error) return { kind: "error", ...credential.error };

  const session = db.sessions.find((s) => s.id === credential.sid);
  if (!session)
    return rejected(404, "SESSION_NOT_FOUND", "La sesiÃ³n no existe.");
  if (!offline && session.status !== "OPEN") {
    return rejected(422, "SESSION_CLOSED", "La sesiÃ³n no estÃ¡ abierta.");
  }

  if (GEOFENCE.enabled) {
    const lat = Number(body.latitude);
    const lng = Number(body.longitude);
    if (
      !Number.isFinite(lat) ||
      !Number.isFinite(lng) ||
      distanceMeters(lat, lng, GEOFENCE.lat, GEOFENCE.lng) > GEOFENCE.radius
    ) {
      return rejected(
        422,
        "OUT_OF_GEOFENCE",
        "EstÃ¡s fuera del Ã¡rea del CETPRO EPAE.",
      );
    }
  }

  const duplicate = db.attendance.find(
    (a) => a.user_id === user.id && a.session_id === session.id,
  );
  if (duplicate) return { kind: "duplicate", record: duplicate };

  const status = statusFor(session, refMs);
  const record = {
    id: nextId("a"),
    user_id: user.id,
    session_id: session.id,
    client_id: body.client_id || null,
    module_name: session.module_name,
    status,
    session_date: new Date().toISOString().slice(0, 10),
    marked_at: new Date().toISOString(),
    sync_status: offline ? "OFFLINE_SYNCED" : "ONLINE",
    justification_status: null,
    source: String(body.source || "qr").toUpperCase(),
  };
  db.attendance.push(record);
  return { kind: "created", record };
}

const recordResponse = (r) => ({
  id: r.id,
  status: r.status,
  sync_status: r.sync_status,
  marked_at: r.marked_at,
  module_name: r.module_name,
  message: STATUS_MESSAGES[r.status],
});

const historyItem = (r) => ({
  id: r.id,
  module_name: r.module_name,
  status: r.status,
  session_date: r.session_date,
  marked_at: r.marked_at,
  sync_status: r.sync_status,
  justification_status: r.justification_status,
});

function parseFilters(query) {
  const moduleId = query.module_id || null;
  return {
    month: query.month || null,
    from: query.from || null,
    to: query.to || null,
    status: query.status || null,
    moduleId,
    moduleName: moduleId ? MODULES[Number(moduleId) - 1] || null : null,
  };
}

function filterAttendance(userId, q = {}) {
  return db.attendance.filter(
    (a) =>
      a.user_id === userId &&
      (!q.month || a.session_date.startsWith(q.month)) &&
      (!q.from || a.session_date >= q.from) &&
      (!q.to || a.session_date <= q.to) &&
      (!q.moduleId || a.module_name === q.moduleName) &&
      (!q.status || a.status === q.status),
  );
}

function looksLikeImage(buffer) {
  if (!buffer || buffer.length < 4) return false;
  const jpeg = buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff;
  const png =
    buffer[0] === 0x89 &&
    buffer[1] === 0x50 &&
    buffer[2] === 0x4e &&
    buffer[3] === 0x47;
  return jpeg || png;
}

// ---------- App ----------
const app = express();
const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 5 * 1024 * 1024 },
});

app.use(express.json());
app.use((req, res, next) => {
  const start = Date.now();
  res.on("finish", () =>
    console.log(
      `${req.method} ${req.originalUrl} -> ${res.statusCode} (${Date.now() - start}ms)`,
    ),
  );
  next();
});
app.use((req, res, next) => setTimeout(next, config.latencyMs));

function auth(req, res, next) {
  const header = req.get("authorization") || "";
  const token = header.startsWith("Bearer ") ? header.slice(7) : null;
  const entry = token && db.tokens.get(token);
  if (!entry || entry.exp < Date.now()) {
    return fail(res, 401, "SesiÃ³n expirada.", "TOKEN_EXPIRED");
  }

  const user = db.users.find((u) => u.id === entry.userId);
  if (!user) return fail(res, 401, "SesiÃ³n invÃ¡lida.");
  if (user.device_uid && req.get("x-device-uid") !== user.device_uid) {
    return fail(
      res,
      403,
      "Este dispositivo no coincide con el registrado.",
      "DEVICE_MISMATCH",
    );
  }
  req.user = user;
  next();
}

const requireRole = (role) => (req, res, next) =>
  req.user.role === role
    ? next()
    : fail(res, 403, "No tienes permisos para esta acciÃ³n.", "FORBIDDEN_ROLE");

// --- Auth ---
app.post("/api/v1/auth/login", (req, res) => {
  const { dni, password, device_uid: deviceUid } = req.body || {};
  const user = db.users.find((u) => u.dni === dni && u.password === password);
  if (!user) return fail(res, 401, "DNI o contraseÃ±a incorrectos.");
  if (!deviceUid)
    return fail(res, 422, "Falta el identificador del dispositivo.");

  let deviceJustBound = false;
  if (!user.device_uid) {
    user.device_uid = deviceUid;
    deviceJustBound = true;
  } else if (user.device_uid !== deviceUid) {
    return fail(
      res,
      403,
      "Esta cuenta estÃ¡ vinculada a otro dispositivo.",
      "DEVICE_MISMATCH",
    );
  }

  ok(res, {
    ...issueTokens(user),
    user: publicUser(user),
    device_just_bound: deviceJustBound,
  });
});

app.post("/api/v1/auth/refresh", (req, res) => {
  const userId = db.refresh.get((req.body || {}).refresh_token);
  const user = db.users.find((u) => u.id === userId);
  if (!user) return fail(res, 401, "SesiÃ³n expirada.", "REFRESH_INVALID");
  if (user.device_uid && req.get("x-device-uid") !== user.device_uid) {
    return fail(
      res,
      403,
      "Este dispositivo no coincide con el registrado.",
      "DEVICE_MISMATCH",
    );
  }

  db.refresh.delete(req.body.refresh_token);
  ok(res, issueTokens(user));
});

app.get("/api/v1/auth/me", auth, (req, res) => ok(res, publicUser(req.user)));
const CLASSROOMS = ["Taller 1", "Lab. 2", "Aula 4", "Aula 5"];
const SCHEDULES = [
  "Lun y MiÃ© 08:00â€“10:00",
  "Mar y Jue 10:00â€“12:00",
  "Vie 14:00â€“18:00",
  "Lun y Vie 16:00â€“18:00",
];

const moduleInfos = (extra) =>
  MODULES.map((name, i) => ({
    module_id: String(i + 1),
    module_name: name,
    classroom: CLASSROOMS[i],
    schedule: SCHEDULES[i],
    ...extra(),
  }));

app.get("/api/v1/profile", auth, (req, res) => {
  const u = req.user;
  const base = {
    id: u.id,
    dni: u.dni,
    full_name: u.full_name,
    role: u.role,
    email: u.email,
    phone: u.phone || null,
    birth_date: u.birth_date || null,
    address: u.address || null,
    has_photo: Boolean(u.photo),
    photo_updated_at: u.photo_updated_at || null,
  };

  if (u.role === "teacher") {
    return ok(res, {
      ...base,
      teacher: {
        employee_code: "DOC-0047",
        specialty: "MecÃ¡nica Automotriz e InformÃ¡tica",
        position: "Docente contratado",
        hired_since: "2021-03-01",
        modules: moduleInfos(() => ({
          student_count: enrolledStudents().length,
        })),
      },
    });
  }

  ok(res, {
    ...base,
    student: {
      student_code: `EPAE-2026-${String(u.id).padStart(4, "0")}`,
      program: "TÃ©cnico Profesional",
      cycle: "II Ciclo",
      enrollment_status: "ACTIVE",
      enrolled_since: "2026-03-16",
      modules: moduleInfos(() => ({
        teacher_name: "MarÃ­a Elena Quispe Rojas",
      })),
    },
  });
});

const MAX_PHOTO_BYTES = 2 * 1024 * 1024;

app.get("/api/v1/profile/photo", auth, (req, res) => {
  if (!req.user.photo) return fail(res, 404, "No tienes foto de perfil.");
  res
    .type(req.user.photo[0] === 0xff ? "image/jpeg" : "image/png")
    .send(req.user.photo);
});

app.post("/api/v1/profile/photo", auth, upload.single("photo"), (req, res) => {
  if (!req.file) return fail(res, 422, "Selecciona una imagen.");
  if (!looksLikeImage(req.file.buffer)) {
    return fail(res, 422, "La foto debe ser una imagen JPG o PNG.");
  }
  if (req.file.size > MAX_PHOTO_BYTES) {
    return fail(res, 422, "La foto supera los 2 MB permitidos.");
  }

  req.user.photo = req.file.buffer;
  req.user.photo_updated_at = new Date().toISOString();
  ok(res, { has_photo: true, photo_updated_at: req.user.photo_updated_at });
});

app.delete("/api/v1/profile/photo", auth, (req, res) => {
  req.user.photo = null;
  req.user.photo_updated_at = null;
  res.status(204).end();
});

app.post("/api/v1/auth/logout", auth, (req, res) => {
  db.tokens.delete((req.get("authorization") || "").slice(7));
  res.status(204).end();
});

// --- Sesiones (docente) ---
app.get("/api/v1/sessions", auth, (req, res) => ok(res, db.sessions));

function setSessionStatus(status) {
  return (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesiÃ³n no existe.");
    if (session.status === "CLOSED")
      return fail(res, 409, "La sesiÃ³n ya fue cerrada.");
    session.status = status;
    if (status === "OPEN") simulateArrivals(session);
    ok(res, session);
  };
}

app.post(
  "/api/v1/sessions/:id/open",
  auth,
  requireRole("teacher"),
  setSessionStatus("OPEN"),
);
app.post(
  "/api/v1/sessions/:id/close",
  auth,
  requireRole("teacher"),
  setSessionStatus("CLOSED"),
);

app.get(
  "/api/v1/sessions/:id/qr-token",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesiÃ³n no existe.");
    if (session.status !== "OPEN")
      return fail(res, 409, "La sesiÃ³n no estÃ¡ abierta.", "SESSION_NOT_OPEN");
    ok(res, issueQr(session.id));
  },
);
app.get(
  "/api/v1/sessions/:id/attendance",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesiÃ³n no existe.");
    ok(res, {
      session,
      attendees: enrolledStudents().map((s) => attendeeOf(session, s)),
    });
  },
);

app.put(
  "/api/v1/sessions/:id/attendance/:studentId",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesiÃ³n no existe.");
    const student = enrolledStudents().find(
      (s) => s.id === req.params.studentId,
    );
    if (!student)
      return fail(
        res,
        404,
        "El estudiante no estÃ¡ matriculado en esta sesiÃ³n.",
      );

    const { status, reason } = req.body || {};
    if (!["ON_TIME", "LATE", "ABSENT"].includes(status))
      return fail(res, 422, "Estado invÃ¡lido.");
    if (!reason || reason.trim().length < 5) {
      return fail(
        res,
        422,
        "Indica el motivo de la correcciÃ³n (mÃ­nimo 5 caracteres).",
      );
    }

    let record = db.attendance.find(
      (a) => a.session_id === session.id && a.user_id === student.id,
    );
    if (record) {
      record.status = status;
      record.source = "TEACHER";
      record.adjust_reason = reason.trim();
    } else {
      record = {
        id: nextId("a"),
        user_id: student.id,
        session_id: session.id,
        client_id: null,
        module_name: session.module_name,
        status,
        session_date: new Date().toISOString().slice(0, 10),
        marked_at: new Date().toISOString(),
        sync_status: "ONLINE",
        justification_status: null,
        source: "TEACHER",
        adjust_reason: reason.trim(),
      };
      db.attendance.push(record);
    }
    ok(res, attendeeOf(session, student));
  },
);

// --- Asistencia ---
app.post(
  "/api/v1/attendance/mark",
  auth,
  requireRole("student"),
  (req, res) => {
    const result = markCore(req.user, req.body || {}, {
      refMs: Date.now(),
      offline: false,
    });

    if (result.kind === "error")
      return fail(res, result.http, result.message, result.code);
    if (result.kind === "duplicate") {
      return fail(
        res,
        409,
        "Ya registraste tu asistencia en esta sesiÃ³n.",
        "ALREADY_MARKED",
      );
    }
    ok(
      res,
      recordResponse(result.record),
      result.kind === "created" ? 201 : 200,
    );
  },
);

app.post(
  "/api/v1/attendance/sync",
  auth,
  requireRole("student"),
  (req, res) => {
    const records = Array.isArray((req.body || {}).records)
      ? req.body.records
      : [];

    const results = records.map((item) => {
      const captured = Date.parse(item.captured_at);
      const refMs = Number.isFinite(captured)
        ? Math.min(captured, Date.now())
        : Date.now();
      const result = markCore(req.user, item, { refMs, offline: true });

      if (result.kind === "error") {
        return {
          client_id: item.client_id,
          status: "rejected",
          message: result.message,
        };
      }
      if (result.kind === "created")
        return { client_id: item.client_id, status: "synced" };
      return { client_id: item.client_id, status: "duplicate" };
    });

    ok(res, { results });
  },
);

app.get("/api/v1/attendance/history", auth, (req, res) => {
  const page = Math.max(1, Number(req.query.page) || 1);
  const perPage = Math.min(50, Math.max(1, Number(req.query.per_page) || 20));

  const items = filterAttendance(req.user.id, parseFilters(req.query)).sort(
    (a, b) =>
      b.session_date.localeCompare(a.session_date) || b.id.localeCompare(a.id),
  );

  res.json({
    data: items.slice((page - 1) * perPage, page * perPage).map(historyItem),
    meta: {
      current_page: page,
      last_page: Math.max(1, Math.ceil(items.length / perPage)),
    },
  });
});

// --- Reportes ---
app.get("/api/v1/reports/monthly-summary", auth, (req, res) => {
  const filters = parseFilters(req.query);
  const items = filterAttendance(req.user.id, { ...filters, status: null });
  const count = (list) => ({
    on_time: list.filter((a) => a.status === "ON_TIME").length,
    late: list.filter((a) => a.status === "LATE").length,
    absent: list.filter((a) => a.status === "ABSENT").length,
  });

  const modules = MODULES.map((name, i) => ({
    module_id: String(i + 1),
    module_name: name,
    ...count(items.filter((a) => a.module_name === name)),
  })).filter((m) => m.on_time + m.late + m.absent > 0);

  ok(res, {
    period:
      filters.month ||
      (filters.from && filters.to ? `${filters.from}/${filters.to}` : null),
    ...count(items),
    modules,
  });
});

function hashSeed(text) {
  let h = 2166136261;
  for (const c of text) {
    h ^= c.charCodeAt(0);
    h = Math.imul(h, 16777619);
  }
  return h >>> 0;
}

function studentCounts(moduleId, studentId, month) {
  const total = month ? 8 : 30;
  const h = hashSeed(`${moduleId}:${studentId}:${month || "sem"}`);
  const absent = Math.round(total * ((h % 40) / 100));
  const late = Math.round(total * (((h >> 8) % 20) / 100));
  return { on_time: Math.max(0, total - absent - late), late, absent };
}

function moduleOverviewOf(id, name, month) {
  const students = enrolledStudents();
  const sums = students.reduce(
    (acc, s) => {
      const c = studentCounts(id, s.id, month);
      return {
        on_time: acc.on_time + c.on_time,
        late: acc.late + c.late,
        absent: acc.absent + c.absent,
      };
    },
    { on_time: 0, late: 0, absent: 0 },
  );
  return {
    module_id: id,
    module_name: name,
    sessions_held: month ? 8 : 30,
    student_count: students.length,
    ...sums,
  };
}

app.get(
  "/api/v1/reports/teacher/modules",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const month = req.query.month || null;
    ok(
      res,
      MODULES.map((name, i) => moduleOverviewOf(String(i + 1), name, month)),
    );
  },
);

app.get(
  "/api/v1/reports/teacher/modules/:id",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const name = MODULES[Number(req.params.id) - 1];
    if (!name) return fail(res, 404, "El mÃ³dulo no existe.");
    const month = req.query.month || null;

    ok(res, {
      module: moduleOverviewOf(req.params.id, name, month),
      students: enrolledStudents().map((s) => ({
        student_id: s.id,
        full_name: s.full_name,
        dni: s.dni,
        ...studentCounts(req.params.id, s.id, month),
      })),
    });
  },
);

app.get(
  "/api/v1/reports/justifications",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const from = String(req.query.from || "0000-01-01");
    const to = String(req.query.to || "9999-12-31");

    const items = db.justifications
      .filter((j) => {
        if (j.status === "PENDING" || !j.reviewed_at) return false;
        const day = j.reviewed_at.slice(0, 10);
        return day >= from && day <= to;
      })
      .sort((a, b) => b.reviewed_at.localeCompare(a.reviewed_at))
      .map(reviewItemOf);

    ok(res, items);
  },
);

// --- Justificaciones ---
app.post(
  "/api/v1/justifications",
  auth,
  requireRole("student"),
  upload.single("attachment"),
  (req, res) => {
    const { attendance_id: attendanceId, reason } = req.body || {};
    const record = db.attendance.find(
      (a) => a.id === attendanceId && a.user_id === req.user.id,
    );

    if (!record)
      return fail(res, 404, "No se encontrÃ³ la asistencia indicada.");
    if (record.status === "ON_TIME")
      return fail(res, 422, "Solo se pueden justificar faltas o tardanzas.");
    if (record.justification_status)
      return fail(res, 409, "Esta asistencia ya tiene una justificaciÃ³n.");
    if (!reason || reason.trim().length < 10) {
      return fail(res, 422, "El motivo debe tener al menos 10 caracteres.");
    }
    if (req.file && !looksLikeImage(req.file.buffer)) {
      return fail(res, 422, "El adjunto debe ser una imagen JPG o PNG.");
    }

    record.justification_status = "PENDING";
    const justification = {
      id: nextId("j"),
      attendance_id: record.id,
      user_id: req.user.id,
      reason: reason.trim(),
      created_at: new Date().toISOString(),
      status: "PENDING",
      review_comment: null,
      reviewed_at: null,
      attachment: req.file ? req.file.buffer : null,
    };
    db.justifications.push(justification);

    ok(
      res,
      {
        id: justification.id,
        attendance_id: justification.attendance_id,
        status: justification.status,
        reason: justification.reason,
        created_at: justification.created_at,
      },
      201,
    );
  },
);
function reviewItemOf(j) {
  const record = db.attendance.find((a) => a.id === j.attendance_id);
  const student = enrolledStudents().find((s) => s.id === j.user_id);
  return {
    id: j.id,
    student: { id: student.id, full_name: student.full_name, dni: student.dni },
    module_name: record.module_name,
    session_date: record.session_date,
    attendance_status: record.status,
    reason: j.reason,
    created_at: j.created_at,
    status: j.status,
    has_attachment: Boolean(j.attachment),
    review_comment: j.review_comment,
    reviewed_at: j.reviewed_at,
  };
}

app.get("/api/v1/justifications", auth, requireRole("teacher"), (req, res) => {
  const status = String(req.query.status || "PENDING").toUpperCase();
  const items = db.justifications
    .filter((j) => j.status === status)
    .sort((a, b) => b.created_at.localeCompare(a.created_at))
    .map(reviewItemOf);
  ok(res, items);
});

app.get(
  "/api/v1/justifications/:id/attachment",
  auth,
  requireRole("teacher"),
  async (req, res) => {
    const justification = db.justifications.find((j) => j.id === req.params.id);
    if (!justification || !justification.attachment) {
      return fail(res, 404, "La justificaciÃ³n no tiene adjunto.");
    }

    try {
      const buffer =
        justification.attachment === "DEMO"
          ? await QRCode.toBuffer("CERTIFICADO MEDICO - DEMO", {
              type: "png",
              width: 480,
              margin: 2,
            })
          : justification.attachment;
      res.type(buffer[0] === 0xff ? "image/jpeg" : "image/png").send(buffer);
    } catch (err) {
      fail(res, 500, "No se pudo generar el adjunto.");
    }
  },
);

app.patch(
  "/api/v1/justifications/:id",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const justification = db.justifications.find((j) => j.id === req.params.id);
    if (!justification) return fail(res, 404, "La justificaciÃ³n no existe.");
    if (justification.status !== "PENDING") {
      return fail(res, 409, "Esta justificaciÃ³n ya fue revisada.");
    }

    const { decision, comment } = req.body || {};
    if (!["APPROVED", "REJECTED"].includes(decision))
      return fail(res, 422, "DecisiÃ³n invÃ¡lida.");
    if (decision === "REJECTED" && (!comment || comment.trim().length < 5)) {
      return fail(
        res,
        422,
        "Indica el motivo del rechazo (mÃ­nimo 5 caracteres).",
      );
    }

    justification.status = decision;
    justification.review_comment = comment ? comment.trim() : null;
    justification.reviewed_at = new Date().toISOString();

    const record = db.attendance.find(
      (a) => a.id === justification.attendance_id,
    );
    if (record) record.justification_status = decision;

    ok(res, reviewItemOf(justification));
  },
);

// --- Utilidades de desarrollo ---
app.post("/__mock/reset", (req, res) => {
  db = createState();
  res.json({ message: "Estado reiniciado." });
});

app.post("/__mock/config", (req, res) => {
  const { latencyMs, tokenTtlSeconds } = req.body || {};
  if (Number.isFinite(latencyMs)) config.latencyMs = latencyMs;
  if (Number.isFinite(tokenTtlSeconds))
    config.tokenTtlSeconds = tokenTtlSeconds;
  res.json(config);
});

app.get("/__mock/qr/:sessionId", async (req, res) => {
  if (!/^[\w-]+$/.test(req.params.sessionId))
    return fail(res, 400, "Id invÃ¡lido.");
  const qr = issueQr(req.params.sessionId);
  const svg = await QRCode.toString(qr.token, {
    type: "svg",
    margin: 2,
    width: 320,
  });

  res.type("html").send(
    `<!doctype html><meta charset="utf-8"><meta http-equiv="refresh" content="15">
<title>QR mock</title>
<body style="font-family:sans-serif;text-align:center;padding:24px">
<h2>SesiÃ³n ${req.params.sessionId}</h2>${svg}
<p style="font-size:34px;letter-spacing:6px"><b>${qr.manual_code}</b></p>
<p>Se actualiza cada 15 s (vigencia ${QR_TTL_SECONDS} s). La sesiÃ³n debe estar abierta desde el panel docente.</p>
</body>`,
  );
});

// ---------- Errores ----------
app.use((req, res) => fail(res, 404, "Ruta no encontrada."));
app.use((err, req, res, next) => {
  if (err.code === "LIMIT_FILE_SIZE")
    return fail(res, 422, "La imagen supera los 5 MB permitidos.");
  console.error(err.message);
  fail(res, 500, "Error interno del mock.");
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Mock EPAE escuchando en http://localhost:${PORT}`);
  console.log(
    "Estudiante: 12345678 / 123456 | Docente: 87654321 / 123456 | Bloqueado: 11111111 / 123456",
  );
});

```

## 1.4 Modelos, Datasources y Red en lib/

### epae-movil\lib\core\constants\api_endpoints.dart
```dart
abstract final class ApiEndpoints {
  static const String _v1 = '/api/v1';

  // Auth
  static const String login = '$_v1/auth/login';
  static const String refresh = '$_v1/auth/refresh';
  static const String logout = '$_v1/auth/logout';
  static const String me = '$_v1/auth/me';
  static const String profile = '$_v1/profile';
  static const String profilePhoto = '$_v1/profile/photo';

  // Sesiones
  static const String sessions = '$_v1/sessions';
  static String sessionOpen(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/open';
  static String sessionClose(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/close';
  static String sessionQrToken(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/qr-token';
  static String sessionAttendance(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/attendance';
  static String sessionAttendanceStudent(String id, String studentId) =>
      '$sessions/${Uri.encodeComponent(id)}/attendance/${Uri.encodeComponent(studentId)}';

  // Asistencia
  static const String attendanceMark = '$_v1/attendance/mark';
  static const String attendanceSync = '$_v1/attendance/sync';
  static const String attendanceHistory = '$_v1/attendance/history';

  // Justificaciones
  static const String justifications = '$_v1/justifications';
  static String justificationById(String id) =>
      '$justifications/${Uri.encodeComponent(id)}';
  static String justificationAttachment(String id) =>
      '$justifications/${Uri.encodeComponent(id)}/attachment';

  // Reportes
  static const String monthlySummary = '$_v1/reports/monthly-summary';
  static const String teacherModulesReport = '$_v1/reports/teacher/modules';
  static String teacherModuleReport(String id) =>
      '$teacherModulesReport/${Uri.encodeComponent(id)}';
  static const String justificationsReport = '$_v1/reports/justifications';
}
```

### epae-movil\lib\core\constants\app_assets.dart
```dart
abstract final class AppAssets {
  static const String logo = 'assets/images/logo_epae.jpeg';
}
```

### epae-movil\lib\core\constants\app_colors.dart
```dart
import 'package:flutter/material.dart';

abstract final class AppColors {
  // Marca
  static const Color primary = Color(0xFF7A0C1E);
  static const Color primaryDark = Color(0xFF5A0815);
  static const Color primaryLight = Color(0xFFA3162D);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Claro
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF7F4F4);
  static const Color lightBorder = Color(0xFFE5DEDF);
  static const Color lightTextPrimary = Color(0xFF1F1A1B);
  static const Color lightTextSecondary = Color(0xFF6B6366);

  // Oscuro
  static const Color darkBackground = Color(0xFF140D0F);
  static const Color darkSurface = Color(0xFF211618);
  static const Color darkBorder = Color(0xFF3A2A2D);
  static const Color darkTextPrimary = Color(0xFFF5EFF0);
  static const Color darkTextSecondary = Color(0xFFB8AAAD);
  static const Color darkPrimary = Color(0xFFC2334B);

  // Estados de asistencia
  static const Color onTime = Color(0xFF2E7D32);
  static const Color late = Color(0xFFF9A825);
  static const Color absent = Color(0xFFD32F2F);
  static const Color offline = Color(0xFF546E7A);

  static const Color error = Color(0xFFD32F2F);
  static const Color success = onTime;
  static const Color warning = late;
}
```

### epae-movil\lib\core\constants\app_config.dart
```dart
abstract final class AppConfig {
  static const String appName = 'EPAE Asistencia';
  // Splash
  static const Duration minSplashDuration = Duration(milliseconds: 1800);

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.cetproepae.edu.pe',
  );
  static const bool useMockAuth = bool.fromEnvironment(
    'USE_MOCK_AUTH',
    defaultValue: false,
  );

  // Red
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  // Geocerca (pre-validaciÃ³n local; la validaciÃ³n definitiva es del backend)
  static const double maxGpsAccuracyMeters = 50;
    // Ajustes locales
  static const String settingsBox = 'app_settings';

  // Alertas preventivas (% de asistencia)
  static const double minAttendanceRate = 70;
  static const double warningAttendanceRate = 80;
  static const int minSessionsForAlert = 3;
    // Seguridad de release
  static const String pinnedSpkiSha256 =
      String.fromEnvironment('PINNED_SPKI_SHA256');
  static const bool allowUnpinned = bool.fromEnvironment('ALLOW_UNPINNED');
  static const bool skipIntegrityCheck =
      bool.fromEnvironment('SKIP_INTEGRITY_CHECK');
      
  static const Duration gpsTimeout = Duration(seconds: 10);

  // QR dinÃ¡mico
  static const Duration qrScanCooldown = Duration(seconds: 3);

  // Offline / sync
  static const int syncBatchSize = 50;
  static const int syncMaxRetries = 5;
  static const Duration syncRetryInterval = Duration(seconds: 60);
  
    // Adjuntos
  static const Duration uploadTimeout = Duration(seconds: 60);
  static const int maxAttachmentBytes = 5 * 1024 * 1024;
  static const int maxProfilePhotoBytes = 2 * 1024 * 1024;

  // Hive
  static const String offlineQueueBox = 'offline_attendance_queue';
  static const String hiveKeyStorageName = 'hive_encryption_key';
}

```

### epae-movil\lib\core\errors\error_banner.dart
```dart
import 'package:flutter/material.dart';

import '../errors/failures.dart';

String failureMessage(Failure failure) {
  if (failure is ValidationFailure && failure.fieldErrors.isNotEmpty) {
    return failure.fieldErrors.values.first.first;
  }
  return failure.message;
}

class ErrorBanner extends StatelessWidget {
  const ErrorBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: error.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: error),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: TextStyle(color: error))),
        ],
      ),
    );
  }
}
```

### epae-movil\lib\core\errors\exceptions.dart
```dart
sealed class AppException implements Exception {
  const AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => '$runtimeType(code: $code, message: $message)';
}

final class ServerException extends AppException {
  const ServerException(super.message, {super.code, this.statusCode});
  final int? statusCode;
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'Sin conexiÃ³n a internet.']);
}

final class TimeoutAppException extends AppException {
  const TimeoutAppException([super.message = 'Tiempo de espera agotado.']);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'SesiÃ³n expirada.']);
}

final class DeviceMismatchException extends AppException {
  const DeviceMismatchException([
    super.message = 'Este dispositivo no coincide con el registrado.',
  ]);
}

final class ValidationException extends AppException {
  const ValidationException(super.message, {this.fieldErrors = const {}});
  final Map<String, List<String>> fieldErrors;
}

final class LocationException extends AppException {
  const LocationException(super.message, {super.code});
}

final class MockLocationException extends AppException {
  const MockLocationException([
    super.message = 'Se detectÃ³ ubicaciÃ³n simulada (GPS falso).',
  ]);
}

final class UntrustedDeviceException extends AppException {
  const UntrustedDeviceException([
    super.message = 'Dispositivo no seguro (root/jailbreak).',
  ]);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Error de almacenamiento local.']);
}
```

### epae-movil\lib\core\errors\failures.dart
```dart
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

typedef FutureEither<T> = Future<Either<Failure, T>>;

sealed class Failure extends Equatable {
  const Failure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code, this.statusCode});
  final int? statusCode;

  @override
  List<Object?> get props => [message, code, statusCode];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sin conexiÃ³n a internet.']);
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'Tiempo de espera agotado.']);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'SesiÃ³n expirada.']);
}

final class DeviceMismatchFailure extends Failure {
  const DeviceMismatchFailure([
    super.message =
        'Dispositivo no autorizado. Contacte a la administraciÃ³n del CETPRO EPAE.',
  ]);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {this.fieldErrors = const {}});
  final Map<String, List<String>> fieldErrors;

  @override
  List<Object?> get props => [message, code, fieldErrors];
}

final class LocationFailure extends Failure {
  const LocationFailure(super.message, {super.code});
}

final class MockLocationFailure extends Failure {
  const MockLocationFailure([
    super.message = 'Desactive la ubicaciÃ³n simulada para marcar asistencia.',
  ]);
}

final class UntrustedDeviceFailure extends Failure {
  const UntrustedDeviceFailure([
    super.message = 'Este dispositivo no cumple los requisitos de seguridad.',
  ]);
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Error de almacenamiento local.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'OcurriÃ³ un error inesperado.']);
}
```

### epae-movil\lib\core\errors\failure_mapper.dart
```dart
import 'exceptions.dart';
import 'failures.dart';

Failure mapExceptionToFailure(Object error) {
  return switch (error) {
    final ValidationException e =>
      ValidationFailure(e.message, fieldErrors: e.fieldErrors),
    final ServerException e =>
      ServerFailure(e.message, code: e.code, statusCode: e.statusCode),
    final NetworkException e => NetworkFailure(e.message),
    final TimeoutAppException e => TimeoutFailure(e.message),
    final UnauthorizedException e => UnauthorizedFailure(e.message),
    final DeviceMismatchException e => DeviceMismatchFailure(e.message),
    final MockLocationException e => MockLocationFailure(e.message),
    final UntrustedDeviceException e => UntrustedDeviceFailure(e.message),
    final LocationException e => LocationFailure(e.message, code: e.code),
    final CacheException e => CacheFailure(e.message),
    _ => const UnknownFailure(),
  };
}
```

### epae-movil\lib\core\network\auth_interceptor.dart
```dart
import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import '../errors/exceptions.dart';
import '../utils/device_info_service.dart';
import 'auth_token_storage.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required Dio dio,
    required Dio refreshDio,
    required AuthTokenStorage tokens,
    required DeviceInfoService device,
    required void Function() onSessionExpired,
  })  : _dio = dio,
        _refreshDio = refreshDio,
        _tokens = tokens,
        _device = device,
        _onSessionExpired = onSessionExpired;

  static const _publicPaths = {ApiEndpoints.login, ApiEndpoints.refresh};
  static const _retriedFlag = 'retried';

  final Dio _dio;
  final Dio _refreshDio;
  final AuthTokenStorage _tokens;
  final DeviceInfoService _device;
  final void Function() _onSessionExpired;

  Future<bool>? _refreshing;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      options.headers['X-Device-UID'] = await _device.getDeviceUid();

      if (!_publicPaths.contains(options.path)) {
        final token = await _tokens.readAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      }
      handler.next(options);
    } on AppException catch (e) {
      handler.reject(
        DioException(requestOptions: options, error: e),
        true,
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;

    if (!isUnauthorized ||
        _publicPaths.contains(options.path) ||
        options.extra[_retriedFlag] == true) {
      return handler.next(err);
    }

    final refreshed = await (_refreshing ??=
        _refreshToken().whenComplete(() => _refreshing = null));

    if (!refreshed) {
      await _tokens.clear();
      _onSessionExpired();
      return handler.next(err);
    }

    try {
      options.extra[_retriedFlag] = true;
      options.headers['Authorization'] =
          'Bearer ${await _tokens.readAccessToken()}';
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _tokens.readRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      final response = await _refreshDio.post<Map<String, dynamic>>(
        ApiEndpoints.refresh,
        data: {'refresh_token': refreshToken},
        options: Options(
          headers: {'X-Device-UID': await _device.getDeviceUid()},
        ),
      );

      final body = response.data ?? const <String, dynamic>{};
      final data = body['data'] is Map<String, dynamic>
          ? body['data'] as Map<String, dynamic>
          : body;

      final access = data['access_token'] as String?;
      if (access == null || access.isEmpty) return false;

      await _tokens.saveTokens(
        accessToken: access,
        refreshToken: data['refresh_token'] as String?,
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
```

### epae-movil\lib\core\network\auth_token_storage.dart
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/secure_storage_provider.dart';

class AuthTokenStorage {
  const AuthTokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  Future<String?> readAccessToken() => _storage.read(key: _accessKey);
  Future<String?> readRefreshToken() => _storage.read(key: _refreshKey);

  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    await _storage.write(key: _accessKey, value: accessToken);
    if (refreshToken != null) {
      await _storage.write(key: _refreshKey, value: refreshToken);
    }
  }

  Future<bool> hasSession() async =>
      (await readAccessToken())?.isNotEmpty ?? false;

  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}

final authTokenStorageProvider = Provider<AuthTokenStorage>((ref) {
  return AuthTokenStorage(ref.watch(secureStorageProvider));
});
```

### epae-movil\lib\core\network\certificate_pinning.dart
```dart
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class CertificatePinning {
  const CertificatePinning(this.pins);

  /// Huellas separadas por coma: SHA-256 hexadecimal en minÃºsculas del SPKI.
  factory CertificatePinning.fromConfig(String raw) {
    final pins = raw
        .split(',')
        .map((pin) => pin.trim().toLowerCase())
        .where((pin) => pin.isNotEmpty)
        .toSet();
    return CertificatePinning(pins);
  }

  final Set<String> pins;

  bool get isEnabled => pins.isNotEmpty;

  void applyTo(Dio dio) {
    if (!isEnabled) return;

    dio.httpClientAdapter = IOHttpClientAdapter(
      validateCertificate: (certificate, host, port) {
        if (certificate == null) return false;
        final spki = _extractSpki(certificate.der);
        if (spki == null) return false;
        return pins.contains(sha256.convert(spki).toString());
      },
    );
  }

  static Uint8List? _extractSpki(Uint8List der) {
    try {
      final certificate = _Tlv.read(der, 0);
      final tbs = _Tlv.read(der, certificate.contentStart);

      var offset = tbs.contentStart;
      final first = _Tlv.read(der, offset);
      if (first.tag == 0xA0) {
        offset = first.end; // VersiÃ³n explÃ­cita (v3).
      }

      // serialNumber, signature, issuer, validity, subject.
      for (var i = 0; i < 5; i++) {
        offset = _Tlv.read(der, offset).end;
      }

      final spki = _Tlv.read(der, offset);
      return Uint8List.sublistView(der, spki.start, spki.end);
    } catch (_) {
      return null;
    }
  }
}

class _Tlv {
  const _Tlv(this.tag, this.start, this.contentStart, this.end);

  final int tag;
  final int start;
  final int contentStart;
  final int end;

  static _Tlv read(Uint8List data, int offset) {
    final tag = data[offset];
    var length = data[offset + 1];
    var header = 2;

    if (length & 0x80 != 0) {
      final byteCount = length & 0x7F;
      length = 0;
      for (var i = 0; i < byteCount; i++) {
        length = (length << 8) | data[offset + 2 + i];
      }
      header = 2 + byteCount;
    }

    return _Tlv(tag, offset, offset + header, offset + header + length);
  }
}
```

### epae-movil\lib\core\network\dio_client.dart
```dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_config.dart';
import '../utils/device_info_service.dart';
import 'auth_interceptor.dart';
import 'auth_token_storage.dart';
import 'certificate_pinning.dart';
import 'error_interceptor.dart';

class SessionExpiredNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void notify() => state++;
}

final sessionExpiredProvider =
    NotifierProvider<SessionExpiredNotifier, int>(SessionExpiredNotifier.new);

final dioProvider = Provider<Dio>((ref) {
  if (kReleaseMode && !AppConfig.baseUrl.startsWith('https://')) {
    throw StateError('API_BASE_URL debe usar HTTPS en producciÃ³n.');
  }

  final pinning = CertificatePinning.fromConfig(AppConfig.pinnedSpkiSha256);
  if (kReleaseMode && !pinning.isEnabled && !AppConfig.allowUnpinned) {
    throw StateError(
      'Release sin certificate pinning: define PINNED_SPKI_SHA256.',
    );
  }

  final options = BaseOptions(
    baseUrl: AppConfig.baseUrl,
    connectTimeout: AppConfig.connectTimeout,
    receiveTimeout: AppConfig.receiveTimeout,
    sendTimeout: AppConfig.sendTimeout,
    headers: const {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  );

  final dio = Dio(options);
  final refreshDio = Dio(options.copyWith())
    ..interceptors.add(ErrorInterceptor());

  pinning
    ..applyTo(dio)
    ..applyTo(refreshDio);

  dio.interceptors.addAll([
    AuthInterceptor(
      dio: dio,
      refreshDio: refreshDio,
      tokens: ref.watch(authTokenStorageProvider),
      device: ref.watch(deviceInfoServiceProvider),
      onSessionExpired: () =>
          ref.read(sessionExpiredProvider.notifier).notify(),
    ),
    ErrorInterceptor(),
    if (kDebugMode)
      LogInterceptor(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
      ),
  ]);

  return dio;
});
```

### epae-movil\lib\core\network\error_interceptor.dart
```dart
import 'package:dio/dio.dart';

import '../errors/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is AppException) return handler.next(err);
    handler.next(err.copyWith(error: _map(err)));
  }

  AppException _map(DioException err) {
  switch (err.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutAppException();

    case DioExceptionType.connectionError:
      return const NetworkException();

    case DioExceptionType.badResponse:
      return _mapResponse(err.response);

    case DioExceptionType.cancel:
      return const ServerException('Solicitud cancelada.');

    case DioExceptionType.badCertificate:
      return const ServerException('Certificado de servidor invÃ¡lido.');

    case DioExceptionType.unknown:
      return const NetworkException();
  }
}

  AppException _mapResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final body = response?.data;
    final map = body is Map<String, dynamic> ? body : const <String, dynamic>{};
    final message = map['message'] as String?;
    final code = map['code'] as String?;

    switch (status) {
      case 401:
        return message != null
            ? UnauthorizedException(message)
            : const UnauthorizedException();
      case 403:
        return message != null
            ? DeviceMismatchException(message)
            : const DeviceMismatchException();
      case 422:
        return ValidationException(
          message ?? 'Datos invÃ¡lidos.',
          fieldErrors: _parseFieldErrors(map['errors']),
        );
      default:
        return ServerException(
          message ?? 'Error del servidor.',
          code: code,
          statusCode: status,
        );
    }
  }

  Map<String, List<String>> _parseFieldErrors(Object? raw) {
    if (raw is! Map) return const {};
    return raw.map(
      (key, value) => MapEntry(
        key.toString(),
        value is List ? value.map((e) => e.toString()).toList() : [value.toString()],
      ),
    );
  }
}

/// Extrae la AppException de cualquier error capturado en un repositorio.
Object unwrapException(Object error) {
  if (error is DioException && error.error is AppException) {
    return error.error!;
  }
  return error;
}
```

### epae-movil\lib\core\network\json_utils.dart
```dart
Map<String, dynamic> unwrapData(Map<String, dynamic> json) {
  final data = json['data'];
  return data is Map<String, dynamic> ? data : json;
}
```

### epae-movil\lib\core\network\mock_auth_interceptor.dart
```dart
import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';

class MockAuthInterceptor extends Interceptor {
  static const _accounts = <String, Map<String, dynamic>>{
    '70302213': {
      'id': 'mock-student-2',
      'dni': '70302213',
      'full_name': 'Estudiante Demo',
      'role': 'student',
      'email': 'estudiante.demo@epae.test',
    },
    '12345678': {
      'id': 'mock-student-1',
      'dni': '12345678',
      'full_name': 'Ana Demo Estudiante',
      'role': 'student',
      'email': 'ana.demo@epae.test',
    },
    '87654321': {
      'id': 'mock-teacher-1',
      'dni': '87654321',
      'full_name': 'Carlos Demo Docente',
      'role': 'teacher',
      'email': 'carlos.demo@epae.test',
    },
  };
  static const _passwords = <String, String>{
    '70302213': 'Estudiante1234',
    '12345678': 'Demo1234',
    '87654321': 'Demo1234',
  };

  String? _accessToken;
  String? _refreshToken;
  Map<String, dynamic>? _user;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final path = options.path;
    if (path == ApiEndpoints.login && options.method == 'POST') {
      _login(options, handler);
    } else if (path == ApiEndpoints.me && options.method == 'GET') {
      _me(options, handler);
    } else if (path == ApiEndpoints.refresh && options.method == 'POST') {
      _refresh(options, handler);
    } else if (path == ApiEndpoints.logout && options.method == 'POST') {
      _logout(options, handler);
    } else {
      handler.next(options);
    }
  }

  void _login(RequestOptions options, RequestInterceptorHandler handler) {
    final body = options.data;
    final dni = body is Map ? body['dni'] : null;
    final password = body is Map ? body['password'] : null;
    final user = dni is String ? _accounts[dni] : null;

    if (user == null || password != _passwords[dni]) {
      _reject(options, handler, 401, 'DNI o contraseÃ±a incorrectos.');
      return;
    }

    _user = user;
    _accessToken = 'mock-access-$dni';
    _refreshToken = 'mock-refresh-$dni';
    _resolve(options, handler, {
      'data': {
        'access_token': _accessToken,
        'refresh_token': _refreshToken,
        'user': user,
        'device_just_bound': false,
      },
    });
  }

  void _me(RequestOptions options, RequestInterceptorHandler handler) {
    if (_user == null ||
        options.headers['Authorization'] != 'Bearer $_accessToken') {
      _reject(options, handler, 401, 'La sesiÃ³n de prueba no es vÃ¡lida.');
      return;
    }
    _resolve(
      options,
      handler,
      {
        'data': {'user': _user},
      },
    );
  }

  void _refresh(RequestOptions options, RequestInterceptorHandler handler) {
    final body = options.data;
    final token = body is Map ? body['refresh_token'] : null;
    if (_user == null || token != _refreshToken) {
      _reject(options, handler, 401, 'No se pudo renovar la sesiÃ³n de prueba.');
      return;
    }

    _accessToken = 'mock-access-${_user!['dni']}';
    _resolve(options, handler, {
      'data': {
        'access_token': _accessToken,
        'refresh_token': _refreshToken,
      },
    });
  }

  void _logout(RequestOptions options, RequestInterceptorHandler handler) {
    _user = null;
    _accessToken = null;
    _refreshToken = null;
    handler.resolve(
      Response<void>(
        requestOptions: options,
        statusCode: 204,
      ),
    );
  }

  void _resolve(
    RequestOptions options,
    RequestInterceptorHandler handler,
    Map<String, dynamic> data,
  ) {
    handler.resolve(
      Response<Map<String, dynamic>>(
        requestOptions: options,
        statusCode: 200,
        data: data,
      ),
    );
  }

  void _reject(
    RequestOptions options,
    RequestInterceptorHandler handler,
    int statusCode,
    String message,
  ) {
    handler.reject(
      DioException(
        requestOptions: options,
        response: Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: statusCode,
          data: {'message': message},
        ),
        type: DioExceptionType.badResponse,
      ),
    );
  }
}

```

### epae-movil\lib\core\network\network_info.dart
```dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NetworkInfo {
  NetworkInfo(this._connectivity);

  final Connectivity _connectivity;

  static bool _hasConnection(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);

  Future<bool> get isConnected async =>
      _hasConnection(await _connectivity.checkConnectivity());

  Stream<bool> get onStatusChange =>
      _connectivity.onConnectivityChanged.map(_hasConnection).distinct();
}

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfo(Connectivity());
});

final connectivityProvider = StreamProvider<bool>((ref) {
  return ref.watch(networkInfoProvider).onStatusChange;
});
```

### epae-movil\lib\core\router\app_router.dart
```dart
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'placeholder_page.dart';
import 'session_state.dart';
import '../../features/auth/presentation/screens/device_binding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/attendance/presentation/screens/manual_code_screen.dart';
import '../../features/attendance/presentation/screens/offline_queue_screen.dart';
import '../../features/attendance/presentation/screens/qr_scanner_screen.dart';
import '../../features/dashboard/presentation/screens/history_screen.dart';
import '../../features/dashboard/presentation/screens/student_home_screen.dart';
import '../../features/dashboard/presentation/widgets/student_shell.dart';
import '../../features/dashboard/domain/entities/history_item.dart';
import '../../features/justification/presentation/screens/justification_form_screen.dart';
import '../../features/dashboard/presentation/screens/teacher_home_screen.dart';
import '../../features/sessions/domain/entities/class_session.dart';
import '../../features/sessions/presentation/screens/session_qr_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/sessions/presentation/screens/session_monitor_screen.dart';
import '../../features/justification/domain/entities/justification_review.dart';
import '../../features/justification/presentation/screens/justification_inbox_screen.dart';
import '../../features/justification/presentation/screens/justification_review_screen.dart';
import '../../features/reports/presentation/screens/justifications_report_screen.dart';
import '../../features/reports/presentation/screens/module_report_screen.dart';
import '../../features/reports/presentation/screens/teacher_reports_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<SessionState>(ref.read(sessionProvider));
  ref.listen<SessionState>(sessionProvider, (_, next) => refresh.value = next);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) =>
        _guard(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.deviceBlocked,
        builder: (_, __) => const DeviceBindingScreen(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (_, __, navigationShell) =>
            StudentShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.studentHome,
                builder: (_, __) => const StudentHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                builder: (_, __) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (_, __) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.teacherHome,
        builder: (_, __) => const TeacherHomeScreen(),
      ),
            GoRoute(
        path: AppRoutes.teacherProfile,
        builder: (_, __) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.sessionQrPattern,
        builder: (_, state) {
          final extra = state.extra;
          return SessionQrScreen(
            sessionId: state.pathParameters['id']!,
            title: extra is ClassSession ? extra.moduleName : null,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.sessionDetailPattern,
        builder: (_, state) {
          final extra = state.extra;
          return SessionMonitorScreen(
            sessionId: state.pathParameters['id']!,
            title: extra is ClassSession ? extra.moduleName : null,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.scan,
        builder: (_, __) => const QrScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.manualCode,
        builder: (_, __) => const ManualCodeScreen(),
      ),
      GoRoute(
        path: AppRoutes.offlineQueue,
        builder: (_, __) => const OfflineQueueScreen(),
      ),
      GoRoute(
        path: AppRoutes.newJustification,
        builder: (_, state) {
          final item = state.extra;
          return item is HistoryItem
              ? JustificationFormScreen(item: item)
              : const PlaceholderPage(title: 'JustificaciÃ³n no disponible');
        },
      ),
            GoRoute(
        path: AppRoutes.justificationInbox,
        builder: (_, __) => const JustificationInboxScreen(),
      ),
      GoRoute(
        path: AppRoutes.justificationReviewPattern,
        builder: (_, state) {
          final extra = state.extra;
          return extra is JustificationReview
              ? JustificationReviewScreen(item: extra)
              : const PlaceholderPage(title: 'JustificaciÃ³n no disponible');
        },
      ),
            GoRoute(
        path: AppRoutes.teacherReports,
        builder: (_, __) => const TeacherReportsScreen(),
      ),
      GoRoute(
        path: AppRoutes.moduleReportPattern,
        builder: (_, state) {
          final extra = state.extra;
          return extra is ModuleReportArgs
              ? ModuleReportScreen(args: extra)
              : const PlaceholderPage(title: 'Reporte no disponible');
        },
      ),
      GoRoute(
        path: AppRoutes.justificationsReport,
        builder: (_, __) => const JustificationsReportScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });

  return router;
});

String? _guard(SessionState session, String location) {
  switch (session.status) {
    case SessionStatus.unknown:
      return location == AppRoutes.splash ? null : AppRoutes.splash;
    case SessionStatus.deviceBlocked:
      return location == AppRoutes.deviceBlocked
          ? null
          : AppRoutes.deviceBlocked;
    case SessionStatus.unauthenticated:
      return location == AppRoutes.login ? null : AppRoutes.login;
    case SessionStatus.authenticated:
      final home = AppRoutes.homeFor(session.role);
      final isPublic = location == AppRoutes.splash ||
          location == AppRoutes.login ||
          location == AppRoutes.deviceBlocked;
      if (isPublic || !AppRoutes.isAllowed(session.role, location)) {
        return home;
      }
      return null;
  }
}
```

### epae-movil\lib\core\router\app_routes.dart
```dart
import 'session_state.dart';

abstract final class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const deviceBlocked = '/device-blocked';

  static const studentHome = '/student';
  static const teacherHome = '/teacher';

  static const teacherProfile = '/teacher/profile';

  static const sessionQrPattern = '/teacher/session/:id/qr';
  static String sessionQr(String id) =>
      '/teacher/session/${Uri.encodeComponent(id)}/qr';

  static const sessionDetailPattern = '/teacher/session/:id';
  static String sessionDetail(String id) =>
      '/teacher/session/${Uri.encodeComponent(id)}';
      
  static const justificationInbox = '/teacher/justifications';
  static const justificationReviewPattern = '/teacher/justifications/:id';
  static String justificationReview(String id) =>
      '/teacher/justifications/${Uri.encodeComponent(id)}';
      
  static const teacherReports = '/teacher/reports';
  static const moduleReportPattern = '/teacher/reports/modules/:id';
  static String moduleReport(String id) =>
      '/teacher/reports/modules/${Uri.encodeComponent(id)}';
  static const justificationsReport = '/teacher/reports/justifications';

  static const history = '/history';
  static const profile = '/profile';

  static const scan = '/scan';
  static const manualCode = '/manual-code';
  static const offlineQueue = '/offline-queue';
  static const newJustification = '/justifications/new';

  static const _studentOnly = [
    studentHome,
    history,
    profile,
    scan,
    manualCode,
    offlineQueue,
    '/justifications',
  ];

  static const _teacherOnly = [teacherHome];

  static String homeFor(UserRole? role) =>
      role == UserRole.teacher ? teacherHome : studentHome;

  static bool isAllowed(UserRole? role, String location) {
    bool matches(List<String> prefixes) =>
        prefixes.any((p) => location == p || location.startsWith('$p/'));

    if (matches(_teacherOnly)) return role == UserRole.teacher;
    if (matches(_studentOnly)) return role == UserRole.student;
    return true;
  }
}
```

### epae-movil\lib\core\router\placeholder_page.dart
```dart
import 'package:flutter/material.dart';

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
```

### epae-movil\lib\core\router\session_failure_handler.dart
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/failures.dart';
import 'session_state.dart';

extension SessionFailureHandler on Ref {
  void handleSessionFailure(Failure failure) {
    if (failure is DeviceMismatchFailure) {
      read(sessionProvider.notifier).deviceBlocked();
    }
  }
}
```

### epae-movil\lib\core\router\session_state.dart
```dart
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/dio_client.dart';

enum SessionStatus { unknown, authenticated, unauthenticated, deviceBlocked }

enum UserRole { student, teacher }

class SessionState extends Equatable {
  const SessionState._(this.status, this.role);

  const SessionState.unknown() : this._(SessionStatus.unknown, null);
  const SessionState.unauthenticated()
      : this._(SessionStatus.unauthenticated, null);
  const SessionState.deviceBlocked()
      : this._(SessionStatus.deviceBlocked, null);
  const SessionState.authenticated(UserRole role)
      : this._(SessionStatus.authenticated, role);

  final SessionStatus status;
  final UserRole? role;

  @override
  List<Object?> get props => [status, role];
}

class SessionNotifier extends Notifier<SessionState> {
  @override
  SessionState build() {
    ref.listen<int>(sessionExpiredProvider, (_, __) => signOut());
    return const SessionState.unknown();
  }

  void authenticated(UserRole role) => state = SessionState.authenticated(role);
  void deviceBlocked() => state = const SessionState.deviceBlocked();
  void signOut() => state = const SessionState.unauthenticated();
}

final sessionProvider =
    NotifierProvider<SessionNotifier, SessionState>(SessionNotifier.new);
```

### epae-movil\lib\core\storage\local_storage_initializer.dart
```dart
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_config.dart';

Future<void> initLocalStorage(FlutterSecureStorage secureStorage) async {
  await Hive.initFlutter();
  final cipher = HiveAesCipher(await _loadOrCreateKey(secureStorage));

  try {
    await Hive.openBox<String>(
      AppConfig.offlineQueueBox,
      encryptionCipher: cipher,
    );
  } catch (_) {
    // Clave perdida o caja corrupta: se recrea vacÃ­a.
    await Hive.deleteBoxFromDisk(AppConfig.offlineQueueBox);
    await Hive.openBox<String>(
      AppConfig.offlineQueueBox,
      encryptionCipher: cipher,
    );
  }
    await Hive.openBox<String>(AppConfig.settingsBox);
}

Future<List<int>> _loadOrCreateKey(FlutterSecureStorage storage) async {
  final stored = await storage.read(key: AppConfig.hiveKeyStorageName);
  if (stored != null && stored.isNotEmpty) return base64Decode(stored);

  final key = Hive.generateSecureKey();
  await storage.write(
    key: AppConfig.hiveKeyStorageName,
    value: base64Encode(key),
  );
  return key;
}
```

### epae-movil\lib\core\theme\app_theme.dart
```dart
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(
        const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.primaryDark,
          onSecondary: AppColors.onPrimary,
          surface: AppColors.lightBackground,
          onSurface: AppColors.lightTextPrimary,
          surfaceContainerHighest: AppColors.lightSurface,
          onSurfaceVariant: AppColors.lightTextSecondary,
          outline: AppColors.lightBorder,
          error: AppColors.error,
        ),
      );

  static ThemeData get dark => _build(
        const ColorScheme.dark(
          primary: AppColors.darkPrimary,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.primaryLight,
          onSecondary: AppColors.onPrimary,
          surface: AppColors.darkBackground,
          onSurface: AppColors.darkTextPrimary,
          surfaceContainerHighest: AppColors.darkSurface,
          onSurfaceVariant: AppColors.darkTextSecondary,
          outline: AppColors.darkBorder,
          error: AppColors.error,
        ),
      );

  static ThemeData _build(ColorScheme scheme) {
    final isLight = scheme.brightness == Brightness.light;
    final headerColor = isLight ? AppColors.primary : AppColors.darkSurface;
    final radius = BorderRadius.circular(14);

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: headerColor,
        foregroundColor: AppColors.onPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: AppColors.onPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: scheme.outline),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: scheme.primary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: border(scheme.outline),
        enabledBorder: border(scheme.outline),
        focusedBorder: border(scheme.primary, 1.5),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, 1.5),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primary.withValues(alpha: 0.12),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
```

### epae-movil\lib\core\theme\theme_mode_provider.dart
```dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_config.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';

  Box<String> get _box => Hive.box<String>(AppConfig.settingsBox);

  @override
  ThemeMode build() =>
      ThemeMode.values.asNameMap()[_box.get(_key)] ?? ThemeMode.system;

  void set(ThemeMode mode) {
    state = mode;
    unawaited(_box.put(_key, mode.name));
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
```

### epae-movil\lib\core\utils\device_info_service.dart
```dart
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../errors/exceptions.dart';
import 'secure_storage_provider.dart';

class DeviceInfoService {
  DeviceInfoService({
    required FlutterSecureStorage storage,
    DeviceInfoPlugin? plugin,
    Uuid? uuid,
  })  : _storage = storage,
        _plugin = plugin ?? DeviceInfoPlugin(),
        _uuid = uuid ?? const Uuid();

  static const String _uidKey = 'device_uid';

  final FlutterSecureStorage _storage;
  final DeviceInfoPlugin _plugin;
  final Uuid _uuid;

  String? _cachedUid;

  Future<String> getDeviceUid() async {
    if (_cachedUid != null) return _cachedUid!;
    try {
      var uid = await _storage.read(key: _uidKey);
      if (uid == null || uid.isEmpty) {
        uid = _uuid.v4();
        await _storage.write(key: _uidKey, value: uid);
      }
      return _cachedUid = uid;
    } catch (_) {
      throw const CacheException('No se pudo obtener el identificador del dispositivo.');
    }
  }

  Future<String> getDeviceModel() async {
    if (Platform.isAndroid) {
      final info = await _plugin.androidInfo;
      return '${info.manufacturer} ${info.model}';
    }
    if (Platform.isIOS) {
      final info = await _plugin.iosInfo;
      return info.utsname.machine;
    }
    return 'unknown';
  }

  String get platform => Platform.isAndroid ? 'android' : 'ios';
}

final deviceInfoServiceProvider = Provider<DeviceInfoService>((ref) {
  return DeviceInfoService(storage: ref.watch(secureStorageProvider));
});
```

### epae-movil\lib\core\utils\device_integrity_service.dart
```dart
import 'package:flutter/foundation.dart';
import 'package:safe_device/safe_device.dart';

import '../constants/app_config.dart';

class DeviceIntegrityService {
  const DeviceIntegrityService();

  Future<bool> isCompromised() async {
    if (!kReleaseMode || AppConfig.skipIntegrityCheck) return false;

    try {
      final rooted = await SafeDevice.isJailBroken;
      final real = await SafeDevice.isRealDevice;
      return rooted || !real;
    } catch (_) {
      return false;
    }
  }
}
```

### epae-movil\lib\core\utils\location_service.dart
```dart
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:safe_device/safe_device.dart';

import '../constants/app_config.dart';
import '../errors/exceptions.dart';

class GeoPosition {
  const GeoPosition({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
  });

  final double latitude;
  final double longitude;
  final double accuracy;
  final DateTime timestamp;
}

class LocationService {
  const LocationService();

  /// Valida integridad del dispositivo. Lanza si es inseguro.
  Future<void> assertDeviceIntegrity() async {
    if (!kReleaseMode) return;

    final isRooted = await SafeDevice.isJailBroken;
    if (isRooted) throw const UntrustedDeviceException();

    final isReal = await SafeDevice.isRealDevice;
    if (!isReal) throw const UntrustedDeviceException('Emuladores no permitidos.');

    final isMock = await SafeDevice.isMockLocation;
    if (isMock) throw const MockLocationException();
  }

  Future<void> _ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(
        'Active el GPS del dispositivo.',
        code: 'GPS_DISABLED',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw const LocationException(
        'Permiso de ubicaciÃ³n denegado.',
        code: 'PERMISSION_DENIED',
      );
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        'Permiso de ubicaciÃ³n bloqueado. HabilÃ­telo en Ajustes.',
        code: 'PERMISSION_DENIED_FOREVER',
      );
    }
  }

  Future<GeoPosition> getCurrentPosition() async {
    await assertDeviceIntegrity();
    await _ensurePermission();

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: AppConfig.gpsTimeout,
      );

      if (kReleaseMode && position.isMocked) {
        throw const MockLocationException();
      }

      if (position.accuracy > AppConfig.maxGpsAccuracyMeters) {
        throw const LocationException(
          'SeÃ±al GPS dÃ©bil. AcÃ©rquese a una ventana o al exterior.',
          code: 'LOW_ACCURACY',
        );
      }

      return GeoPosition(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        timestamp: position.timestamp,
      );
    } on TimeoutException {
      throw const LocationException(
        'No se pudo obtener la ubicaciÃ³n a tiempo.',
        code: 'GPS_TIMEOUT',
      );
    }
  }

  Future<void> openAppSettings() => Geolocator.openAppSettings();
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return const LocationService();
});
```

### epae-movil\lib\core\utils\name_utils.dart
```dart
String firstNameOf(String? fullName) {
  final trimmed = fullName?.trim() ?? '';
  if (trimmed.isEmpty) return '';
  final first = trimmed.split(RegExp(r'\s+')).first.toLowerCase();
  return first[0].toUpperCase() + first.substring(1);
}
String titleCaseName(String name) {
  return name
      .trim()
      .split(RegExp(r'\s+'))
      .map(
        (w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1).toLowerCase(),
      )
      .join(' ');
}
```

### epae-movil\lib\core\utils\secure_storage_provider.dart
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
  );
});
```

### epae-movil\lib\core\widgets\brand_logo.dart
```dart
import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({this.width = 240, super.key});

  final double width;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        AppAssets.logo,
        width: width,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        semanticLabel: 'Logotipo del CETPRO EPAE',
      ),
    );
  }
}
```

### epae-movil\lib\core\widgets\integrity_blocked_app.dart
```dart
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../theme/app_theme.dart';

class IntegrityBlockedApp extends StatelessWidget {
  const IntegrityBlockedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.gpp_bad_outlined, size: 84, color: AppColors.error),
                SizedBox(height: 24),
                Text(
                  'Dispositivo no compatible',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 12),
                Text(
                  'Por seguridad, la aplicaciÃ³n no puede ejecutarse en dispositivos modificados (root/jailbreak) ni en emuladores.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### epae-movil\lib\core\widgets\network_background.dart
```dart
import 'package:flutter/material.dart';

class NetworkBackground extends StatelessWidget {
  const NetworkBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: _NetworkPainter(Theme.of(context).colorScheme.primary),
        ),
        child,
      ],
    );
  }
}

class _NetworkPainter extends CustomPainter {
  const _NetworkPainter(this.color);

  final Color color;

  static const List<Offset> _nodes = [
    Offset(0.02, 0.04),
    Offset(0.14, 0.09),
    Offset(0.28, 0.03),
    Offset(0.08, 0.20),
    Offset(0.22, 0.17),
    Offset(0.95, 0.05),
    Offset(0.82, 0.12),
    Offset(0.97, 0.22),
    Offset(0.72, 0.03),
    Offset(0.04, 0.86),
    Offset(0.16, 0.93),
    Offset(0.30, 0.97),
    Offset(0.06, 0.99),
    Offset(0.96, 0.84),
    Offset(0.84, 0.92),
    Offset(0.70, 0.98),
    Offset(0.93, 0.97),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final points = _nodes
        .map((n) => Offset(n.dx * size.width, n.dy * size.height))
        .toList();
    final maxDistance = size.shortestSide * 0.45;

    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..strokeWidth = 1;
    final dotPaint = Paint()..color = color.withValues(alpha: 0.35);

    for (var i = 0; i < points.length; i++) {
      for (var j = i + 1; j < points.length; j++) {
        if ((points[i] - points[j]).distance < maxDistance) {
          canvas.drawLine(points[i], points[j], linePaint);
        }
      }
    }
    for (final p in points) {
      canvas.drawCircle(p, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_NetworkPainter oldDelegate) => oldDelegate.color != color;
}
```

### epae-movil\lib\features\attendance\data\datasources\attendance_local_datasource.dart
```dart
import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/pending_attendance.dart';
import '../models/pending_attendance_model.dart';

class AttendanceLocalDataSource {
  const AttendanceLocalDataSource(this._box);

  final Box<String> _box;

  Future<void> save(PendingAttendance item) async {
    try {
      await _box.put(
        item.id,
        jsonEncode(PendingAttendanceModel.toLocalJson(item)),
      );
    } catch (_) {
      throw const CacheException('No se pudo guardar la marcaciÃ³n offline.');
    }
  }

  Future<List<PendingAttendance>> getAll() async {
    final items = <PendingAttendance>[];

    for (final key in _box.keys.toList()) {
      final raw = _box.get(key);
      if (raw == null) continue;
      try {
        items.add(
          PendingAttendanceModel.fromLocalJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        );
      } catch (_) {
        await _box.delete(key); // Ãtem corrupto: se descarta.
      }
    }

    items.sort((a, b) => a.capturedAt.compareTo(b.capturedAt));
    return items;
  }

  Future<void> remove(String id) async {
    try {
      await _box.delete(id);
    } catch (_) {
      throw const CacheException('No se pudo eliminar el Ã­tem de la cola.');
    }
  }

  Stream<int> watchCount() async* {
    yield _box.length;
    yield* _box.watch().map((_) => _box.length);
  }
}
```

### epae-movil\lib\features\attendance\data\datasources\attendance_remote_datasource.dart
```dart
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/location_service.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/qr_payload.dart';
import '../models/attendance_record_model.dart';
import '../models/pending_attendance_model.dart';
import '../models/sync_item_result_model.dart';

class AttendanceRemoteDataSource {
  const AttendanceRemoteDataSource(this._dio);

  final Dio _dio;

  Future<AttendanceRecord> mark({
    required String clientId,
    required QrPayload payload,
    required MarkSource source,
    required GeoPosition position,
    required DateTime capturedAt,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.attendanceMark,
      data: {
        'client_id': clientId,
        'qr_payload': payload.value,
        'source': source.name,
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
        'captured_at': capturedAt.toUtc().toIso8601String(),
      },
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return AttendanceRecordModel.fromJson(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }

  /// Devuelve el resultado por `client_id`.
  Future<Map<String, SyncItemResultModel>> sync(
    List<PendingAttendance> items,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.attendanceSync,
      data: {'records': items.map(PendingAttendanceModel.toSyncJson).toList()},
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      final data = body['data'] is Map<String, dynamic>
          ? body['data'] as Map<String, dynamic>
          : body;
      final results = (data['results'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(SyncItemResultModel.fromJson);
      return {for (final r in results) r.clientId: r};
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}
```

### epae-movil\lib\features\attendance\data\models\attendance_record_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/attendance_record.dart';
import 'attendance_wire_mappers.dart';

abstract final class AttendanceRecordModel {
  static AttendanceRecord fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    return AttendanceRecord(
      id: data['id'].toString(),
      status: AttendanceStatusMapper.fromApi(data['status'] as String?),
      syncStatus: SyncStatusMapper.fromApi(data['sync_status'] as String?),
      markedAt: DateTime.tryParse(data['marked_at'] as String? ?? '')
              ?.toLocal() ??
          DateTime.now(),
      moduleName: data['module_name'] as String?,
      message: data['message'] as String?,
    );
  }
}
```

### epae-movil\lib\features\attendance\data\models\attendance_wire_mappers.dart
```dart
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/attendance_status.dart';
import '../../domain/entities/sync_status.dart';

abstract final class AttendanceStatusMapper {
  static AttendanceStatus fromApi(String? value) =>
      switch (value?.toUpperCase()) {
        'ON_TIME' => AttendanceStatus.onTime,
        'LATE' => AttendanceStatus.late,
        'ABSENT' => AttendanceStatus.absent,
        _ => throw const ServerException('Estado de asistencia desconocido.'),
      };

  static String toApi(AttendanceStatus status) => switch (status) {
        AttendanceStatus.onTime => 'ON_TIME',
        AttendanceStatus.late => 'LATE',
        AttendanceStatus.absent => 'ABSENT',
      };
}

abstract final class SyncStatusMapper {
  static SyncStatus fromApi(String? value) =>
      value?.toUpperCase() == 'OFFLINE_SYNCED'
          ? SyncStatus.offlineSynced
          : SyncStatus.synced;
}
```

### epae-movil\lib\features\attendance\data\models\pending_attendance_model.dart
```dart
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/qr_payload.dart';
import '../../domain/entities/sync_status.dart';

abstract final class PendingAttendanceModel {
  static Map<String, dynamic> toLocalJson(PendingAttendance p) => {
        'id': p.id,
        'qr_payload': p.payload.value,
        'source': p.source.name,
        'captured_at': p.capturedAt.toUtc().toIso8601String(),
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracy': p.accuracy,
        'device_uid': p.deviceUid,
        'sync_status': p.syncStatus.name,
        'attempts': p.attempts,
        'last_error': p.lastError,
      };

  /// Lanza si el JSON estÃ¡ corrupto (el datasource lo descarta).
  static PendingAttendance fromLocalJson(Map<String, dynamic> json) {
    final payload = QrPayload.tryParse(json['qr_payload'] as String?);
    if (payload == null) throw const FormatException('payload invÃ¡lido');

    return PendingAttendance(
      id: json['id'] as String,
      payload: payload,
      source: MarkSource.values.byName(json['source'] as String),
      capturedAt: DateTime.parse(json['captured_at'] as String),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      accuracy: (json['accuracy'] as num).toDouble(),
      deviceUid: json['device_uid'] as String,
      syncStatus: SyncStatus.values.byName(json['sync_status'] as String),
      attempts: json['attempts'] as int? ?? 0,
      lastError: json['last_error'] as String?,
    );
  }

  static Map<String, dynamic> toSyncJson(PendingAttendance p) => {
        'client_id': p.id,
        'qr_payload': p.payload.value,
        'source': p.source.name,
        'captured_at': p.capturedAt.toUtc().toIso8601String(),
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracy': p.accuracy,
        'device_uid': p.deviceUid,
      };
}
```

### epae-movil\lib\features\attendance\data\models\sync_item_result_model.dart
```dart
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

  /// `true` si el servidor lo registrÃ³ o ya lo tenÃ­a (idempotencia).
  final bool accepted;
  final String? message;
}
```

### epae-movil\lib\features\attendance\domain\entities\attendance_record.dart
```dart
import 'package:equatable/equatable.dart';

import 'attendance_status.dart';
import 'sync_status.dart';

class AttendanceRecord extends Equatable {
  const AttendanceRecord({
    required this.id,
    required this.status,
    required this.syncStatus,
    required this.markedAt,
    this.moduleName,
    this.message,
  });

  final String id;
  final AttendanceStatus status;
  final SyncStatus syncStatus;

  /// Hora oficial registrada por el servidor.
  final DateTime markedAt;
  final String? moduleName;
  final String? message;

  @override
  List<Object?> get props =>
      [id, status, syncStatus, markedAt, moduleName, message];
}
```

### epae-movil\lib\features\attendance\domain\entities\attendance_status.dart
```dart
enum AttendanceStatus { onTime, late, absent }
```

### epae-movil\lib\features\attendance\domain\entities\mark_result.dart
```dart
import 'package:equatable/equatable.dart';

import 'attendance_record.dart';
import 'pending_attendance.dart';

sealed class MarkResult extends Equatable {
  const MarkResult();
}

final class MarkedOnline extends MarkResult {
  const MarkedOnline(this.record);

  final AttendanceRecord record;

  @override
  List<Object?> get props => [record];
}

final class QueuedOffline extends MarkResult {
  const QueuedOffline(this.pending);

  final PendingAttendance pending;

  @override
  List<Object?> get props => [pending];
}
```

### epae-movil\lib\features\attendance\domain\entities\mark_source.dart
```dart
enum MarkSource { qr, manual }
```

### epae-movil\lib\features\attendance\domain\entities\pending_attendance.dart
```dart
import 'package:equatable/equatable.dart';

import 'mark_source.dart';
import 'qr_payload.dart';
import 'sync_status.dart';

class PendingAttendance extends Equatable {
  const PendingAttendance({
    required this.id,
    required this.payload,
    required this.source,
    required this.capturedAt,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.deviceUid,
    this.syncStatus = SyncStatus.pending,
    this.attempts = 0,
    this.lastError,
  });

  final String id;
  final QrPayload payload;
  final MarkSource source;

  /// Hora del dispositivo: solo evidencia, no es la hora oficial.
  final DateTime capturedAt;
  final double latitude;
  final double longitude;
  final double accuracy;
  final String deviceUid;
  final SyncStatus syncStatus;
  final int attempts;
  final String? lastError;

  PendingAttendance copyWith({
    SyncStatus? syncStatus,
    int? attempts,
    String? lastError,
  }) {
    return PendingAttendance(
      id: id,
      payload: payload,
      source: source,
      capturedAt: capturedAt,
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
      deviceUid: deviceUid,
      syncStatus: syncStatus ?? this.syncStatus,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  List<Object?> get props => [
        id,
        payload,
        source,
        capturedAt,
        latitude,
        longitude,
        accuracy,
        deviceUid,
        syncStatus,
        attempts,
        lastError,
      ];
}
```

### epae-movil\lib\features\attendance\domain\entities\qr_payload.dart
```dart
import 'package:equatable/equatable.dart';

class QrPayload extends Equatable {
  const QrPayload._(this.value);

  static const int maxLength = 1024;
  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');

  final String value;

  /// Devuelve `null` si el valor no es un payload aceptable.
  static QrPayload? tryParse(String? raw) {
    final value = raw?.trim();
    if (value == null || value.isEmpty || value.length > maxLength) return null;
    if (_controlChars.hasMatch(value)) return null;
    return QrPayload._(value);
  }

  @override
  List<Object?> get props => [value];
}
```

### epae-movil\lib\features\attendance\domain\entities\sync_status.dart
```dart
enum SyncStatus { synced, offlineSynced, pending, failed }
```

### epae-movil\lib\features\attendance\domain\entities\sync_summary.dart
```dart
import 'package:equatable/equatable.dart';

class SyncSummary extends Equatable {
  const SyncSummary({
    required this.synced,
    required this.failed,
    required this.remaining,
  });

  const SyncSummary.empty() : this(synced: 0, failed: 0, remaining: 0);

  final int synced;
  final int failed;
  final int remaining;

  @override
  List<Object?> get props => [synced, failed, remaining];
}
```

### epae-movil\lib\features\auth\data\datasources\auth_local_datasource.dart
```dart
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/auth_token_storage.dart';
import '../models/user_model.dart';

class AuthLocalDataSource {
  const AuthLocalDataSource(this._tokens, this._storage);

  static const _userKey = 'cached_user';

  final AuthTokenStorage _tokens;
  final FlutterSecureStorage _storage;

  Future<bool> hasSession() => _tokens.hasSession();

  Future<void> saveSession({
    required String accessToken,
    required UserModel user,
    String? refreshToken,
  }) async {
    try {
      await _tokens.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
      await cacheUser(user);
    } catch (_) {
      throw const CacheException('No se pudo guardar la sesiÃ³n.');
    }
  }

  Future<void> cacheUser(UserModel user) async {
    await _storage.write(key: _userKey, value: jsonEncode(user.toJson()));
  }

  Future<UserModel?> readUser() async {
    try {
      final raw = await _storage.read(key: _userKey);
      if (raw == null) return null;
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clear() async {
    try {
      await _tokens.clear();
      await _storage.delete(key: _userKey);
    } catch (_) {
      throw const CacheException('No se pudo cerrar la sesiÃ³n local.');
    }
  }
}
```

### epae-movil\lib\features\auth\data\datasources\auth_remote_datasource.dart
```dart
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/device_info_service.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._dio, this._device);

  final Dio _dio;
  final DeviceInfoService _device;

  Future<LoginResponseModel> login({
    required String dni,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {
        'dni': dni,
        'password': password,
        'device_uid': await _device.getDeviceUid(),
        'device_name': await _device.getDeviceModel(),
        'platform': _device.platform,
      },
    );
    return _parse(response, LoginResponseModel.fromJson);
  }

  Future<UserModel> me() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.me);
    return _parse(response, (json) {
      final data = json['data'] is Map<String, dynamic>
          ? json['data'] as Map<String, dynamic>
          : json;
      final user = data['user'] is Map<String, dynamic>
          ? data['user'] as Map<String, dynamic>
          : data;
      return UserModel.fromJson(user);
    });
  }

  Future<void> logout() async {
    await _dio.post<void>(ApiEndpoints.logout);
  }

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}
```

### epae-movil\lib\features\auth\data\datasources\remembered_dni_storage.dart
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/utils/secure_storage_provider.dart';

class RememberedDniStorage {
  const RememberedDniStorage(this._storage);

  static const _key = 'remembered_dni';

  final FlutterSecureStorage _storage;

  Future<String?> read() async {
    try {
      return await _storage.read(key: _key);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(String dni) async {
    try {
      await _storage.write(key: _key, value: dni);
    } catch (_) {
      // Conveniencia opcional: un fallo no debe bloquear el login.
    }
  }

  Future<void> clear() async {
    try {
      await _storage.delete(key: _key);
    } catch (_) {
      // Ãdem.
    }
  }
}

final rememberedDniStorageProvider = Provider<RememberedDniStorage>((ref) {
  return RememberedDniStorage(ref.watch(secureStorageProvider));
});
```

### epae-movil\lib\features\auth\data\models\login_response_model.dart
```dart
import 'user_model.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.accessToken,
    required this.user,
    this.refreshToken,
    this.deviceJustBound = false,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final data =
        json['data'] is Map<String, dynamic> ? json['data'] as Map<String, dynamic> : json;

    return LoginResponseModel(
      accessToken: data['access_token'] as String,
      refreshToken: data['refresh_token'] as String?,
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
      deviceJustBound: data['device_just_bound'] == true,
    );
  }

  final String accessToken;
  final String? refreshToken;
  final UserModel user;
  final bool deviceJustBound;
}
```

### epae-movil\lib\features\auth\data\models\user_model.dart
```dart
import '../../../../core/errors/exceptions.dart';
import '../../../../core/router/session_state.dart';
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.dni,
    required super.fullName,
    required super.role,
    super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      dni: json['dni'].toString(),
      fullName: (json['full_name'] ?? json['name']).toString(),
      role: UserModel.parseRole(json['role']),
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'dni': dni,
        'full_name': fullName,
        'role': role.name,
        'email': email,
      };

    static UserRole parseRole(Object? raw) {
    final value = (raw is Map ? raw['name'] : raw)?.toString().toLowerCase();
    return switch (value) {
      'student' || 'estudiante' || 'alumno' => UserRole.student,
      'teacher' || 'docente' || 'profesor' => UserRole.teacher,
      _ => throw const ServerException('Rol de usuario no soportado.'),
    };
  }
}
```

### epae-movil\lib\features\auth\domain\entities\auth_session.dart
```dart
import 'package:equatable/equatable.dart';

import 'user.dart';

class AuthSession extends Equatable {
  const AuthSession({required this.user, this.deviceJustBound = false});

  final User user;
  final bool deviceJustBound;

  @override
  List<Object?> get props => [user, deviceJustBound];
}
```

### epae-movil\lib\features\auth\domain\entities\user.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../../core/router/session_state.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.dni,
    required this.fullName,
    required this.role,
    this.email,
  });

  final String id;
  final String dni;
  final String fullName;
  final UserRole role;
  final String? email;

  @override
  List<Object?> get props => [id, dni, fullName, role, email];
}
```

### epae-movil\lib\features\dashboard\data\datasources\dashboard_remote_datasource.dart
```dart
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/attendance_filter.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/history_page.dart';
import '../models/attendance_summary_model.dart';
import '../models/history_page_model.dart';

class DashboardRemoteDataSource {
  const DashboardRemoteDataSource(this._dio);

  static const int pageSize = 20;

  final Dio _dio;

  Future<AttendanceSummary> getSummary(AttendanceFilter filter) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.monthlySummary,
      queryParameters: _params(filter, includeStatus: false),
    );
    return _parse(response, AttendanceSummaryModel.fromJson);
  }

  Future<HistoryPage> getHistory({
    required int page,
    required AttendanceFilter filter,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.attendanceHistory,
      queryParameters: {
        'page': page,
        'per_page': pageSize,
        ..._params(filter, includeStatus: true),
      },
    );
    return _parse(response, HistoryPageModel.fromJson);
  }

  static Map<String, dynamic> _params(
    AttendanceFilter filter, {
    required bool includeStatus,
  }) {
    return {
      if (filter.from != null) 'from': _date(filter.from!),
      if (filter.to != null) 'to': _date(filter.to!),
      if (filter.moduleId != null) 'module_id': filter.moduleId,
      if (includeStatus && filter.status != null)
        'status': AttendanceStatusMapper.toApi(filter.status!),
    };
  }

  static String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}
```

### epae-movil\lib\features\dashboard\data\models\attendance_summary_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/attendance_counts.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/module_summary.dart';

abstract final class AttendanceSummaryModel {
  static AttendanceSummary fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final modules = (data['modules'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (m) => ModuleSummary(
            id: m['module_id'].toString(),
            name: m['module_name'] as String,
            counts: _counts(m),
          ),
        )
        .toList();

    return AttendanceSummary(
      counts: _counts(data),
      modules: modules,
      period: data['period'] as String?,
    );
  }

  static AttendanceCounts _counts(Map<String, dynamic> data) {
    return AttendanceCounts(
      onTimeCount: (data['on_time'] as num?)?.toInt() ?? 0,
      lateCount: (data['late'] as num?)?.toInt() ?? 0,
      absentCount: (data['absent'] as num?)?.toInt() ?? 0,
    );
  }
}
```

### epae-movil\lib\features\dashboard\data\models\history_page_model.dart
```dart
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../../justification/data/models/justification_status_mapper.dart';
import '../../domain/entities/history_item.dart';
import '../../domain/entities/history_page.dart';


abstract final class HistoryPageModel {
  static HistoryPage fromJson(Map<String, dynamic> json) {
    final items = (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_item)
        .toList();

    final meta = json['meta'] is Map<String, dynamic>
        ? json['meta'] as Map<String, dynamic>
        : json;
    final current = (meta['current_page'] as num?)?.toInt() ?? 1;
    final last = (meta['last_page'] as num?)?.toInt() ?? current;

    return HistoryPage(items: items, page: current, hasMore: current < last);
  }

  static HistoryItem _item(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'].toString(),
      moduleName: json['module_name'] as String? ?? 'â€”',
      status: AttendanceStatusMapper.fromApi(json['status'] as String?),
      sessionDate: DateTime.parse(json['session_date'] as String),
      markedAt: DateTime.tryParse(json['marked_at'] as String? ?? '')?.toLocal(),
      syncStatus: SyncStatusMapper.fromApi(json['sync_status'] as String?),
            justification: JustificationStatusMapper.fromApi(
        json['justification_status'] as String?,
      ),
    );
  }
}
```

### epae-movil\lib\features\dashboard\domain\entities\attendance_alert.dart
```dart
import 'package:equatable/equatable.dart';

enum AlertLevel { warning, critical }

class AttendanceAlert extends Equatable {
  const AttendanceAlert({
    required this.level,
    required this.overallRate,
    this.modules = const [],
  });

  final AlertLevel level;
  final double overallRate;

  /// MÃ³dulos que originan la alerta.
  final List<String> modules;

  @override
  List<Object?> get props => [level, overallRate, modules];
}
```

### epae-movil\lib\features\dashboard\domain\entities\attendance_counts.dart
```dart
import 'package:equatable/equatable.dart';

class AttendanceCounts extends Equatable {
  const AttendanceCounts({
    required this.onTimeCount,
    required this.lateCount,
    required this.absentCount,
  });

  const AttendanceCounts.zero()
      : this(onTimeCount: 0, lateCount: 0, absentCount: 0);

  final int onTimeCount;
  final int lateCount;
  final int absentCount;

  int get total => onTimeCount + lateCount + absentCount;

  /// % de asistencia (puntual + tardanza) sobre el total, de 0 a 100.
  double get attendanceRate =>
      total == 0 ? 0 : (onTimeCount + lateCount) * 100 / total;

  /// % de puntualidad sobre el total, de 0 a 100.
  double get punctualityRate => total == 0 ? 0 : onTimeCount * 100 / total;

  @override
  List<Object?> get props => [onTimeCount, lateCount, absentCount];
}  
```

### epae-movil\lib\features\dashboard\domain\entities\attendance_filter.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';

class AttendanceFilter extends Equatable {
  const AttendanceFilter({this.from, this.to, this.moduleId, this.status});

  final DateTime? from;
  final DateTime? to;
  final String? moduleId;
  final AttendanceStatus? status;

  bool get hasRange => from != null && to != null;
  bool get isEmpty =>
      from == null && to == null && moduleId == null && status == null;

  /// El resumen se calcula sin el filtro de estado.
  AttendanceFilter withoutStatus() =>
      AttendanceFilter(from: from, to: to, moduleId: moduleId);

  @override
  List<Object?> get props => [from, to, moduleId, status];
}
```

### epae-movil\lib\features\dashboard\domain\entities\attendance_summary.dart
```dart
import 'package:equatable/equatable.dart';

import 'attendance_counts.dart';
import 'module_summary.dart';

class AttendanceSummary extends Equatable {
  const AttendanceSummary({
    required this.counts,
    this.modules = const [],
    this.period,
  });

  final AttendanceCounts counts;
  final List<ModuleSummary> modules;
  final String? period;

  @override
  List<Object?> get props => [counts, modules, period];
}
```

### epae-movil\lib\features\dashboard\domain\entities\history_item.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../attendance/domain/entities/sync_status.dart';
import '../../../justification/domain/entities/justification_status.dart';

class HistoryItem extends Equatable {
  const HistoryItem({
    required this.id,
    required this.moduleName,
    required this.status,
    required this.sessionDate,
    required this.syncStatus,
    this.markedAt,
    this.justification,
  });

  final String id;
  final String moduleName;
  final AttendanceStatus status;
  final DateTime sessionDate;
  final DateTime? markedAt;
  final SyncStatus syncStatus;

  /// `null` = sin justificaciÃ³n enviada.
  final JustificationStatus? justification;

  bool get canJustify =>
      status != AttendanceStatus.onTime && justification == null;

  @override
  List<Object?> get props =>
      [id, moduleName, status, sessionDate, markedAt, syncStatus, justification];
}
```

### epae-movil\lib\features\dashboard\domain\entities\history_page.dart
```dart
import 'package:equatable/equatable.dart';

import 'history_item.dart';

class HistoryPage extends Equatable {
  const HistoryPage({
    required this.items,
    required this.page,
    required this.hasMore,
  });

  final List<HistoryItem> items;
  final int page;
  final bool hasMore;

  @override
  List<Object?> get props => [items, page, hasMore];
}
```

### epae-movil\lib\features\dashboard\domain\entities\module_summary.dart
```dart
import 'package:equatable/equatable.dart';

import 'attendance_counts.dart';

class ModuleSummary extends Equatable {
  const ModuleSummary({
    required this.id,
    required this.name,
    required this.counts,
  });

  final String id;
  final String name;
  final AttendanceCounts counts;

  @override
  List<Object?> get props => [id, name, counts];
}
```

### epae-movil\lib\features\justification\data\datasources\justification_remote_datasource.dart
```dart
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/justification.dart';
import '../models/justification_model.dart';

class JustificationRemoteDataSource {
  const JustificationRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Justification> create({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  }) async {
    final form = FormData.fromMap({
      'attendance_id': attendanceId,
      'reason': reason,
      if (attachmentPath != null)
        'attachment': await MultipartFile.fromFile(
          attachmentPath,
          filename: _safeName(attachmentPath),
        ),
    });

    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.justifications,
      data: form,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        sendTimeout: AppConfig.uploadTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
      ),
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return JustificationModel.fromJson(body);
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }

  /// Nombre regenerado: no expone rutas ni nombres locales del equipo.
  static String _safeName(String path) {
    final extension = path.split('.').last.toLowerCase();
    return 'certificado_${DateTime.now().millisecondsSinceEpoch}.$extension';
  }
}
```

### epae-movil\lib\features\justification\data\datasources\justification_review_remote_datasource.dart
```dart
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import '../../domain/entities/review_decision.dart';
import '../models/justification_review_model.dart';

class JustificationReviewRemoteDataSource {
  const JustificationReviewRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<JustificationReview>> getInbox(JustificationStatus status) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.justifications,
      queryParameters: {
        'status': switch (status) {
          JustificationStatus.pending => 'PENDING',
          JustificationStatus.approved => 'APPROVED',
          JustificationStatus.rejected => 'REJECTED',
        },
        'per_page': 100,
      },
    );
    return _parse(response, JustificationReviewModel.listFromJson);
  }

  Future<JustificationReview> review({
    required String id,
    required ReviewDecision decision,
    String? comment,
  }) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      ApiEndpoints.justificationById(id),
      data: {
        'decision': decision == ReviewDecision.approve ? 'APPROVED' : 'REJECTED',
        if (comment != null) 'comment': comment,
      },
    );
    return _parse(response, JustificationReviewModel.fromJson);
  }

  Future<Uint8List> fetchAttachment(String id) async {
    final response = await _dio.get<List<int>>(
      ApiEndpoints.justificationAttachment(id),
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: AppConfig.uploadTimeout,
      ),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const ServerException('El adjunto no estÃ¡ disponible.');
    }
    if (bytes.length > AppConfig.maxAttachmentBytes * 2) {
      throw const ServerException('El adjunto excede el tamaÃ±o permitido.');
    }
    return Uint8List.fromList(bytes);
  }

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}
```

### epae-movil\lib\features\justification\data\models\justification_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/justification.dart';
import '../../domain/entities/justification_status.dart';
import 'justification_status_mapper.dart';

abstract final class JustificationModel {
  static Justification fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    return Justification(
      id: data['id'].toString(),
      attendanceId: data['attendance_id'].toString(),
      status: JustificationStatusMapper.fromApi(data['status'] as String?) ??
          JustificationStatus.pending,
      reason: data['reason'] as String? ?? '',
      createdAt:
          DateTime.tryParse(data['created_at'] as String? ?? '')?.toLocal() ??
              DateTime.now(),
    );
  }
}
```

### epae-movil\lib\features\justification\data\models\justification_review_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import 'justification_status_mapper.dart';

abstract final class JustificationReviewModel {
  static JustificationReview fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final student = data['student'] as Map<String, dynamic>? ?? const {};

    return JustificationReview(
      id: data['id'].toString(),
      studentName: student['full_name'] as String? ?? 'â€”',
      studentDni: student['dni']?.toString() ?? 'â€”',
      moduleName: data['module_name'] as String? ?? 'â€”',
      sessionDate: DateTime.parse(data['session_date'] as String),
      attendanceStatus:
          AttendanceStatusMapper.fromApi(data['attendance_status'] as String?),
      reason: data['reason'] as String? ?? '',
      submittedAt: DateTime.parse(data['created_at'] as String).toLocal(),
      status: JustificationStatusMapper.fromApi(data['status'] as String?) ??
          JustificationStatus.pending,
      hasAttachment: data['has_attachment'] == true,
      reviewComment: data['review_comment'] as String?,
      reviewedAt:
          DateTime.tryParse(data['reviewed_at'] as String? ?? '')?.toLocal(),
    );
  }

  static List<JustificationReview> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }
}
```

### epae-movil\lib\features\justification\data\models\justification_status_mapper.dart
```dart
import '../../domain/entities/justification_status.dart';

abstract final class JustificationStatusMapper {
  /// `null` si el valor es nulo o desconocido.
  static JustificationStatus? fromApi(String? value) =>
      switch (value?.toUpperCase()) {
        'PENDING' => JustificationStatus.pending,
        'APPROVED' => JustificationStatus.approved,
        'REJECTED' => JustificationStatus.rejected,
        _ => null,
      };
}
```

### epae-movil\lib\features\justification\domain\entities\justification.dart
```dart
import 'package:equatable/equatable.dart';

import 'justification_status.dart';

class Justification extends Equatable {
  const Justification({
    required this.id,
    required this.attendanceId,
    required this.status,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String attendanceId;
  final JustificationStatus status;
  final String reason;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, attendanceId, status, reason, createdAt];
}
```

### epae-movil\lib\features\justification\domain\entities\justification_review.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'justification_status.dart';

class JustificationReview extends Equatable {
  const JustificationReview({
    required this.id,
    required this.studentName,
    required this.studentDni,
    required this.moduleName,
    required this.sessionDate,
    required this.attendanceStatus,
    required this.reason,
    required this.submittedAt,
    required this.status,
    required this.hasAttachment,
    this.reviewComment,
    this.reviewedAt,
  });

  final String id;
  final String studentName;
  final String studentDni;
  final String moduleName;
  final DateTime sessionDate;
  final AttendanceStatus attendanceStatus;
  final String reason;
  final DateTime submittedAt;
  final JustificationStatus status;
  final bool hasAttachment;
  final String? reviewComment;
  final DateTime? reviewedAt;

  bool get isPending => status == JustificationStatus.pending;

  @override
  List<Object?> get props => [
        id,
        studentName,
        studentDni,
        moduleName,
        sessionDate,
        attendanceStatus,
        reason,
        submittedAt,
        status,
        hasAttachment,
        reviewComment,
        reviewedAt,
      ];
}
```

### epae-movil\lib\features\justification\domain\entities\justification_status.dart
```dart
enum JustificationStatus { pending, approved, rejected }
```

### epae-movil\lib\features\justification\domain\entities\review_decision.dart
```dart
enum ReviewDecision { approve, reject }
```

### epae-movil\lib\features\profile\data\datasources\profile_remote_datasource.dart
```dart
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/user_profile.dart';
import '../models/user_profile_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._dio);

  final Dio _dio;

  Future<UserProfile> getProfile() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.profile);

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return UserProfileModel.fromJson(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }

  Future<Uint8List> fetchPhoto() async {
    final response = await _dio.get<List<int>>(
      ApiEndpoints.profilePhoto,
      options: Options(responseType: ResponseType.bytes),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const ServerException('La foto no estÃ¡ disponible.');
    }
    if (bytes.length > AppConfig.maxProfilePhotoBytes * 2) {
      throw const ServerException('La foto excede el tamaÃ±o permitido.');
    }
    return Uint8List.fromList(bytes);
  }

  Future<void> uploadPhoto(String path) async {
    final extension = path.split('.').last.toLowerCase();
    final form = FormData.fromMap({
      'photo': await MultipartFile.fromFile(
        path,
        filename: 'perfil_${DateTime.now().millisecondsSinceEpoch}.$extension',
      ),
    });

    await _dio.post<dynamic>(
      ApiEndpoints.profilePhoto,
      data: form,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        sendTimeout: AppConfig.uploadTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
      ),
    );
  }

  Future<void> removePhoto() async {
    await _dio.delete<dynamic>(ApiEndpoints.profilePhoto);
  }
}
```

### epae-movil\lib\features\profile\data\models\user_profile_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../../../core/router/session_state.dart';
import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/module_info.dart';
import '../../domain/entities/profile_details.dart';
import '../../domain/entities/user_profile.dart';

abstract final class UserProfileModel {
  static UserProfile fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final role = UserModel.parseRole(data['role']);

    return UserProfile(
      id: data['id'].toString(),
      dni: data['dni'].toString(),
      fullName: (data['full_name'] ?? data['name'] ?? 'â€”').toString(),
      role: role,
      email: data['email'] as String?,
      phone: data['phone'] as String?,
      birthDate: _date(data['birth_date']),
      address: data['address'] as String?,
      hasPhoto: data['has_photo'] == true,
      details: role == UserRole.teacher
          ? _teacher(data['teacher'] as Map<String, dynamic>? ?? const {})
          : _student(data['student'] as Map<String, dynamic>? ?? const {}),
    );
  }

  static StudentDetails _student(Map<String, dynamic> data) {
    return StudentDetails(
      modules: _modules(data['modules']),
      studentCode: data['student_code'] as String?,
      program: data['program'] as String?,
      cycle: data['cycle'] as String?,
      enrollmentStatus: switch ((data['enrollment_status'] as String?)?.toUpperCase()) {
        'ACTIVE' => EnrollmentStatus.active,
        'SUSPENDED' => EnrollmentStatus.suspended,
        'GRADUATED' => EnrollmentStatus.graduated,
        _ => null,
      },
      enrolledSince: _date(data['enrolled_since']),
    );
  }

  static TeacherDetails _teacher(Map<String, dynamic> data) {
    return TeacherDetails(
      modules: _modules(data['modules']),
      employeeCode: data['employee_code'] as String?,
      specialty: data['specialty'] as String?,
      position: data['position'] as String?,
      hiredSince: _date(data['hired_since']),
    );
  }

  static List<ModuleInfo> _modules(Object? raw) {
    return (raw as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (m) => ModuleInfo(
            id: (m['module_id'] ?? m['id']).toString(),
            name: (m['module_name'] ?? m['name'] ?? 'â€”').toString(),
            classroom: m['classroom'] as String?,
            schedule: m['schedule'] as String?,
            teacherName: m['teacher_name'] as String?,
            studentCount: (m['student_count'] as num?)?.toInt(),
          ),
        )
        .toList();
  }

  static DateTime? _date(Object? raw) =>
      raw is String ? DateTime.tryParse(raw) : null;
}
```

### epae-movil\lib\features\profile\domain\entities\module_info.dart
```dart
import 'package:equatable/equatable.dart';

class ModuleInfo extends Equatable {
  const ModuleInfo({
    required this.id,
    required this.name,
    this.classroom,
    this.schedule,
    this.teacherName,
    this.studentCount,
  });

  final String id;
  final String name;
  final String? classroom;
  final String? schedule;
  final String? teacherName;
  final int? studentCount;

  @override
  List<Object?> get props =>
      [id, name, classroom, schedule, teacherName, studentCount];
}
```

### epae-movil\lib\features\profile\domain\entities\profile_details.dart
```dart
import 'package:equatable/equatable.dart';

import 'module_info.dart';

enum EnrollmentStatus { active, suspended, graduated }

sealed class ProfileDetails extends Equatable {
  const ProfileDetails({this.modules = const []});

  final List<ModuleInfo> modules;
}

final class StudentDetails extends ProfileDetails {
  const StudentDetails({
    super.modules,
    this.studentCode,
    this.program,
    this.cycle,
    this.enrollmentStatus,
    this.enrolledSince,
  });

  final String? studentCode;
  final String? program;
  final String? cycle;
  final EnrollmentStatus? enrollmentStatus;
  final DateTime? enrolledSince;

  @override
  List<Object?> get props =>
      [modules, studentCode, program, cycle, enrollmentStatus, enrolledSince];
}

final class TeacherDetails extends ProfileDetails {
  const TeacherDetails({
    super.modules,
    this.employeeCode,
    this.specialty,
    this.position,
    this.hiredSince,
  });

  final String? employeeCode;
  final String? specialty;
  final String? position;
  final DateTime? hiredSince;

  @override
  List<Object?> get props =>
      [modules, employeeCode, specialty, position, hiredSince];
}
```

### epae-movil\lib\features\profile\domain\entities\user_profile.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../../core/router/session_state.dart';
import 'profile_details.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.dni,
    required this.fullName,
    required this.role,
    required this.details,
    this.email,
    this.phone,
    this.birthDate,
    this.address,
    this.hasPhoto = false,
  });

  final String id;
  final String dni;
  final String fullName;
  final UserRole role;
  final String? email;
  final String? phone;
  final DateTime? birthDate;
  final String? address;
  final bool hasPhoto;
  final ProfileDetails details;

  @override
  List<Object?> get props => [
        id,
        dni,
        fullName,
        role,
        email,
        phone,
        birthDate,
        address,
        hasPhoto,
        details,
      ];
}
```

### epae-movil\lib\features\reports\data\datasources\report_remote_datasource.dart
```dart
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../justification/data/models/justification_review_model.dart';
import '../../domain/entities/justifications_report.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../models/teacher_report_models.dart';

class ReportRemoteDataSource {
  const ReportRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<ModuleOverview>> getTeacherModules({DateTime? month}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.teacherModulesReport,
      queryParameters: {if (month != null) 'month': _month(month)},
    );
    return _parse(response, ModuleOverviewModel.listFromJson);
  }

  Future<ModuleReport> getModuleReport(String moduleId, {DateTime? month}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.teacherModuleReport(moduleId),
      queryParameters: {if (month != null) 'month': _month(month)},
    );
    return _parse(response, ModuleReportModel.fromJson);
  }

  Future<JustificationsReport> getJustificationsReport({
    required DateTime from,
    required DateTime to,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.justificationsReport,
      queryParameters: {'from': _date(from), 'to': _date(to)},
    );

    final items = _parse(response, JustificationReviewModel.listFromJson);
    return JustificationsReport(from: from, to: to, items: items);
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
  static String _month(DateTime d) => '${d.year}-${_two(d.month)}';
  static String _date(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacÃ­a del servidor.');
    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}
```

### epae-movil\lib\features\reports\data\models\teacher_report_models.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../../dashboard/domain/entities/attendance_counts.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../../domain/entities/student_attendance_row.dart';

AttendanceCounts _counts(Map<String, dynamic> data) => AttendanceCounts(
      onTimeCount: (data['on_time'] as num?)?.toInt() ?? 0,
      lateCount: (data['late'] as num?)?.toInt() ?? 0,
      absentCount: (data['absent'] as num?)?.toInt() ?? 0,
    );

abstract final class ModuleOverviewModel {
  static ModuleOverview fromJson(Map<String, dynamic> json) {
    return ModuleOverview(
      id: json['module_id'].toString(),
      name: json['module_name'] as String? ?? 'â€”',
      sessionsHeld: (json['sessions_held'] as num?)?.toInt() ?? 0,
      studentCount: (json['student_count'] as num?)?.toInt() ?? 0,
      counts: _counts(json),
    );
  }

  static List<ModuleOverview> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }
}

abstract final class ModuleReportModel {
  static ModuleReport fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final students = (data['students'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (s) => StudentAttendanceRow(
            studentId: s['student_id'].toString(),
            fullName: s['full_name'] as String? ?? 'â€”',
            dni: s['dni'].toString(),
            counts: _counts(s),
          ),
        )
        .toList();

    return ModuleReport(
      module: ModuleOverviewModel.fromJson(data['module'] as Map<String, dynamic>),
      students: students,
    );
  }
}
```

### epae-movil\lib\features\reports\data\services\justifications_pdf_service.dart
```dart
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/utils/name_utils.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../justification/domain/entities/justification_status.dart';
import '../../domain/entities/justifications_report.dart';

class JustificationsPdfService {
  const JustificationsPdfService();

  static final PdfColor _brand = PdfColor.fromHex('#7A0C1E');

  Future<Uint8List> build({
    required JustificationsReport report,
    required String teacherName,
  }) async {
    final dateFormat = DateFormat('dd/MM/yyyy', 'es');
    final period =
        '${dateFormat.format(report.from)} al ${dateFormat.format(report.to)}';
    final generated = DateFormat('dd/MM/yyyy HH:mm', 'es').format(DateTime.now());

    final rows = report.items
        .map(
          (j) => [
            titleCaseName(j.studentName),
            j.studentDni,
            j.moduleName,
            dateFormat.format(j.sessionDate),
            j.attendanceStatus == AttendanceStatus.late ? 'Tardanza' : 'Falta',
            j.status == JustificationStatus.approved ? 'Aprobada' : 'Rechazada',
            j.reviewComment ?? '-',
          ],
        )
        .toList();

    final doc = pw.Document(
      title: 'Reporte de justificaciones',
      author: teacherName,
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(32),
        footer: (context) => pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            'Pagina ${context.pageNumber} de ${context.pagesCount}',
            style: const pw.TextStyle(fontSize: 9),
          ),
        ),
        build: (context) => [
          pw.Text(
            'CETPRO EPAE',
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: _brand,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Reporte de justificaciones de inasistencias',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          pw.Text('Docente: ${titleCaseName(teacherName)}'),
          pw.Text('Periodo: $period'),
          pw.Text('Generado: $generated'),
          pw.SizedBox(height: 10),
          pw.Text(
            'Total: ${report.items.length}    '
            'Aprobadas: ${report.approvedCount}    '
            'Rechazadas: ${report.rejectedCount}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Estudiante',
              'DNI',
              'Modulo',
              'Fecha',
              'Condicion',
              'Resolucion',
              'Observacion',
            ],
            data: rows,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: pw.BoxDecoration(color: _brand),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellPadding: const pw.EdgeInsets.all(5),
            oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: {
              0: const pw.FlexColumnWidth(3),
              1: const pw.FlexColumnWidth(1.4),
              2: const pw.FlexColumnWidth(3),
              3: const pw.FlexColumnWidth(1.4),
              4: const pw.FlexColumnWidth(1.4),
              5: const pw.FlexColumnWidth(1.5),
              6: const pw.FlexColumnWidth(4),
            },
          ),
          pw.SizedBox(height: 56),
          pw.Align(
            alignment: pw.Alignment.centerLeft,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(width: 220, height: 0.8, color: PdfColors.black),
                pw.SizedBox(height: 4),
                pw.Text('Firma del docente', style: const pw.TextStyle(fontSize: 9)),
              ],
            ),
          ),
        ],
      ),
    );

    return doc.save();
  }
}
```

### epae-movil\lib\features\reports\data\services\report_share_service.dart
```dart
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/justifications_report.dart';
import 'justifications_pdf_service.dart';

class ReportShareService {
  const ReportShareService(this._pdf);

  static const String _prefix = 'reporte_justificaciones_';

  final JustificationsPdfService _pdf;

  Future<void> shareJustificationsReport({
    required JustificationsReport report,
    required String teacherName,
  }) async {
    final bytes = await _pdf.build(report: report, teacherName: teacherName);

    final dir = await getTemporaryDirectory();
    await _cleanupPrevious(dir);

    final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
    final file = File('${dir.path}/$_prefix$stamp.pdf');
    await file.writeAsBytes(bytes, flush: true);

    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'application/pdf')],
      subject: 'Reporte de justificaciones - CETPRO EPAE',
    );
  }

  Future<void> _cleanupPrevious(Directory dir) async {
    try {
      await for (final entity in dir.list()) {
        if (entity is File && entity.uri.pathSegments.last.startsWith(_prefix)) {
          await entity.delete();
        }
      }
    } catch (_) {
      // La limpieza es de mejor esfuerzo.
    }
  }
}
```

### epae-movil\lib\features\reports\domain\entities\justifications_report.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../justification/domain/entities/justification_review.dart';
import '../../../justification/domain/entities/justification_status.dart';

class JustificationsReport extends Equatable {
  const JustificationsReport({
    required this.from,
    required this.to,
    required this.items,
  });

  final DateTime from;
  final DateTime to;
  final List<JustificationReview> items;

  int get approvedCount =>
      items.where((j) => j.status == JustificationStatus.approved).length;
  int get rejectedCount =>
      items.where((j) => j.status == JustificationStatus.rejected).length;

  @override
  List<Object?> get props => [from, to, items];
}

```

### epae-movil\lib\features\reports\domain\entities\module_overview.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../dashboard/domain/entities/attendance_counts.dart';

class ModuleOverview extends Equatable {
  const ModuleOverview({
    required this.id,
    required this.name,
    required this.sessionsHeld,
    required this.studentCount,
    required this.counts,
  });

  final String id;
  final String name;
  final int sessionsHeld;
  final int studentCount;
  final AttendanceCounts counts;

  @override
  List<Object?> get props => [id, name, sessionsHeld, studentCount, counts];
}
```

### epae-movil\lib\features\reports\domain\entities\module_report.dart
```dart
import 'package:equatable/equatable.dart';

import 'module_overview.dart';
import 'student_attendance_row.dart';

class ModuleReport extends Equatable {
  const ModuleReport({required this.module, required this.students});

  final ModuleOverview module;
  final List<StudentAttendanceRow> students;

  @override
  List<Object?> get props => [module, students];
}
```

### epae-movil\lib\features\reports\domain\entities\student_attendance_row.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../dashboard/domain/entities/attendance_counts.dart';

class StudentAttendanceRow extends Equatable {
  const StudentAttendanceRow({
    required this.studentId,
    required this.fullName,
    required this.dni,
    required this.counts,
  });

  final String studentId;
  final String fullName;
  final String dni;
  final AttendanceCounts counts;

  bool isAtRisk({required double minRate, required int minSessions}) =>
      counts.total >= minSessions && counts.attendanceRate < minRate;

  @override
  List<Object?> get props => [studentId, fullName, dni, counts];
}
```

### epae-movil\lib\features\sessions\data\datasources\session_remote_datasource.dart
```dart

import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/class_session.dart';
import '../../domain/entities/qr_token.dart';
import '../models/class_session_model.dart';
import '../models/qr_token_model.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/session_attendance.dart';
import '../../domain/entities/session_attendee.dart';
import '../models/session_attendance_model.dart';
import '../models/session_attendee_model.dart';

class SessionRemoteDataSource {
  const SessionRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<ClassSession>> getTodaySessions() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sessions,
      queryParameters: {'scope': 'today'},
    );

    return _parse(response, ClassSessionModel.listFromJson);
  }

  Future<SessionAttendance> getSessionAttendance(
    String sessionId,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sessionAttendance(sessionId),
    );

    return _parse(response, SessionAttendanceModel.fromJson);
  }

  Future<SessionAttendee> adjustAttendance({
    required String sessionId,
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  }) async {
    final response = await _dio.put<Map<String, dynamic>>(
      ApiEndpoints.sessionAttendanceStudent(sessionId, studentId),
      data: {
        'status': AttendanceStatusMapper.toApi(status),
        'reason': reason,
      },
    );

    return _parse(response, SessionAttendeeModel.fromJson);
  }

  Future<ClassSession> openSession(String id) async {
    final response =
        await _dio.post<Map<String, dynamic>>(ApiEndpoints.sessionOpen(id));

    return _parse(response, ClassSessionModel.fromJson);
  }

  Future<ClassSession> closeSession(String id) async {
    final response =
        await _dio.post<Map<String, dynamic>>(ApiEndpoints.sessionClose(id));

    return _parse(response, ClassSessionModel.fromJson);
  }

  Future<QrToken> fetchQrToken(String sessionId) async {
    final response = await _dio
        .get<Map<String, dynamic>>(ApiEndpoints.sessionQrToken(sessionId));

    return _parse(response, QrTokenModel.fromJson);
  }

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;

    if (body == null) {
      throw const ServerException('Respuesta vacÃ­a del servidor.');
    }

    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta invÃ¡lida del servidor.');
    }
  }
}

```

### epae-movil\lib\features\sessions\data\models\class_session_model.dart
```dart
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/class_session.dart';
import '../../domain/entities/session_status.dart';

abstract final class ClassSessionModel {
  static ClassSession fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    return _fromMap(data);
  }

  static List<ClassSession> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_fromMap)
        .toList();
  }

  static ClassSession _fromMap(Map<String, dynamic> map) {
    return ClassSession(
      id: map['id'].toString(),
      moduleName: map['module_name'] as String? ?? 'â€”',
      classroom: map['classroom'] as String?,
      startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
      endsAt: DateTime.parse(map['ends_at'] as String).toLocal(),
      status: switch ((map['status'] as String?)?.toUpperCase()) {
        'SCHEDULED' => SessionStatus.scheduled,
        'OPEN' => SessionStatus.open,
        'CLOSED' => SessionStatus.closed,
        _ => throw const ServerException('Estado de sesiÃ³n desconocido.'),
      },
    );
  }
}
```

### epae-movil\lib\features\sessions\data\models\qr_token_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/qr_token.dart';

abstract final class QrTokenModel {
  static QrToken fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final ttlSeconds = (data['ttl_seconds'] as num?)?.toInt();
    final Duration validFor;
    if (ttlSeconds != null) {
      validFor = Duration(seconds: ttlSeconds);
    } else {
      final expiresAt = DateTime.parse(data['expires_at'] as String);
      final serverTime = DateTime.parse(data['server_time'] as String);
      validFor = expiresAt.difference(serverTime);
    }

    return QrToken(
      value: data['token'] as String,
      manualCode: data['manual_code'] as String?,
      validFor: Duration(
        milliseconds: validFor.inMilliseconds.clamp(1000, 120000).toInt(),
      ),
    );
  }
}
```

### epae-movil\lib\features\sessions\data\models\session_attendance_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/session_attendance.dart';
import 'class_session_model.dart';
import 'session_attendee_model.dart';

abstract final class SessionAttendanceModel {
  static SessionAttendance fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final attendees = (data['attendees'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(SessionAttendeeModel.fromJson)
        .toList();

    return SessionAttendance(
      session: ClassSessionModel.fromJson(data['session'] as Map<String, dynamic>),
      attendees: attendees,
    );
  }
}
```

### epae-movil\lib\features\sessions\data\models\session_attendee_model.dart
```dart
import '../../../../core/network/json_utils.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/attendance_origin.dart';
import '../../domain/entities/session_attendee.dart';

abstract final class SessionAttendeeModel {
  static SessionAttendee fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final rawStatus = data['status'] as String?;

    return SessionAttendee(
      studentId: data['student_id'].toString(),
      fullName: data['full_name'] as String? ?? 'â€”',
      dni: data['dni'].toString(),
      status:
          rawStatus == null ? null : AttendanceStatusMapper.fromApi(rawStatus),
      markedAt: DateTime.tryParse(data['marked_at'] as String? ?? '')?.toLocal(),
      origin: switch ((data['source'] as String?)?.toUpperCase()) {
        'QR' => AttendanceOrigin.qr,
        'MANUAL' => AttendanceOrigin.manual,
        'TEACHER' => AttendanceOrigin.teacher,
        _ => null,
      },
    );
  }
}
```

### epae-movil\lib\features\sessions\domain\entities\attendance_origin.dart
```dart
enum AttendanceOrigin { qr, manual, teacher }
```

### epae-movil\lib\features\sessions\domain\entities\class_session.dart
```dart
import 'package:equatable/equatable.dart';

import 'session_status.dart';

class ClassSession extends Equatable {
  const ClassSession({
    required this.id,
    required this.moduleName,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    this.classroom,
  });

  final String id;
  final String moduleName;
  final String? classroom;
  final DateTime startsAt;
  final DateTime endsAt;
  final SessionStatus status;

  @override
  List<Object?> get props =>
      [id, moduleName, classroom, startsAt, endsAt, status];
}
```

### epae-movil\lib\features\sessions\domain\entities\qr_token.dart
```dart
import 'package:equatable/equatable.dart';

class QrToken extends Equatable {
  const QrToken({
    required this.value,
    required this.validFor,
    this.manualCode,
  });

  final String value;
  final String? manualCode;
  final Duration validFor;

  @override
  List<Object?> get props => [value, manualCode, validFor];
}
```

### epae-movil\lib\features\sessions\domain\entities\session_attendance.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'class_session.dart';
import 'session_attendee.dart';

class SessionAttendance extends Equatable {
  const SessionAttendance({required this.session, required this.attendees});

  final ClassSession session;
  final List<SessionAttendee> attendees;

  int _count(AttendanceStatus status) =>
      attendees.where((a) => a.status == status).length;

  int get total => attendees.length;
  int get onTimeCount => _count(AttendanceStatus.onTime);
  int get lateCount => _count(AttendanceStatus.late);
  int get absentCount => _count(AttendanceStatus.absent);
  int get notMarkedCount => attendees.where((a) => !a.hasMarked).length;
  int get markedCount => total - notMarkedCount;

  @override
  List<Object?> get props => [session, attendees];
}
```

### epae-movil\lib\features\sessions\domain\entities\session_attendee.dart
```dart
import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'attendance_origin.dart';

class SessionAttendee extends Equatable {
  const SessionAttendee({
    required this.studentId,
    required this.fullName,
    required this.dni,
    this.status,
    this.markedAt,
    this.origin,
  });

  final String studentId;
  final String fullName;
  final String dni;
  final AttendanceStatus? status;
  final DateTime? markedAt;
  final AttendanceOrigin? origin;

  bool get hasMarked => status != null;

  @override
  List<Object?> get props =>
      [studentId, fullName, dni, status, markedAt, origin];
}
```

### epae-movil\lib\features\sessions\domain\entities\session_status.dart
```dart
enum SessionStatus { scheduled, open, closed }
```

---
# PARTE 2: BACKEND LARAVEL (epae-api)

## 2.1 Estructura de epae-api (excluyendo vendor y node_modules)
```text
epae-api\.editorconfig
epae-api\.env
epae-api\.env.example
epae-api\.gitattributes
epae-api\.gitignore
epae-api\artisan
epae-api\composer.json
epae-api\composer.lock
epae-api\docker-compose.yml
epae-api\package.json
epae-api\phpunit.xml
epae-api\README.md
epae-api\vite.config.js
epae-api\app\Http\Controllers\Controller.php
epae-api\app\Models\User.php
epae-api\app\Providers\AppServiceProvider.php
epae-api\bootstrap\app.php
epae-api\bootstrap\providers.php
epae-api\bootstrap\cache\.gitignore
epae-api\bootstrap\cache\packages.php
epae-api\bootstrap\cache\services.php
epae-api\config\app.php
epae-api\config\auth.php
epae-api\config\cache.php
epae-api\config\database.php
epae-api\config\filesystems.php
epae-api\config\logging.php
epae-api\config\mail.php
epae-api\config\queue.php
epae-api\config\sanctum.php
epae-api\config\services.php
epae-api\config\session.php
epae-api\database\.gitignore
epae-api\database\database.sqlite
epae-api\database\factories\UserFactory.php
epae-api\database\migrations\0001_01_01_000000_create_users_table.php
epae-api\database\migrations\0001_01_01_000001_create_cache_table.php
epae-api\database\migrations\0001_01_01_000002_create_jobs_table.php
epae-api\database\migrations\2026_12_07_201458_create_personal_access_tokens_table.php
epae-api\database\seeders\DatabaseSeeder.php
epae-api\public\.htaccess
epae-api\public\favicon.ico
epae-api\public\index.php
epae-api\public\robots.txt
epae-api\resources\css\app.css
epae-api\resources\js\app.js
epae-api\resources\js\bootstrap.js
epae-api\resources\views\welcome.blade.php
epae-api\routes\api.php
epae-api\routes\console.php
epae-api\routes\web.php
epae-api\storage\app\.gitignore
epae-api\storage\app\private\.gitignore
epae-api\storage\app\public\.gitignore
epae-api\tests\TestCase.php
epae-api\tests\Feature\ExampleTest.php
epae-api\tests\Unit\ExampleTest.php
```

## 2.2 Archivos clave del Backend

### epae-api\.env.example
```
APP_NAME=Laravel
APP_ENV=local
APP_KEY=
APP_DEBUG=true
APP_URL=http://localhost

APP_LOCALE=en
APP_FALLBACK_LOCALE=en
APP_FAKER_LOCALE=en_US

APP_MAINTENANCE_DRIVER=file
# APP_MAINTENANCE_STORE=database

# PHP_CLI_SERVER_WORKERS=4

BCRYPT_ROUNDS=12

LOG_CHANNEL=stack
LOG_STACK=single
LOG_DEPRECATIONS_CHANNEL=null
LOG_LEVEL=debug

DB_CONNECTION=sqlite
# DB_HOST=127.0.0.1
# DB_PORT=3306
# DB_DATABASE=laravel
# DB_USERNAME=root
# DB_PASSWORD=

SESSION_DRIVER=database
SESSION_LIFETIME=120
SESSION_ENCRYPT=false
SESSION_PATH=/
SESSION_DOMAIN=null

BROADCAST_CONNECTION=log
FILESYSTEM_DISK=local
QUEUE_CONNECTION=database

CACHE_STORE=database
# CACHE_PREFIX=

MEMCACHED_HOST=127.0.0.1

REDIS_CLIENT=phpredis
REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

MAIL_MAILER=log
MAIL_SCHEME=null
MAIL_HOST=127.0.0.1
MAIL_PORT=2525
MAIL_USERNAME=null
MAIL_PASSWORD=null
MAIL_FROM_ADDRESS="hello@example.com"
MAIL_FROM_NAME="${APP_NAME}"

AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=
AWS_USE_PATH_STYLE_ENDPOINT=false

VITE_APP_NAME="${APP_NAME}"

```

### epae-api\composer.json
```
{
    "$schema": "https://getcomposer.org/schema.json",
    "name": "laravel/laravel",
    "type": "project",
    "description": "The skeleton application for the Laravel framework.",
    "keywords": ["laravel", "framework"],
    "license": "MIT",
    "require": {
        "php": "^8.2",
        "laravel/framework": "^12.0",
        "laravel/sanctum": "^4.0",
        "laravel/tinker": "^2.10.1",
        "predis/predis": "^3.8"
    },
    "require-dev": {
        "fakerphp/faker": "^1.23",
        "larastan/larastan": "^3.16",
        "laravel/pail": "^1.2.2",
        "laravel/pint": "^1.24",
        "laravel/sail": "^1.41",
        "mockery/mockery": "^1.6",
        "nunomaduro/collision": "^8.6",
        "phpunit/phpunit": "^11.5.50"
    },
    "autoload": {
        "psr-4": {
            "App\\": "app/",
            "Database\\Factories\\": "database/factories/",
            "Database\\Seeders\\": "database/seeders/"
        }
    },
    "autoload-dev": {
        "psr-4": {
            "Tests\\": "tests/"
        }
    },
    "scripts": {
        "setup": [
            "composer install",
            "@php -r \"file_exists('.env') || copy('.env.example', '.env');\"",
            "@php artisan key:generate",
            "@php artisan migrate --force",
            "npm install",
            "npm run build"
        ],
        "dev": [
            "Composer\\Config::disableProcessTimeout",
            "npx concurrently -c \"#93c5fd,#c4b5fd,#fb7185,#fdba74\" \"php artisan serve\" \"php artisan queue:listen --tries=1 --timeout=0\" \"php artisan pail --timeout=0\" \"npm run dev\" --names=server,queue,logs,vite --kill-others"
        ],
        "test": [
            "@php artisan config:clear --ansi",
            "@php artisan test"
        ],
        "post-autoload-dump": [
            "Illuminate\\Foundation\\ComposerScripts::postAutoloadDump",
            "@php artisan package:discover --ansi"
        ],
        "post-update-cmd": [
            "@php artisan vendor:publish --tag=laravel-assets --ansi --force"
        ],
        "post-root-package-install": [
            "@php -r \"file_exists('.env') || copy('.env.example', '.env');\""
        ],
        "post-create-project-cmd": [
            "@php artisan key:generate --ansi",
            "@php -r \"file_exists('database/database.sqlite') || touch('database/database.sqlite');\"",
            "@php artisan migrate --graceful --ansi"
        ],
        "pre-package-uninstall": [
            "Illuminate\\Foundation\\ComposerScripts::prePackageUninstall"
        ]
    },
    "extra": {
        "laravel": {
            "dont-discover": []
        }
    },
    "config": {
        "optimize-autoloader": true,
        "preferred-install": "dist",
        "sort-packages": true,
        "allow-plugins": {
            "pestphp/pest-plugin": true,
            "php-http/discovery": true
        }
    },
    "minimum-stability": "stable",
    "prefer-stable": true
}

```

### epae-api\docker-compose.yml
```
services:
  db:
    image: postgres:17-alpine
    container_name: epae-db
    restart: unless-stopped
    environment:
      POSTGRES_DB: ${DB_DATABASE}
      POSTGRES_USER: ${DB_USERNAME}
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      TZ: UTC
      PGTZ: UTC
    ports:
      - "127.0.0.1:${DB_PORT:-5432}:5432"
    volumes:
      - epae_pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USERNAME} -d ${DB_DATABASE}"]
      interval: 10s
      timeout: 5s
      retries: 5

  redis:
    image: redis:7-alpine
    container_name: epae-redis
    restart: unless-stopped
    command: ["redis-server", "--requirepass", "${REDIS_PASSWORD}", "--appendonly", "yes"]
    ports:
      - "127.0.0.1:${REDIS_PORT:-6379}:6379"
    volumes:
      - epae_redisdata:/data
    healthcheck:
      test: ["CMD", "redis-cli", "-a", "${REDIS_PASSWORD}", "ping"]
      interval: 10s
      timeout: 5s
      retries: 5

volumes:
  epae_pgdata:
  epae_redisdata:
```

### epae-api\app\Http\Controllers\Controller.php
```
<?php

namespace App\Http\Controllers;

abstract class Controller
{
    //
}

```

### epae-api\app\Models\User.php
```
<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Database\Factories\UserFactory;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    /** @use HasFactory<UserFactory> */
    use HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }
}

```

### epae-api\database\migrations\0001_01_01_000000_create_users_table.php
```
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->timestamp('email_verified_at')->nullable();
            $table->string('password');
            $table->rememberToken();
            $table->timestamps();
        });

        Schema::create('password_reset_tokens', function (Blueprint $table) {
            $table->string('email')->primary();
            $table->string('token');
            $table->timestamp('created_at')->nullable();
        });

        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('users');
        Schema::dropIfExists('password_reset_tokens');
        Schema::dropIfExists('sessions');
    }
};

```

### epae-api\database\migrations\0001_01_01_000001_create_cache_table.php
```
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('cache', function (Blueprint $table) {
            $table->string('key')->primary();
            $table->mediumText('value');
            $table->integer('expiration')->index();
        });

        Schema::create('cache_locks', function (Blueprint $table) {
            $table->string('key')->primary();
            $table->string('owner');
            $table->integer('expiration')->index();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('cache');
        Schema::dropIfExists('cache_locks');
    }
};

```

### epae-api\database\migrations\0001_01_01_000002_create_jobs_table.php
```
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('jobs', function (Blueprint $table) {
            $table->id();
            $table->string('queue')->index();
            $table->longText('payload');
            $table->unsignedTinyInteger('attempts');
            $table->unsignedInteger('reserved_at')->nullable();
            $table->unsignedInteger('available_at');
            $table->unsignedInteger('created_at');
        });

        Schema::create('job_batches', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->string('name');
            $table->integer('total_jobs');
            $table->integer('pending_jobs');
            $table->integer('failed_jobs');
            $table->longText('failed_job_ids');
            $table->mediumText('options')->nullable();
            $table->integer('cancelled_at')->nullable();
            $table->integer('created_at');
            $table->integer('finished_at')->nullable();
        });

        Schema::create('failed_jobs', function (Blueprint $table) {
            $table->id();
            $table->string('uuid')->unique();
            $table->text('connection');
            $table->text('queue');
            $table->longText('payload');
            $table->longText('exception');
            $table->timestamp('failed_at')->useCurrent();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('jobs');
        Schema::dropIfExists('job_batches');
        Schema::dropIfExists('failed_jobs');
    }
};

```

### epae-api\database\migrations\2026_12_07_201458_create_personal_access_tokens_table.php
```
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('personal_access_tokens', function (Blueprint $table) {
            $table->id();
            $table->morphs('tokenable');
            $table->text('name');
            $table->string('token', 64)->unique();
            $table->text('abilities')->nullable();
            $table->timestamp('last_used_at')->nullable();
            $table->timestamp('expires_at')->nullable()->index();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('personal_access_tokens');
    }
};

```

### epae-api\routes\api.php
```
<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

```

### epae-api\routes\console.php
```
<?php

use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

```

### epae-api\routes\web.php
```
<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

```

