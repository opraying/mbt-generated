///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.PhotosTab>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$DefaultTab$PhotosTab
pub struct ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$PhotosTab",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab {
  fn as_activity_result_contracts_pick_visual_media_default_tab_photos_tab(Self) -> ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn as_activity_result_contracts_pick_visual_media_default_tab_photos_tab(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with IsActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::{
  as_activity_result_contracts_pick_visual_media_default_tab_photos_tab,
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_DefaultTab for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn as_activity_result_contracts_pick_visual_media_default_tab(
  self,
) {
  ActivityResultContracts_PickVisualMedia_DefaultTab::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with IsActivityResultContracts_PickVisualMedia_DefaultTab::{
  as_activity_result_contracts_pick_visual_media_default_tab,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_visual_media_default_tab_photos_tab__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$PhotosTab",
  b"INSTANCE", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$PhotosTab;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.PhotosTab#INSTANCE>
pub fn ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::get_instance() -> ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab {
  match
    f_activity_result_contracts_pick_visual_media_default_tab_photos_tab__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::from_jobject(
        obj,
      )
  }
}

///|
let m_activity_result_contracts_pick_visual_media_default_tab_photos_tab__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$PhotosTab",
  b"getValue", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.PhotosTab#getValue()>
pub fn ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::value(
  self : ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab,
) -> Int32 {
  let value = m_activity_result_contracts_pick_visual_media_default_tab_photos_tab__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_DefaultTab_PhotosTab? {
  @JniRuntime.cast(obj.as_jobject())
}
