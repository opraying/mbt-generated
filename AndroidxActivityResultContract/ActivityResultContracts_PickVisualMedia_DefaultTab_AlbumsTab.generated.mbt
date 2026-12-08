///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.AlbumsTab>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$DefaultTab$AlbumsTab
pub struct ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$AlbumsTab",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab {
  fn as_activity_result_contracts_pick_visual_media_default_tab_albums_tab(Self) -> ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn as_activity_result_contracts_pick_visual_media_default_tab_albums_tab(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with IsActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::{
  as_activity_result_contracts_pick_visual_media_default_tab_albums_tab,
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_DefaultTab for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn as_activity_result_contracts_pick_visual_media_default_tab(
  self,
) {
  ActivityResultContracts_PickVisualMedia_DefaultTab::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with IsActivityResultContracts_PickVisualMedia_DefaultTab::{
  as_activity_result_contracts_pick_visual_media_default_tab,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_visual_media_default_tab_albums_tab__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$AlbumsTab",
  b"INSTANCE", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$AlbumsTab;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.AlbumsTab#INSTANCE>
pub fn ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::get_instance() -> ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab {
  match
    f_activity_result_contracts_pick_visual_media_default_tab_albums_tab__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::from_jobject(
        obj,
      )
  }
}

///|
let m_activity_result_contracts_pick_visual_media_default_tab_albums_tab__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab$AlbumsTab",
  b"getValue", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab.AlbumsTab#getValue()>
pub fn ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::value(
  self : ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab,
) -> Int32 {
  let value = m_activity_result_contracts_pick_visual_media_default_tab_albums_tab__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_DefaultTab_AlbumsTab? {
  @JniRuntime.cast(obj.as_jobject())
}
