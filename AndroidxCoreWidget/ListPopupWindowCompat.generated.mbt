///|
/// Helper for accessing features in `ListPopupWindow`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListPopupWindowCompat>
/// java: androidx.core.widget.ListPopupWindowCompat
pub struct ListPopupWindowCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListPopupWindowCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListPopupWindowCompat with fn from_jobject(
  obj,
) {
  ListPopupWindowCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListPopupWindowCompat with fn static_class_name() {
  Some(b"androidx/core/widget/ListPopupWindowCompat")
}

///|
pub impl Eq for ListPopupWindowCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListPopupWindowCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListPopupWindowCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListPopupWindowCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListPopupWindowCompat with Eq::{equal, not_equal}

///|
pub extend ListPopupWindowCompat with Hash::{hash_combine, hash}

///|
pub extend ListPopupWindowCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ListPopupWindowCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListPopupWindowCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListPopupWindowCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsListPopupWindowCompat {
  fn as_list_popup_window_compat(Self) -> ListPopupWindowCompat
}

///|
pub impl IsListPopupWindowCompat for ListPopupWindowCompat with fn as_list_popup_window_compat(
  self,
) {
  self
}

///|
pub extend ListPopupWindowCompat with IsListPopupWindowCompat::{
  as_list_popup_window_compat,
}

///|
pub impl @JavaLang.IsObject for ListPopupWindowCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListPopupWindowCompat with @JavaLang.IsObject::{as_object}

///|
let m_list_popup_window_compat__create_drag_to_open_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListPopupWindowCompat", b"createDragToOpenListener", b"(Landroid/widget/ListPopupWindow;Landroid/view/View;)Landroid/view/View$OnTouchListener;",
  true,
)

///|
/// Returns an `OnTouchListener` that can be added to the source view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListPopupWindowCompat#createDragToOpenListener(android.widget.ListPopupWindow,%20android.view.View)>
pub fn[T0 : @AndroidWidget.IsListPopupWindow, T1 : @AndroidView.IsView] ListPopupWindowCompat::create_drag_to_open_listener(
  list_popup_window : T0,
  src : T1,
) -> @AndroidView.View_OnTouchListener? {
  let args = m_list_popup_window_compat__create_drag_to_open_listener.borrow_args(
    2,
  )
  let held0 = list_popup_window.as_list_popup_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_list_popup_window_compat__create_drag_to_open_listener.invoke_static_obj(
    args,
  )
  m_list_popup_window_compat__create_drag_to_open_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View_OnTouchListener::from_jobject(obj))
  }
}

///|
let m_list_popup_window_compat__create_drag_to_open_listener_object_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ListPopupWindowCompat", b"createDragToOpenListener", b"(Ljava/lang/Object;Landroid/view/View;)Landroid/view/View$OnTouchListener;",
  true,
)

///|
/// Returns an `OnTouchListener` that can be added to the source view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ListPopupWindowCompat#createDragToOpenListener(java.lang.Object,%20android.view.View)>
pub fn[T0 : @JavaLang.IsObject, T1 : @AndroidView.IsView] ListPopupWindowCompat::create_drag_to_open_listener_object_view(
  list_popup_window : T0,
  src : T1,
) -> @AndroidView.View_OnTouchListener? {
  let args = m_list_popup_window_compat__create_drag_to_open_listener_object_view.borrow_args(
    2,
  )
  let held0 = list_popup_window.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_list_popup_window_compat__create_drag_to_open_listener_object_view.invoke_static_obj(
    args,
  )
  m_list_popup_window_compat__create_drag_to_open_listener_object_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View_OnTouchListener::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListPopupWindowCompat::cast(
  obj : T,
) -> ListPopupWindowCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
