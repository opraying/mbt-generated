///|
/// Helper for accessing features in `PopupMenu`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupMenuCompat>
/// java: androidx.core.widget.PopupMenuCompat
pub struct PopupMenuCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupMenuCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupMenuCompat with fn from_jobject(obj) {
  PopupMenuCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupMenuCompat with fn static_class_name() {
  Some(b"androidx/core/widget/PopupMenuCompat")
}

///|
pub impl Eq for PopupMenuCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupMenuCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupMenuCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupMenuCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupMenuCompat with Eq::{equal, not_equal}

///|
pub extend PopupMenuCompat with Hash::{hash_combine, hash}

///|
pub extend PopupMenuCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupMenuCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PopupMenuCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PopupMenuCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupMenuCompat {
  fn as_popup_menu_compat(Self) -> PopupMenuCompat
}

///|
pub impl IsPopupMenuCompat for PopupMenuCompat with fn as_popup_menu_compat(
  self,
) {
  self
}

///|
pub extend PopupMenuCompat with IsPopupMenuCompat::{as_popup_menu_compat}

///|
pub impl @JavaLang.IsObject for PopupMenuCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupMenuCompat with @JavaLang.IsObject::{as_object}

///|
let m_popup_menu_compat__get_drag_to_open_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/PopupMenuCompat", b"getDragToOpenListener", b"(Ljava/lang/Object;)Landroid/view/View$OnTouchListener;",
  true,
)

///|
/// Returns an `OnTouchListener` that can be added to the anchor view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/PopupMenuCompat#getDragToOpenListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PopupMenuCompat::get_drag_to_open_listener(
  popup_menu : T,
) -> @AndroidView.View_OnTouchListener? {
  let value = m_popup_menu_compat__get_drag_to_open_listener.invoke_static_obj_obj(
    popup_menu.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View_OnTouchListener::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupMenuCompat::cast(
  obj : T,
) -> PopupMenuCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
