///|
/// Helper for accessing features in `PopupWindow`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat>
/// java: androidx.core.widget.PopupWindowCompat
pub struct PopupWindowCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupWindowCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupWindowCompat with fn from_jobject(obj) {
  PopupWindowCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupWindowCompat with fn static_class_name() {
  Some(b"androidx/core/widget/PopupWindowCompat")
}

///|
pub impl Eq for PopupWindowCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupWindowCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupWindowCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupWindowCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupWindowCompat with Eq::{equal, not_equal}

///|
pub extend PopupWindowCompat with Hash::{hash_combine, hash}

///|
pub extend PopupWindowCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupWindowCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PopupWindowCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PopupWindowCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupWindowCompat {
  fn as_popup_window_compat(Self) -> PopupWindowCompat
}

///|
pub impl IsPopupWindowCompat for PopupWindowCompat with fn as_popup_window_compat(
  self,
) {
  self
}

///|
pub extend PopupWindowCompat with IsPopupWindowCompat::{as_popup_window_compat}

///|
pub impl @JavaLang.IsObject for PopupWindowCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupWindowCompat with @JavaLang.IsObject::{as_object}

///|
let m_popup_window_compat__get_overlap_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupWindowCompat", b"getOverlapAnchor", b"(Landroid/widget/PopupWindow;)Z",
  true,
)

///|
/// Returns whether the popup window should overlap its anchor view when displayed as a drop-down.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat#getOverlapAnchor(android.widget.PopupWindow)>
pub fn[T : @AndroidWidget.IsPopupWindow] PopupWindowCompat::get_overlap_anchor(
  popup_window : T,
) -> Bool {
  let value = m_popup_window_compat__get_overlap_anchor.invoke_static_bool_obj(
    popup_window.as_popup_window().as_jobject(),
  )
  value
}

///|
let m_popup_window_compat__get_window_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupWindowCompat", b"getWindowLayoutType", b"(Landroid/widget/PopupWindow;)I",
  true,
)

///|
/// Returns the layout type for this window.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat#getWindowLayoutType(android.widget.PopupWindow)>
pub fn[T : @AndroidWidget.IsPopupWindow] PopupWindowCompat::get_window_layout_type(
  popup_window : T,
) -> Int32 {
  let value = m_popup_window_compat__get_window_layout_type.invoke_static_i32_obj(
    popup_window.as_popup_window().as_jobject(),
  )
  value
}

///|
let m_popup_window_compat__set_overlap_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupWindowCompat", b"setOverlapAnchor", b"(Landroid/widget/PopupWindow;Z)V",
  true,
)

///|
/// Sets whether the popup window should overlap its anchor view when displayed as a drop-down.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat#setOverlapAnchor(android.widget.PopupWindow,%20boolean)>
pub fn[T : @AndroidWidget.IsPopupWindow] PopupWindowCompat::set_overlap_anchor(
  popup_window : T,
  overlap_anchor : Bool,
) -> Unit {
  let args = m_popup_window_compat__set_overlap_anchor.borrow_args(2)
  let held0 = popup_window.as_popup_window().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, overlap_anchor)
  m_popup_window_compat__set_overlap_anchor.invoke_static_void(args)
  m_popup_window_compat__set_overlap_anchor.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_popup_window_compat__set_window_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupWindowCompat", b"setWindowLayoutType", b"(Landroid/widget/PopupWindow;I)V",
  true,
)

///|
/// Set the layout type for this window.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat#setWindowLayoutType(android.widget.PopupWindow,%20int)>
pub fn[T : @AndroidWidget.IsPopupWindow] PopupWindowCompat::set_window_layout_type(
  popup_window : T,
  layout_type : Int32,
) -> Unit {
  let args = m_popup_window_compat__set_window_layout_type.borrow_args(2)
  let held0 = popup_window.as_popup_window().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout_type)
  m_popup_window_compat__set_window_layout_type.invoke_static_void(args)
  m_popup_window_compat__set_window_layout_type.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_popup_window_compat__show_as_drop_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupWindowCompat", b"showAsDropDown", b"(Landroid/widget/PopupWindow;Landroid/view/View;III)V",
  true,
)

///|
/// Display the content view in a popup window anchored to the bottom-left corner of the anchor view offset by the specified x and y coordinates.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupWindowCompat#showAsDropDown(android.widget.PopupWindow,%20android.view.View,%20int,%20int,%20int)>
pub fn[T0 : @AndroidWidget.IsPopupWindow, T1 : @AndroidView.IsView] PopupWindowCompat::show_as_drop_down(
  popup : T0,
  anchor : T1,
  xoff : Int32,
  yoff : Int32,
  gravity : Int32,
) -> Unit {
  let args = m_popup_window_compat__show_as_drop_down.borrow_args(5)
  let held0 = popup.as_popup_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = anchor.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, xoff)
  args.set_i32(3, yoff)
  args.set_i32(4, gravity)
  m_popup_window_compat__show_as_drop_down.invoke_static_void(args)
  m_popup_window_compat__show_as_drop_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupWindowCompat::cast(
  obj : T,
) -> PopupWindowCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
