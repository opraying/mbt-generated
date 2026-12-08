///|
/// Definition for a callback to be invoked when the lift on scroll elevation and background color change.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LiftOnScrollListener>
/// java: com.google.android.material.appbar.AppBarLayout$LiftOnScrollListener
pub struct AppBarLayout_LiftOnScrollListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollListener with fn from_jobject(
  obj,
) {
  AppBarLayout_LiftOnScrollListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollListener with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener")
}

///|
pub impl Eq for AppBarLayout_LiftOnScrollListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_LiftOnScrollListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_LiftOnScrollListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_LiftOnScrollListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_LiftOnScrollListener with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_LiftOnScrollListener with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_LiftOnScrollListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_LiftOnScrollListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_LiftOnScrollListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_LiftOnScrollListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_LiftOnScrollListener {
  fn as_app_bar_layout_lift_on_scroll_listener(Self) -> AppBarLayout_LiftOnScrollListener
}

///|
pub impl IsAppBarLayout_LiftOnScrollListener for AppBarLayout_LiftOnScrollListener with fn as_app_bar_layout_lift_on_scroll_listener(
  self,
) {
  self
}

///|
pub extend AppBarLayout_LiftOnScrollListener with IsAppBarLayout_LiftOnScrollListener::{
  as_app_bar_layout_lift_on_scroll_listener,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_LiftOnScrollListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LiftOnScrollListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_lift_on_scroll_listener__on_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener", b"onUpdate",
  b"(FI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LiftOnScrollListener#onUpdate(float,%20int)>
pub fn AppBarLayout_LiftOnScrollListener::on_update(
  self : AppBarLayout_LiftOnScrollListener,
  elevation : Float,
  background_color : Int32,
) -> Unit {
  let args = m_app_bar_layout_lift_on_scroll_listener__on_update.borrow_args(2)
  args.set_f32(0, elevation)
  args.set_i32(1, background_color)
  m_app_bar_layout_lift_on_scroll_listener__on_update.invoke_void(self.0, args)
  m_app_bar_layout_lift_on_scroll_listener__on_update.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_LiftOnScrollListener::cast(
  obj : T,
) -> AppBarLayout_LiftOnScrollListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.AppBarLayout$LiftOnScrollListener.onUpdate`.
pub fn AppBarLayout_LiftOnScrollListener::implement(
  on_update : (Float, Int32) -> Unit raise?,
) -> AppBarLayout_LiftOnScrollListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener"],
    (__sig, __args) => {
      if __sig == "onUpdate(FI)V" && __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_update(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AppBarLayout_LiftOnScrollListener::from_jobject(__proxy)
}
