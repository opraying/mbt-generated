///|
/// Class for common logic between this MaterialButtonGroup and the OverflowLinearLayout overflow features.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.OverflowUtils>
/// java: com.google.android.material.button.MaterialButtonGroup$OverflowUtils
pub struct MaterialButtonGroup_OverflowUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowUtils with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowUtils with fn from_jobject(
  obj,
) {
  MaterialButtonGroup_OverflowUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowUtils with fn static_class_name() {
  Some(b"com/google/android/material/button/MaterialButtonGroup$OverflowUtils")
}

///|
pub impl Eq for MaterialButtonGroup_OverflowUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButtonGroup_OverflowUtils with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButtonGroup_OverflowUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButtonGroup_OverflowUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButtonGroup_OverflowUtils with Eq::{equal, not_equal}

///|
pub extend MaterialButtonGroup_OverflowUtils with Hash::{hash_combine, hash}

///|
pub extend MaterialButtonGroup_OverflowUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButtonGroup_OverflowUtils with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialButtonGroup_OverflowUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButtonGroup_OverflowUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButtonGroup_OverflowUtils {
  fn as_material_button_group_overflow_utils(Self) -> MaterialButtonGroup_OverflowUtils
}

///|
pub impl IsMaterialButtonGroup_OverflowUtils for MaterialButtonGroup_OverflowUtils with fn as_material_button_group_overflow_utils(
  self,
) {
  self
}

///|
pub extend MaterialButtonGroup_OverflowUtils with IsMaterialButtonGroup_OverflowUtils::{
  as_material_button_group_overflow_utils,
}

///|
pub impl @JavaLang.IsObject for MaterialButtonGroup_OverflowUtils with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_OverflowUtils with @JavaLang.IsObject::{
  as_object,
}

///|
let m_material_button_group_overflow_utils__get_menu_item_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$OverflowUtils", b"getMenuItemText",
  b"(Landroid/view/View;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;", true,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.OverflowUtils#getMenuItemText(android.view.View,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] MaterialButtonGroup_OverflowUtils::get_menu_item_text(
  view : T0,
  text : T1,
) -> @JavaLang.CharSequence? {
  let args = m_material_button_group_overflow_utils__get_menu_item_text.borrow_args(
    2,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_material_button_group_overflow_utils__get_menu_item_text.invoke_static_obj(
    args,
  )
  m_material_button_group_overflow_utils__get_menu_item_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButtonGroup_OverflowUtils::cast(
  obj : T,
) -> MaterialButtonGroup_OverflowUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
