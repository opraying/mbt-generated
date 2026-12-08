///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewUtils>
/// java: androidx.appcompat.widget.ViewUtils
pub struct ViewUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewUtils with fn from_jobject(obj) {
  ViewUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewUtils with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ViewUtils")
}

///|
pub impl Eq for ViewUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewUtils with Eq::{equal, not_equal}

///|
pub extend ViewUtils with Hash::{hash_combine, hash}

///|
pub extend ViewUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewUtils with fn to_repr(self) {
  @debug.Repr::opaque_("ViewUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewUtils {
  fn as_view_utils(Self) -> ViewUtils
}

///|
pub impl IsViewUtils for ViewUtils with fn as_view_utils(self) {
  self
}

///|
pub extend ViewUtils with IsViewUtils::{as_view_utils}

///|
pub impl @JavaLang.IsObject for ViewUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewUtils with @JavaLang.IsObject::{as_object}

///|
let m_view_utils__compute_fit_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ViewUtils", b"computeFitSystemWindows", b"(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V",
  true,
)

///|
/// Allow calling the hidden method `computeFitSystemWindows(Rect, Rect)` through reflection on `view`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewUtils#computeFitSystemWindows(android.view.View,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsRect,
] ViewUtils::compute_fit_system_windows(
  view : T0,
  inout_insets : T1,
  out_local_insets : T2,
) -> Unit {
  let args = m_view_utils__compute_fit_system_windows.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = inout_insets.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_local_insets.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_view_utils__compute_fit_system_windows.invoke_static_void(args)
  m_view_utils__compute_fit_system_windows.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_view_utils__is_layout_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ViewUtils", b"isLayoutRtl", b"(Landroid/view/View;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewUtils#isLayoutRtl(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewUtils::is_layout_rtl(view : T) -> Bool {
  let value = m_view_utils__is_layout_rtl.invoke_static_bool_obj(
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view_utils__make_optional_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ViewUtils", b"makeOptionalFitsSystemWindows", b"(Landroid/view/View;)V",
  true,
)

///|
/// Allow calling the hidden method `makeOptionalFitsSystem()` through reflection on `view`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewUtils#makeOptionalFitsSystemWindows(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewUtils::make_optional_fits_system_windows(
  view : T,
) -> Unit {
  m_view_utils__make_optional_fits_system_windows.invoke_static_void_obj(
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewUtils::cast(obj : T) -> ViewUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
