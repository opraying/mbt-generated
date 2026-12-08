///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia.Companion>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickMultipleVisualMedia$Companion
pub struct ActivityResultContracts_PickMultipleVisualMedia_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickMultipleVisualMedia_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia$Companion",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickMultipleVisualMedia_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickMultipleVisualMedia_Companion {
  fn as_activity_result_contracts_pick_multiple_visual_media_companion(Self) -> ActivityResultContracts_PickMultipleVisualMedia_Companion
}

///|
pub impl IsActivityResultContracts_PickMultipleVisualMedia_Companion for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn as_activity_result_contracts_pick_multiple_visual_media_companion(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with IsActivityResultContracts_PickMultipleVisualMedia_Companion::{
  as_activity_result_contracts_pick_multiple_visual_media_companion,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickMultipleVisualMedia_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickMultipleVisualMedia_Companion::cast(
  obj : T,
) -> ActivityResultContracts_PickMultipleVisualMedia_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
