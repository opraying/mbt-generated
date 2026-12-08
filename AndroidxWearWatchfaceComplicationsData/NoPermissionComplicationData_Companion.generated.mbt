///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.NoPermissionComplicationData$Companion
pub struct NoPermissionComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Companion with fn from_jobject(
  obj,
) {
  NoPermissionComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Companion",
  )
}

///|
pub impl Eq for NoPermissionComplicationData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NoPermissionComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoPermissionComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoPermissionComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoPermissionComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend NoPermissionComplicationData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NoPermissionComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for NoPermissionComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NoPermissionComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoPermissionComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoPermissionComplicationData_Companion {
  fn as_no_permission_complication_data_companion(Self) -> NoPermissionComplicationData_Companion
}

///|
pub impl IsNoPermissionComplicationData_Companion for NoPermissionComplicationData_Companion with fn as_no_permission_complication_data_companion(
  self,
) {
  self
}

///|
pub extend NoPermissionComplicationData_Companion with IsNoPermissionComplicationData_Companion::{
  as_no_permission_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for NoPermissionComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoPermissionComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] NoPermissionComplicationData_Companion::cast(
  obj : T,
) -> NoPermissionComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
