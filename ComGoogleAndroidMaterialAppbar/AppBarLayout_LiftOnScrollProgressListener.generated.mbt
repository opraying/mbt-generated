///|
/// Definition for a callback to be invoked when the lift on scroll progress has changed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LiftOnScrollProgressListener>
/// java: com.google.android.material.appbar.AppBarLayout$LiftOnScrollProgressListener
pub struct AppBarLayout_LiftOnScrollProgressListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollProgressListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollProgressListener with fn from_jobject(
  obj,
) {
  AppBarLayout_LiftOnScrollProgressListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LiftOnScrollProgressListener with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollProgressListener",
  )
}

///|
pub impl Eq for AppBarLayout_LiftOnScrollProgressListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_LiftOnScrollProgressListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_LiftOnScrollProgressListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AppBarLayout_LiftOnScrollProgressListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_LiftOnScrollProgressListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAppBarLayout_LiftOnScrollProgressListener {
  fn as_app_bar_layout_lift_on_scroll_progress_listener(Self) -> AppBarLayout_LiftOnScrollProgressListener
}

///|
pub impl IsAppBarLayout_LiftOnScrollProgressListener for AppBarLayout_LiftOnScrollProgressListener with fn as_app_bar_layout_lift_on_scroll_progress_listener(
  self,
) {
  self
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with IsAppBarLayout_LiftOnScrollProgressListener::{
  as_app_bar_layout_lift_on_scroll_progress_listener,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_LiftOnScrollProgressListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LiftOnScrollProgressListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_lift_on_scroll_progress_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollProgressListener",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LiftOnScrollProgressListener#LiftOnScrollProgressListener()>
pub fn AppBarLayout_LiftOnScrollProgressListener::new() -> AppBarLayout_LiftOnScrollProgressListener {
  let made = m_app_bar_layout_lift_on_scroll_progress_listener__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_LiftOnScrollProgressListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LiftOnScrollProgressListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_bar_layout_lift_on_scroll_progress_listener__on_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LiftOnScrollProgressListener",
  b"onUpdate", b"(FIF)V", false,
)

///|
/// Update method called when the lift progress is updated.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LiftOnScrollProgressListener#onUpdate(float,%20int,%20float)>
pub fn AppBarLayout_LiftOnScrollProgressListener::on_update(
  self : AppBarLayout_LiftOnScrollProgressListener,
  elevation : Float,
  background_color : Int32,
  progress : Float,
) -> Unit {
  let args = m_app_bar_layout_lift_on_scroll_progress_listener__on_update.borrow_args(
    3,
  )
  args.set_f32(0, elevation)
  args.set_i32(1, background_color)
  args.set_f32(2, progress)
  m_app_bar_layout_lift_on_scroll_progress_listener__on_update.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_lift_on_scroll_progress_listener__on_update.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_LiftOnScrollProgressListener::cast(
  obj : T,
) -> AppBarLayout_LiftOnScrollProgressListener? {
  @JniRuntime.cast(obj.as_jobject())
}
