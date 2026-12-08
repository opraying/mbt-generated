///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group>
/// java: android.Manifest$permission_group
pub struct Manifest_permission_group(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Manifest_permission_group with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Manifest_permission_group with fn from_jobject(
  obj,
) {
  Manifest_permission_group(obj)
}

///|
pub impl @JniRuntime.JavaObject for Manifest_permission_group with fn static_class_name() {
  Some(b"android/Manifest$permission_group")
}

///|
pub impl Eq for Manifest_permission_group with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Manifest_permission_group with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Manifest_permission_group with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Manifest_permission_group with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Manifest_permission_group with Eq::{equal, not_equal}

///|
pub extend Manifest_permission_group with Hash::{hash_combine, hash}

///|
pub extend Manifest_permission_group with Show::{output, to_string}

///|
pub impl @debug.Debug for Manifest_permission_group with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Manifest_permission_group",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Manifest_permission_group with @debug.Debug::{to_repr}

///|
pub(open) trait IsManifest_permission_group {
  fn as_manifest_permission_group(Self) -> Manifest_permission_group
}

///|
pub impl IsManifest_permission_group for Manifest_permission_group with fn as_manifest_permission_group(
  self,
) {
  self
}

///|
pub extend Manifest_permission_group with IsManifest_permission_group::{
  as_manifest_permission_group,
}

///|
pub impl @JavaLang.IsObject for Manifest_permission_group with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Manifest_permission_group with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#ACTIVITY_RECOGNITION>
pub const Manifest_permission_group_ACTIVITY_RECOGNITION : String = "android.permission-group.ACTIVITY_RECOGNITION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#CALENDAR>
pub const Manifest_permission_group_CALENDAR : String = "android.permission-group.CALENDAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#CALL_LOG>
pub const Manifest_permission_group_CALL_LOG : String = "android.permission-group.CALL_LOG"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#CAMERA>
pub const Manifest_permission_group_CAMERA : String = "android.permission-group.CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#CONTACTS>
pub const Manifest_permission_group_CONTACTS : String = "android.permission-group.CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#LOCATION>
pub const Manifest_permission_group_LOCATION : String = "android.permission-group.LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#MICROPHONE>
pub const Manifest_permission_group_MICROPHONE : String = "android.permission-group.MICROPHONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#NEARBY_DEVICES>
pub const Manifest_permission_group_NEARBY_DEVICES : String = "android.permission-group.NEARBY_DEVICES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#NOTIFICATIONS>
pub const Manifest_permission_group_NOTIFICATIONS : String = "android.permission-group.NOTIFICATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#PHONE>
pub const Manifest_permission_group_PHONE : String = "android.permission-group.PHONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#READ_MEDIA_AURAL>
pub const Manifest_permission_group_READ_MEDIA_AURAL : String = "android.permission-group.READ_MEDIA_AURAL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#READ_MEDIA_VISUAL>
pub const Manifest_permission_group_READ_MEDIA_VISUAL : String = "android.permission-group.READ_MEDIA_VISUAL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#SENSORS>
pub const Manifest_permission_group_SENSORS : String = "android.permission-group.SENSORS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#SMS>
pub const Manifest_permission_group_SMS : String = "android.permission-group.SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#STORAGE>
pub const Manifest_permission_group_STORAGE : String = "android.permission-group.STORAGE"

///|
let m_manifest_permission_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/Manifest$permission_group", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission_group#permission_group()>
pub fn Manifest_permission_group::new() -> Manifest_permission_group {
  let made = m_manifest_permission_group__new.invoke_new_0()
  match made {
    Some(obj) => Manifest_permission_group::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Manifest_permission_group::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Manifest_permission_group::cast(
  obj : T,
) -> Manifest_permission_group? {
  @JniRuntime.cast(obj.as_jobject())
}
