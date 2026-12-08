///|
/// Utility class for adding a View hierarchy to a `SurfaceControl`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost>
/// java: android.view.SurfaceControlViewHost
pub struct SurfaceControlViewHost(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost with fn from_jobject(
  obj,
) {
  SurfaceControlViewHost(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlViewHost with fn static_class_name() {
  Some(b"android/view/SurfaceControlViewHost")
}

///|
pub impl Eq for SurfaceControlViewHost with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControlViewHost with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControlViewHost with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControlViewHost with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControlViewHost with Eq::{equal, not_equal}

///|
pub extend SurfaceControlViewHost with Hash::{hash_combine, hash}

///|
pub extend SurfaceControlViewHost with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControlViewHost with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceControlViewHost",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControlViewHost with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControlViewHost {
  fn as_surface_control_view_host(Self) -> SurfaceControlViewHost
}

///|
pub impl IsSurfaceControlViewHost for SurfaceControlViewHost with fn as_surface_control_view_host(
  self,
) {
  self
}

///|
pub extend SurfaceControlViewHost with IsSurfaceControlViewHost::{
  as_surface_control_view_host,
}

///|
pub impl @JavaLang.IsObject for SurfaceControlViewHost with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControlViewHost with @JavaLang.IsObject::{as_object}

///|
let m_surface_control_view_host__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"finalize", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#finalize()>
pub fn SurfaceControlViewHost::finalize(
  self : SurfaceControlViewHost,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn SurfaceControlViewHost::finalize_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"<init>", b"(Landroid/content/Context;Landroid/view/Display;Landroid/os/IBinder;)V",
  false,
)

///|
/// Construct a new SurfaceControlViewHost.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#SurfaceControlViewHost(android.content.Context,%20android.view.Display,%20android.os.IBinder)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsDisplay,
  T2 : @AndroidOs.IsIBinder,
] SurfaceControlViewHost::new(
  context : T0,
  display : T1,
  host_token : T2?,
) -> SurfaceControlViewHost raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_surface_control_view_host__new.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let held2 = match host_token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_i_binder().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_surface_control_view_host__new.invoke_new(args)
  m_surface_control_view_host__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SurfaceControlViewHost::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControlViewHost::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SurfaceControlViewHost::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__new_input_transfer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"<init>", b"(Landroid/content/Context;Landroid/view/Display;Landroid/window/InputTransferToken;)V",
  false,
)

///|
/// Construct a new SurfaceControlViewHost.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#SurfaceControlViewHost(android.content.Context,%20android.view.Display,%20android.window.InputTransferToken)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsDisplay,
  T2 : @AndroidWindow.IsInputTransferToken,
] SurfaceControlViewHost::new_input_transfer_token(
  context : T0,
  display : T1,
  host_input_transfer_token : T2?,
) -> SurfaceControlViewHost raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_surface_control_view_host__new_input_transfer_token.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let held2 = match host_input_transfer_token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_transfer_token().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_surface_control_view_host__new_input_transfer_token.invoke_new(
    args,
  )
  m_surface_control_view_host__new_input_transfer_token.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SurfaceControlViewHost::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControlViewHost::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SurfaceControlViewHost::new_input_transfer_token_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_surface_control_view_host__relayout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"relayout", b"(II)V", false,
)

///|
/// Modify the size of the root view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#relayout(int,%20int)>
pub fn SurfaceControlViewHost::relayout(
  self : SurfaceControlViewHost,
  width : Int32,
  height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host__relayout.invoke_void_i32_i32(
    self.0,
    width,
    height,
  )
}

///|
pub fn SurfaceControlViewHost::relayout_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"release", b"()V", false,
)

///|
/// Trigger the tear down of the embedded view hierarchy and release the SurfaceControl.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#release()>
pub fn SurfaceControlViewHost::release(
  self : SurfaceControlViewHost,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host__release.invoke_void_0(self.0)
}

///|
pub fn SurfaceControlViewHost::release_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__set_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"setView", b"(Landroid/view/View;II)V",
  false,
)

///|
/// Set the root view of the SurfaceControlViewHost.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#setView(android.view.View,%20int,%20int)>
pub fn[T : IsView] SurfaceControlViewHost::set_view(
  self : SurfaceControlViewHost,
  view : T,
  width : Int32,
  height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_surface_control_view_host__set_view.invoke_void_obj_i32_i32(
    self.0,
    view.as_view().as_jobject(),
    width,
    height,
  )
}

///|
pub fn SurfaceControlViewHost::set_view_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__surface_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"getSurfacePackage", b"()Landroid/view/SurfaceControlViewHost$SurfacePackage;",
  false,
)

///|
/// Return a SurfacePackage for the root SurfaceControl of the embedded hierarchy.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#getSurfacePackage()>
pub fn SurfaceControlViewHost::surface_package(
  self : SurfaceControlViewHost,
) -> SurfaceControlViewHost_SurfacePackage? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_surface_control_view_host__surface_package.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SurfaceControlViewHost_SurfacePackage::from_jobject(obj))
  }
}

///|
pub fn SurfaceControlViewHost::surface_package_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface_control_view_host__transfer_touch_gesture_to_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"transferTouchGestureToHost", b"()Z",
  false,
)

///|
/// Transfer the currently in progress touch gesture to the parent (if any) of this SurfaceControlViewHost.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#transferTouchGestureToHost()>
pub fn SurfaceControlViewHost::transfer_touch_gesture_to_host(
  self : SurfaceControlViewHost,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_surface_control_view_host__transfer_touch_gesture_to_host.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn SurfaceControlViewHost::transfer_touch_gesture_to_host_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_control_view_host__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlViewHost", b"getView", b"()Landroid/view/View;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlViewHost#getView()>
pub fn SurfaceControlViewHost::view(
  self : SurfaceControlViewHost,
) -> View? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_surface_control_view_host__view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn SurfaceControlViewHost::view_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControlViewHost::cast(
  obj : T,
) -> SurfaceControlViewHost? {
  @JniRuntime.cast(obj.as_jobject())
}
