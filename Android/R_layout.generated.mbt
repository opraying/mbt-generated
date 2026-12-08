///|
/// Docs: <https://developer.android.com/reference/android/R.layout>
/// java: android.R$layout
pub struct R_layout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_layout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_layout with fn from_jobject(obj) {
  R_layout(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_layout with fn static_class_name() {
  Some(b"android/R$layout")
}

///|
pub impl Eq for R_layout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_layout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_layout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_layout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_layout with Eq::{equal, not_equal}

///|
pub extend R_layout with Hash::{hash_combine, hash}

///|
pub extend R_layout with Show::{output, to_string}

///|
pub impl @debug.Debug for R_layout with fn to_repr(self) {
  @debug.Repr::opaque_("R_layout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_layout with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_layout {
  fn as_r_layout(Self) -> R_layout
}

///|
pub impl IsR_layout for R_layout with fn as_r_layout(self) {
  self
}

///|
pub extend R_layout with IsR_layout::{as_r_layout}

///|
pub impl @JavaLang.IsObject for R_layout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_layout with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#activity_list_item>
pub const R_layout_activity_list_item : Int32 = 17367040

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#browser_link_context_header>
pub const R_layout_browser_link_context_header : Int32 = 17367054

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#expandable_list_content>
pub const R_layout_expandable_list_content : Int32 = 17367041

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#list_content>
pub const R_layout_list_content : Int32 = 17367060

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#preference_category>
pub const R_layout_preference_category : Int32 = 17367042

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#select_dialog_item>
pub const R_layout_select_dialog_item : Int32 = 17367057

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#select_dialog_multichoice>
pub const R_layout_select_dialog_multichoice : Int32 = 17367059

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#select_dialog_singlechoice>
pub const R_layout_select_dialog_singlechoice : Int32 = 17367058

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_dropdown_item_1line>
pub const R_layout_simple_dropdown_item_1line : Int32 = 17367050

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_expandable_list_item_1>
pub const R_layout_simple_expandable_list_item_1 : Int32 = 17367046

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_expandable_list_item_2>
pub const R_layout_simple_expandable_list_item_2 : Int32 = 17367047

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_gallery_item>
pub const R_layout_simple_gallery_item : Int32 = 17367051

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_1>
pub const R_layout_simple_list_item_1 : Int32 = 17367043

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_2>
pub const R_layout_simple_list_item_2 : Int32 = 17367044

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_activated_1>
pub const R_layout_simple_list_item_activated_1 : Int32 = 17367062

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_activated_2>
pub const R_layout_simple_list_item_activated_2 : Int32 = 17367063

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_checked>
pub const R_layout_simple_list_item_checked : Int32 = 17367045

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_multiple_choice>
pub const R_layout_simple_list_item_multiple_choice : Int32 = 17367056

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_list_item_single_choice>
pub const R_layout_simple_list_item_single_choice : Int32 = 17367055

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_selectable_list_item>
pub const R_layout_simple_selectable_list_item : Int32 = 17367061

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_spinner_dropdown_item>
pub const R_layout_simple_spinner_dropdown_item : Int32 = 17367049

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#simple_spinner_item>
pub const R_layout_simple_spinner_item : Int32 = 17367048

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#test_list_item>
pub const R_layout_test_list_item : Int32 = 17367052

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#two_line_list_item>
pub const R_layout_two_line_list_item : Int32 = 17367053

///|
let m_r_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$layout", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.layout#layout()>
pub fn R_layout::new() -> R_layout {
  let made = m_r_layout__new.invoke_new_0()
  match made {
    Some(obj) => R_layout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_layout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_layout::cast(obj : T) -> R_layout? {
  @JniRuntime.cast(obj.as_jobject())
}
