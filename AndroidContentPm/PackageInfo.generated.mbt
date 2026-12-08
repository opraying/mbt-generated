///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo>
/// java: android.content.pm.PackageInfo
pub struct PackageInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInfo with fn from_jobject(obj) {
  PackageInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInfo with fn static_class_name() {
  Some(b"android/content/pm/PackageInfo")
}

///|
pub impl Eq for PackageInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInfo with Eq::{equal, not_equal}

///|
pub extend PackageInfo with Hash::{hash_combine, hash}

///|
pub extend PackageInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInfo with fn to_repr(self) {
  @debug.Repr::opaque_("PackageInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PackageInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInfo {
  fn as_package_info(Self) -> PackageInfo
}

///|
pub impl IsPackageInfo for PackageInfo with fn as_package_info(self) {
  self
}

///|
pub extend PackageInfo with IsPackageInfo::{as_package_info}

///|
pub impl @AndroidOs.IsParcelable for PackageInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PackageInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInfo with @JavaLang.IsObject::{as_object}

///|
let f_package_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#CREATOR>
pub fn PackageInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_package_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#INSTALL_LOCATION_AUTO>
pub const PackageInfo_INSTALL_LOCATION_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#INSTALL_LOCATION_INTERNAL_ONLY>
pub const PackageInfo_INSTALL_LOCATION_INTERNAL_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#INSTALL_LOCATION_PREFER_EXTERNAL>
pub const PackageInfo_INSTALL_LOCATION_PREFER_EXTERNAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#REQUESTED_PERMISSION_GRANTED>
pub const PackageInfo_REQUESTED_PERMISSION_GRANTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#REQUESTED_PERMISSION_IMPLICIT>
pub const PackageInfo_REQUESTED_PERMISSION_IMPLICIT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#REQUESTED_PERMISSION_NEVER_FOR_LOCATION>
pub const PackageInfo_REQUESTED_PERMISSION_NEVER_FOR_LOCATION : Int32 = 65536

///|
let f_package_info__activities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"activities", b"[Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#activities>
pub fn PackageInfo::get_activities(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[ActivityInfo]? {
  match f_package_info__activities.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_activities(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[ActivityInfo]?,
) -> Unit {
  f_package_info__activities.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__application_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"applicationInfo", b"Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#applicationInfo>
pub fn PackageInfo::get_application_info(
  self : PackageInfo,
) -> ApplicationInfo? {
  match f_package_info__application_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ApplicationInfo::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_application_info(
  self : PackageInfo,
  value : ApplicationInfo?,
) -> Unit {
  f_package_info__application_info.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__attributions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"attributions", b"[Landroid/content/pm/Attribution;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#attributions>
pub fn PackageInfo::get_attributions(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[Attribution]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_package_info__attributions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::attributions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn PackageInfo::set_attributions(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[Attribution]?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_package_info__attributions.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__base_revision_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"baseRevisionCode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#baseRevisionCode>
pub fn PackageInfo::get_base_revision_code(self : PackageInfo) -> Int32 {
  f_package_info__base_revision_code.get_i32(self.0)
}

///|
pub fn PackageInfo::set_base_revision_code(
  self : PackageInfo,
  value : Int32,
) -> Unit {
  f_package_info__base_revision_code.set_i32(self.0, value)
}

///|
let f_package_info__config_preferences : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"configPreferences", b"[Landroid/content/pm/ConfigurationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#configPreferences>
pub fn PackageInfo::get_config_preferences(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[ConfigurationInfo]? {
  match f_package_info__config_preferences.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_config_preferences(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[ConfigurationInfo]?,
) -> Unit {
  f_package_info__config_preferences.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__feature_groups : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"featureGroups", b"[Landroid/content/pm/FeatureGroupInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#featureGroups>
pub fn PackageInfo::get_feature_groups(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[FeatureGroupInfo]? {
  match f_package_info__feature_groups.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_feature_groups(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[FeatureGroupInfo]?,
) -> Unit {
  f_package_info__feature_groups.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__first_install_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"firstInstallTime", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#firstInstallTime>
pub fn PackageInfo::get_first_install_time(self : PackageInfo) -> Int64 {
  f_package_info__first_install_time.get_i64(self.0)
}

///|
pub fn PackageInfo::set_first_install_time(
  self : PackageInfo,
  value : Int64,
) -> Unit {
  f_package_info__first_install_time.set_i64(self.0, value)
}

///|
let f_package_info__gids : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"gids", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#gids>
pub fn PackageInfo::get_gids(self : PackageInfo) -> @JniRuntime.JIntArray? {
  match f_package_info__gids.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_gids(
  self : PackageInfo,
  value : @JniRuntime.JIntArray?,
) -> Unit {
  f_package_info__gids.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__install_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"installLocation", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#installLocation>
pub fn PackageInfo::get_install_location(self : PackageInfo) -> Int32 {
  f_package_info__install_location.get_i32(self.0)
}

///|
pub fn PackageInfo::set_install_location(
  self : PackageInfo,
  value : Int32,
) -> Unit {
  f_package_info__install_location.set_i32(self.0, value)
}

///|
let f_package_info__instrumentation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"instrumentation", b"[Landroid/content/pm/InstrumentationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#instrumentation>
pub fn PackageInfo::get_instrumentation(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[InstrumentationInfo]? {
  match f_package_info__instrumentation.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_instrumentation(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[InstrumentationInfo]?,
) -> Unit {
  f_package_info__instrumentation.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__is_apex : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"isApex", b"Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#isApex>
pub fn PackageInfo::get_is_apex(
  self : PackageInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_package_info__is_apex.get_bool(self.0)
}

///|
pub fn PackageInfo::is_apex_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn PackageInfo::set_is_apex(
  self : PackageInfo,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_package_info__is_apex.set_bool(self.0, value)
}

///|
let f_package_info__last_update_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"lastUpdateTime", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#lastUpdateTime>
pub fn PackageInfo::get_last_update_time(self : PackageInfo) -> Int64 {
  f_package_info__last_update_time.get_i64(self.0)
}

///|
pub fn PackageInfo::set_last_update_time(
  self : PackageInfo,
  value : Int64,
) -> Unit {
  f_package_info__last_update_time.set_i64(self.0, value)
}

///|
let f_package_info__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"packageName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#packageName>
pub fn PackageInfo::get_package_name(self : PackageInfo) -> String {
  match f_package_info__package_name.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn PackageInfo::set_package_name(
  self : PackageInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_package_info__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_package_info__permissions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"permissions", b"[Landroid/content/pm/PermissionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#permissions>
pub fn PackageInfo::get_permissions(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[PermissionInfo]? {
  match f_package_info__permissions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_permissions(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[PermissionInfo]?,
) -> Unit {
  f_package_info__permissions.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__providers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"providers", b"[Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#providers>
pub fn PackageInfo::get_providers(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[ProviderInfo]? {
  match f_package_info__providers.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_providers(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[ProviderInfo]?,
) -> Unit {
  f_package_info__providers.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__receivers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"receivers", b"[Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#receivers>
pub fn PackageInfo::get_receivers(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[ActivityInfo]? {
  match f_package_info__receivers.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_receivers(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[ActivityInfo]?,
) -> Unit {
  f_package_info__receivers.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__req_features : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"reqFeatures", b"[Landroid/content/pm/FeatureInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#reqFeatures>
pub fn PackageInfo::get_req_features(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[FeatureInfo]? {
  match f_package_info__req_features.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_req_features(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[FeatureInfo]?,
) -> Unit {
  f_package_info__req_features.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__requested_permissions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"requestedPermissions", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#requestedPermissions>
pub fn PackageInfo::get_requested_permissions(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_package_info__requested_permissions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_requested_permissions(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  f_package_info__requested_permissions.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__requested_permissions_flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"requestedPermissionsFlags", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#requestedPermissionsFlags>
pub fn PackageInfo::get_requested_permissions_flags(
  self : PackageInfo,
) -> @JniRuntime.JIntArray? {
  match f_package_info__requested_permissions_flags.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_requested_permissions_flags(
  self : PackageInfo,
  value : @JniRuntime.JIntArray?,
) -> Unit {
  f_package_info__requested_permissions_flags.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__services : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"services", b"[Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#services>
pub fn PackageInfo::get_services(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[ServiceInfo]? {
  match f_package_info__services.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_services(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[ServiceInfo]?,
) -> Unit {
  f_package_info__services.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__shared_user_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"sharedUserId", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#sharedUserId>
pub fn PackageInfo::get_shared_user_id(self : PackageInfo) -> String? {
  match f_package_info__shared_user_id.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PackageInfo::set_shared_user_id(
  self : PackageInfo,
  value : String?,
) -> Unit {
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_package_info__shared_user_id.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_package_info__shared_user_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"sharedUserLabel", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#sharedUserLabel>
pub fn PackageInfo::get_shared_user_label(self : PackageInfo) -> Int32 {
  f_package_info__shared_user_label.get_i32(self.0)
}

///|
pub fn PackageInfo::set_shared_user_label(
  self : PackageInfo,
  value : Int32,
) -> Unit {
  f_package_info__shared_user_label.set_i32(self.0, value)
}

///|
let f_package_info__signatures : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"signatures", b"[Landroid/content/pm/Signature;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#signatures>
pub fn PackageInfo::get_signatures(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[Signature]? {
  match f_package_info__signatures.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::set_signatures(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[Signature]?,
) -> Unit {
  f_package_info__signatures.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__signing_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"signingInfo", b"Landroid/content/pm/SigningInfo;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#signingInfo>
pub fn PackageInfo::get_signing_info(
  self : PackageInfo,
) -> SigningInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_package_info__signing_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(SigningInfo::from_jobject(obj))
  }
}

///|
pub fn PackageInfo::signing_info_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn PackageInfo::set_signing_info(
  self : PackageInfo,
  value : SigningInfo?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_package_info__signing_info.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_package_info__split_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"splitNames", b"[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#splitNames>
pub fn PackageInfo::get_split_names(
  self : PackageInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  match f_package_info__split_names.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn PackageInfo::set_split_names(
  self : PackageInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_package_info__split_names.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_package_info__split_revision_codes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"splitRevisionCodes", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#splitRevisionCodes>
pub fn PackageInfo::get_split_revision_codes(
  self : PackageInfo,
) -> @JniRuntime.JIntArray {
  match f_package_info__split_revision_codes.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn PackageInfo::set_split_revision_codes(
  self : PackageInfo,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_package_info__split_revision_codes.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_package_info__version_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"versionCode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#versionCode>
pub fn PackageInfo::get_version_code(self : PackageInfo) -> Int32 {
  f_package_info__version_code.get_i32(self.0)
}

///|
pub fn PackageInfo::set_version_code(self : PackageInfo, value : Int32) -> Unit {
  f_package_info__version_code.set_i32(self.0, value)
}

///|
let f_package_info__version_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInfo", b"versionName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#versionName>
pub fn PackageInfo::get_version_name(self : PackageInfo) -> String? {
  match f_package_info__version_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PackageInfo::set_version_name(
  self : PackageInfo,
  value : String?,
) -> Unit {
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_package_info__version_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_package_info__apex_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"getApexPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#getApexPackageName()>
pub fn PackageInfo::apex_package_name(
  self : PackageInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_info__apex_package_name.invoke_string_0(self.0)
  value
}

///|
pub fn PackageInfo::apex_package_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_info__archive_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"getArchiveTimeMillis", b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#getArchiveTimeMillis()>
pub fn PackageInfo::archive_time_millis(
  self : PackageInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_info__archive_time_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn PackageInfo::archive_time_millis_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#describeContents()>
pub fn PackageInfo::describe_contents(self : PackageInfo) -> Int32 {
  let value = m_package_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_package_info__long_version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"getLongVersionCode", b"()J", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#getLongVersionCode()>
pub fn PackageInfo::long_version_code(
  self : PackageInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_package_info__long_version_code.invoke_i64_0(self.0)
  value
}

///|
pub fn PackageInfo::long_version_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#PackageInfo()>
pub fn PackageInfo::new() -> PackageInfo {
  let made = m_package_info__new.invoke_new_0()
  match made {
    Some(obj) => PackageInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_info__set_long_version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"setLongVersionCode", b"(J)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#setLongVersionCode(long)>
pub fn PackageInfo::set_long_version_code(
  self : PackageInfo,
  long_version_code : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_package_info__set_long_version_code.invoke_void_i64(
    self.0,
    long_version_code,
  )
}

///|
pub fn PackageInfo::set_long_version_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#toString()>
pub fn PackageInfo::to_string_(self : PackageInfo) -> String? {
  let value = m_package_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_package_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInfo::write_to_parcel(
  self : PackageInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_package_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInfo::cast(obj : T) -> PackageInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
