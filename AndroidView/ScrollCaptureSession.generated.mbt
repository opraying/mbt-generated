///|
/// A session represents the scope of interaction between a `ScrollCaptureCallback` and the system during an active scroll capture operation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureSession>
/// java: android.view.ScrollCaptureSession
pub struct ScrollCaptureSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureSession with fn from_jobject(
  obj,
) {
  ScrollCaptureSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureSession with fn static_class_name() {
  Some(b"android/view/ScrollCaptureSession")
}

///|
pub impl Eq for ScrollCaptureSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollCaptureSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollCaptureSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollCaptureSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollCaptureSession with Eq::{equal, not_equal}

///|
pub extend ScrollCaptureSession with Hash::{hash_combine, hash}

///|
pub extend ScrollCaptureSession with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollCaptureSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollCaptureSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollCaptureSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollCaptureSession {
  fn as_scroll_capture_session(Self) -> ScrollCaptureSession
}

///|
pub impl IsScrollCaptureSession for ScrollCaptureSession with fn as_scroll_capture_session(
  self,
) {
  self
}

///|
pub extend ScrollCaptureSession with IsScrollCaptureSession::{
  as_scroll_capture_session,
}

///|
pub impl @JavaLang.IsObject for ScrollCaptureSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollCaptureSession with @JavaLang.IsObject::{as_object}

///|
let m_scroll_capture_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureSession", b"<init>", b"(Landroid/view/Surface;Landroid/graphics/Rect;Landroid/graphics/Point;)V",
  false,
)

///|
/// Constructs a new session instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureSession#ScrollCaptureSession(android.view.Surface,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[
  T0 : IsSurface,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
] ScrollCaptureSession::new(
  surface : T0,
  scroll_bounds : T1,
  position_in_window : T2,
) -> ScrollCaptureSession raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_scroll_capture_session__new.borrow_args(3)
  let held0 = surface.as_surface().as_jobject()
  args.set_obj(0, held0)
  let held1 = scroll_bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = position_in_window.as_point().as_jobject()
  args.set_obj(2, held2)
  let made = m_scroll_capture_session__new.invoke_new(args)
  m_scroll_capture_session__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ScrollCaptureSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScrollCaptureSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ScrollCaptureSession::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_session__position_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureSession", b"getPositionInWindow", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Returns the offset of `scroll bounds` within the window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureSession#getPositionInWindow()>
pub fn ScrollCaptureSession::position_in_window(
  self : ScrollCaptureSession,
) -> @AndroidGraphics.Point raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_session__position_in_window.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureSession::position_in_window_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_session__scroll_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureSession", b"getScrollBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the `scroll bounds`, as provided by `ScrollCaptureCallback#onScrollCaptureSearch`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureSession#getScrollBounds()>
pub fn ScrollCaptureSession::scroll_bounds(
  self : ScrollCaptureSession,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_session__scroll_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureSession::scroll_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_session__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureSession", b"getSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Returns a BufferQueue in the form of a `Surface` for transfer of image buffers.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureSession#getSurface()>
pub fn ScrollCaptureSession::surface(
  self : ScrollCaptureSession,
) -> Surface raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_session__surface.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Surface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Surface::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureSession::surface_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollCaptureSession::cast(
  obj : T,
) -> ScrollCaptureSession? {
  @JniRuntime.cast(obj.as_jobject())
}
