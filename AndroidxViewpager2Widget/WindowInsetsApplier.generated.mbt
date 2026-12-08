///|
/// An `OnApplyWindowInsetsListener` that applies `WindowInsetsCompat WindowInsets` to all children of a `ViewPager2`, making sure they all receive the same insets regardless of whether
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/WindowInsetsApplier>
/// java: androidx.viewpager2.widget.WindowInsetsApplier
pub struct WindowInsetsApplier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsApplier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsApplier with fn from_jobject(
  obj,
) {
  WindowInsetsApplier(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsApplier with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/WindowInsetsApplier")
}

///|
pub impl Eq for WindowInsetsApplier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsApplier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsApplier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsApplier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsApplier with Eq::{equal, not_equal}

///|
pub extend WindowInsetsApplier with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsApplier with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsApplier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsApplier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsApplier with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsApplier {
  fn as_window_insets_applier(Self) -> WindowInsetsApplier
}

///|
pub impl IsWindowInsetsApplier for WindowInsetsApplier with fn as_window_insets_applier(
  self,
) {
  self
}

///|
pub extend WindowInsetsApplier with IsWindowInsetsApplier::{
  as_window_insets_applier,
}

///|
pub impl @AndroidxCoreView.IsOnApplyWindowInsetsListener for WindowInsetsApplier with fn as_on_apply_window_insets_listener(
  self,
) {
  @AndroidxCoreView.OnApplyWindowInsetsListener::from_jobject(self.0)
}

///|
pub extend WindowInsetsApplier with @AndroidxCoreView.IsOnApplyWindowInsetsListener::{
  as_on_apply_window_insets_listener,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsApplier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsApplier with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_applier__install : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/WindowInsetsApplier", b"install", b"(Landroidx/viewpager2/widget/ViewPager2;)Z",
  true,
)

///|
/// Installs a `WindowInsetsApplier` into the given ViewPager2, but only when window insets dispatching hasn't been fixed in the current run configuration.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/WindowInsetsApplier#install(androidx.viewpager2.widget.ViewPager2)>
pub fn[T : IsViewPager2] WindowInsetsApplier::install(view_pager : T) -> Bool {
  let value = m_window_insets_applier__install.invoke_static_bool_obj(
    view_pager.as_view_pager2().as_jobject(),
  )
  value
}

///|
let m_window_insets_applier__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/WindowInsetsApplier", b"onApplyWindowInsets", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/WindowInsetsApplier#onApplyWindowInsets(android.view.View,%20androidx.core.view.WindowInsetsCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreView.IsWindowInsetsCompat] WindowInsetsApplier::on_apply_window_insets(
  self : WindowInsetsApplier,
  v : T0,
  insets : T1,
) -> @AndroidxCoreView.WindowInsetsCompat {
  let value = m_window_insets_applier__on_apply_window_insets.invoke_obj_obj_obj(
    self.0,
    v.as_view().as_jobject(),
    insets.as_window_insets_compat().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreView.WindowInsetsCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxCoreView.WindowInsetsCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsApplier::cast(
  obj : T,
) -> WindowInsetsApplier? {
  @JniRuntime.cast(obj.as_jobject())
}
