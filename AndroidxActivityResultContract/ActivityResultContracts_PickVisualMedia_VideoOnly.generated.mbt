///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.VideoOnly>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$VideoOnly
pub struct ActivityResultContracts_PickVisualMedia_VideoOnly(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VideoOnly with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VideoOnly with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_VideoOnly(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_VideoOnly with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VideoOnly",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_VideoOnly with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_VideoOnly with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_VideoOnly with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_VideoOnly with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_VideoOnly",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_VideoOnly {
  fn as_activity_result_contracts_pick_visual_media_video_only(Self) -> ActivityResultContracts_PickVisualMedia_VideoOnly
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_VideoOnly for ActivityResultContracts_PickVisualMedia_VideoOnly with fn as_activity_result_contracts_pick_visual_media_video_only(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with IsActivityResultContracts_PickVisualMedia_VideoOnly::{
  as_activity_result_contracts_pick_visual_media_video_only,
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_VisualMediaType for ActivityResultContracts_PickVisualMedia_VideoOnly with fn as_activity_result_contracts_pick_visual_media_visual_media_type(
  self,
) {
  ActivityResultContracts_PickVisualMedia_VisualMediaType::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with IsActivityResultContracts_PickVisualMedia_VisualMediaType::{
  as_activity_result_contracts_pick_visual_media_visual_media_type,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_VideoOnly with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_VideoOnly with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_visual_media_video_only__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VideoOnly",
  b"INSTANCE", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VideoOnly;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.VideoOnly#INSTANCE>
pub fn ActivityResultContracts_PickVisualMedia_VideoOnly::get_instance() -> ActivityResultContracts_PickVisualMedia_VideoOnly {
  match
    f_activity_result_contracts_pick_visual_media_video_only__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_VideoOnly::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_VideoOnly::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_VideoOnly::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_VideoOnly? {
  @JniRuntime.cast(obj.as_jobject())
}
