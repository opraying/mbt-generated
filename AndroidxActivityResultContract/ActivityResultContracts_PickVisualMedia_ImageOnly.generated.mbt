///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.ImageOnly>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$ImageOnly
pub struct ActivityResultContracts_PickVisualMedia_ImageOnly(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_ImageOnly with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_ImageOnly with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_ImageOnly(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_ImageOnly with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_ImageOnly with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_ImageOnly with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_ImageOnly with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_ImageOnly with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_ImageOnly",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_ImageOnly {
  fn as_activity_result_contracts_pick_visual_media_image_only(Self) -> ActivityResultContracts_PickVisualMedia_ImageOnly
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_ImageOnly for ActivityResultContracts_PickVisualMedia_ImageOnly with fn as_activity_result_contracts_pick_visual_media_image_only(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with IsActivityResultContracts_PickVisualMedia_ImageOnly::{
  as_activity_result_contracts_pick_visual_media_image_only,
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_VisualMediaType for ActivityResultContracts_PickVisualMedia_ImageOnly with fn as_activity_result_contracts_pick_visual_media_visual_media_type(
  self,
) {
  ActivityResultContracts_PickVisualMedia_VisualMediaType::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with IsActivityResultContracts_PickVisualMedia_VisualMediaType::{
  as_activity_result_contracts_pick_visual_media_visual_media_type,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_ImageOnly with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_ImageOnly with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_visual_media_image_only__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly",
  b"INSTANCE", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$ImageOnly;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.ImageOnly#INSTANCE>
pub fn ActivityResultContracts_PickVisualMedia_ImageOnly::get_instance() -> ActivityResultContracts_PickVisualMedia_ImageOnly {
  match
    f_activity_result_contracts_pick_visual_media_image_only__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_ImageOnly::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_ImageOnly::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_ImageOnly::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_ImageOnly? {
  @JniRuntime.cast(obj.as_jobject())
}
