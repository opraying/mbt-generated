///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia$DefaultTab
pub struct ActivityResultContracts_PickVisualMedia_DefaultTab(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickVisualMedia_DefaultTab(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia_DefaultTab with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickVisualMedia_DefaultTab with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickVisualMedia_DefaultTab with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickVisualMedia_DefaultTab with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia_DefaultTab with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickVisualMedia_DefaultTab",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickVisualMedia_DefaultTab {
  fn as_activity_result_contracts_pick_visual_media_default_tab(Self) -> ActivityResultContracts_PickVisualMedia_DefaultTab
}

///|
pub impl IsActivityResultContracts_PickVisualMedia_DefaultTab for ActivityResultContracts_PickVisualMedia_DefaultTab with fn as_activity_result_contracts_pick_visual_media_default_tab(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with IsActivityResultContracts_PickVisualMedia_DefaultTab::{
  as_activity_result_contracts_pick_visual_media_default_tab,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia_DefaultTab with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickVisualMedia_DefaultTab with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_pick_visual_media_default_tab__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab",
  b"getValue", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia.DefaultTab#getValue()>
pub fn ActivityResultContracts_PickVisualMedia_DefaultTab::value(
  self : ActivityResultContracts_PickVisualMedia_DefaultTab,
) -> Int32 {
  let value = m_activity_result_contracts_pick_visual_media_default_tab__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia_DefaultTab::cast(
  obj : T,
) -> ActivityResultContracts_PickVisualMedia_DefaultTab? {
  @JniRuntime.cast(obj.as_jobject())
}
