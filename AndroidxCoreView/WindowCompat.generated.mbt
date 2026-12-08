///|
/// Helper for accessing features in `Window`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat>
/// java: androidx.core.view.WindowCompat
pub struct WindowCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowCompat with fn from_jobject(obj) {
  WindowCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowCompat")
}

///|
pub impl Eq for WindowCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowCompat with Eq::{equal, not_equal}

///|
pub extend WindowCompat with Hash::{hash_combine, hash}

///|
pub extend WindowCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowCompat with fn to_repr(self) {
  @debug.Repr::opaque_("WindowCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WindowCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowCompat {
  fn as_window_compat(Self) -> WindowCompat
}

///|
pub impl IsWindowCompat for WindowCompat with fn as_window_compat(self) {
  self
}

///|
pub extend WindowCompat with IsWindowCompat::{as_window_compat}

///|
pub impl @JavaLang.IsObject for WindowCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#FEATURE_ACTION_BAR>
pub const WindowCompat_FEATURE_ACTION_BAR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#FEATURE_ACTION_BAR_OVERLAY>
pub const WindowCompat_FEATURE_ACTION_BAR_OVERLAY : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#FEATURE_ACTION_MODE_OVERLAY>
pub const WindowCompat_FEATURE_ACTION_MODE_OVERLAY : Int32 = 10

///|
let m_window_compat__enable_edge_to_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowCompat", b"enableEdgeToEdge", b"(Landroid/view/Window;)V",
  true,
)

///|
/// Enables the content of the given `Window window` to reach the edges of the window without getting inset by system insets, and prevents the framework from placing color views behind
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#enableEdgeToEdge(android.view.Window)>
pub fn[T : @AndroidView.IsWindow] WindowCompat::enable_edge_to_edge(
  window : T,
) -> Unit {
  m_window_compat__enable_edge_to_edge.invoke_static_void_obj(
    window.as_window().as_jobject(),
  )
}

///|
let m_window_compat__get_insets_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowCompat", b"getInsetsController", b"(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;",
  true,
)

///|
/// Retrieves the single `WindowInsetsControllerCompat` of the window this view is attached to.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#getInsetsController(android.view.Window,%20android.view.View)>
pub fn[T0 : @AndroidView.IsWindow, T1 : @AndroidView.IsView] WindowCompat::get_insets_controller(
  window : T0,
  view : T1,
) -> WindowInsetsControllerCompat {
  let args = m_window_compat__get_insets_controller.borrow_args(2)
  let held0 = window.as_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_compat__get_insets_controller.invoke_static_obj(args)
  m_window_compat__get_insets_controller.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsControllerCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsControllerCompat::from_jobject(obj)
  }
}

///|
let m_window_compat__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowCompat", b"requireViewById", b"(Landroid/view/Window;I)Landroid/view/View;",
  true,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `Activity#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is
/// signature: <T:Landroid/view/View;>(Landroid/view/Window;I)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#requireViewById(android.view.Window,%20int)>
pub fn[W : @AndroidView.IsWindow] WindowCompat::require_view_by_id(
  window : W,
  id : Int32,
) -> @AndroidView.View {
  let args = m_window_compat__require_view_by_id.borrow_args(2)
  let held0 = window.as_window().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_window_compat__require_view_by_id.invoke_static_obj(args)
  m_window_compat__require_view_by_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_window_compat__set_decor_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowCompat", b"setDecorFitsSystemWindows", b"(Landroid/view/Window;Z)V",
  true,
)

///|
/// Sets whether the decor view should fit root-level content views for `WindowInsetsCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowCompat#setDecorFitsSystemWindows(android.view.Window,%20boolean)>
pub fn[T : @AndroidView.IsWindow] WindowCompat::set_decor_fits_system_windows(
  window : T,
  decor_fits_system_windows : Bool,
) -> Unit {
  let args = m_window_compat__set_decor_fits_system_windows.borrow_args(2)
  let held0 = window.as_window().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, decor_fits_system_windows)
  m_window_compat__set_decor_fits_system_windows.invoke_static_void(args)
  m_window_compat__set_decor_fits_system_windows.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowCompat::cast(obj : T) -> WindowCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
