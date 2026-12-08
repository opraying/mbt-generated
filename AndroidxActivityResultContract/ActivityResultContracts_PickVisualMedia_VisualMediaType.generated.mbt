///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.VisualMediaType>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$VisualMediaType
pub struct ActivityResultContracts_PickVisualMedia_VisualMediaType(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_VisualMediaType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_VisualMediaType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_VisualMediaType {
  fn as_activity_result_contracts_pick_visual_media_visual_media_type(Self) -> ActivityResultContracts_PickVisualMedia_VisualMediaType
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_VisualMediaType for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn as_activity_result_contracts_pick_visual_media_visual_media_type(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with IsActivityResultContracts_PickVisualMedia_VisualMediaType::{
  as_activity_result_contracts_pick_visual_media_visual_media_type,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_VisualMediaType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VisualMediaType with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_VisualMediaType::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_VisualMediaType? {
  @JniRuntime.cast(obj.as_jobject())
}
