///|
/// A target collects the set of contextual information for a ScrollCaptureHandler discovered during a `View#dispatchScrollCaptureSearch scroll capture search`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget>
/// java: android.view.ScrollCaptureTarget
pub struct ScrollCaptureTarget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureTarget with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureTarget with fn from_jobject(
  obj,
) {
  ScrollCaptureTarget(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureTarget with fn static_class_name() {
  Some(b"android/view/ScrollCaptureTarget")
}

///|
pub impl Eq for ScrollCaptureTarget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollCaptureTarget with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollCaptureTarget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollCaptureTarget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollCaptureTarget with Eq::{equal, not_equal}

///|
pub extend ScrollCaptureTarget with Hash::{hash_combine, hash}

///|
pub extend ScrollCaptureTarget with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollCaptureTarget with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollCaptureTarget",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollCaptureTarget with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollCaptureTarget {
  fn as_scroll_capture_target(Self) -> ScrollCaptureTarget
}

///|
pub impl IsScrollCaptureTarget for ScrollCaptureTarget with fn as_scroll_capture_target(
  self,
) {
  self
}

///|
pub extend ScrollCaptureTarget with IsScrollCaptureTarget::{
  as_scroll_capture_target,
}

///|
pub impl @JavaLang.IsObject for ScrollCaptureTarget with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollCaptureTarget with @JavaLang.IsObject::{as_object}

///|
let m_scroll_capture_target__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getCallback", b"()Landroid/view/ScrollCaptureCallback;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getCallback()>
pub fn ScrollCaptureTarget::callback(
  self : ScrollCaptureTarget,
) -> ScrollCaptureCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__callback.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScrollCaptureCallback::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScrollCaptureCallback::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureTarget::callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__containing_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getContainingView", b"()Landroid/view/View;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getContainingView()>
pub fn ScrollCaptureTarget::containing_view(
  self : ScrollCaptureTarget,
) -> View raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__containing_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => View::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureTarget::containing_view_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getHint", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getHint()>
pub fn ScrollCaptureTarget::hint(
  self : ScrollCaptureTarget,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__hint.invoke_i32_0(self.0)
  value
}

///|
pub fn ScrollCaptureTarget::hint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__local_visible_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getLocalVisibleRect", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the visible bounds of the containing view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getLocalVisibleRect()>
pub fn ScrollCaptureTarget::local_visible_rect(
  self : ScrollCaptureTarget,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__local_visible_rect.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureTarget::local_visible_rect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"<init>", b"(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;Landroid/view/ScrollCaptureCallback;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#ScrollCaptureTarget(android.view.View,%20android.graphics.Rect,%20android.graphics.Point,%20android.view.ScrollCaptureCallback)>
pub fn[
  T0 : IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
  T3 : IsScrollCaptureCallback,
] ScrollCaptureTarget::new(
  scroll_target : T0,
  local_visible_rect : T1,
  position_in_window : T2,
  callback : T3,
) -> ScrollCaptureTarget raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_scroll_capture_target__new.borrow_args(4)
  let held0 = scroll_target.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = local_visible_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = position_in_window.as_point().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_scroll_capture_callback().as_jobject()
  args.set_obj(3, held3)
  let made = m_scroll_capture_target__new.invoke_new(args)
  m_scroll_capture_target__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ScrollCaptureTarget::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScrollCaptureTarget::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ScrollCaptureTarget::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__position_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getPositionInWindow", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getPositionInWindow()>
pub fn ScrollCaptureTarget::position_in_window(
  self : ScrollCaptureTarget,
) -> @AndroidGraphics.Point raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__position_in_window.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Point::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Point::from_jobject(obj)
  }
}

///|
pub fn ScrollCaptureTarget::position_in_window_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__scroll_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"getScrollBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#getScrollBounds()>
pub fn ScrollCaptureTarget::scroll_bounds(
  self : ScrollCaptureTarget,
) -> @AndroidGraphics.Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__scroll_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
pub fn ScrollCaptureTarget::scroll_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__set_scroll_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"setScrollBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Sets the scroll bounds rect to the intersection of provided rect and the current bounds of the `containing view`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#setScrollBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ScrollCaptureTarget::set_scroll_bounds(
  self : ScrollCaptureTarget,
  scroll_bounds : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match scroll_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  m_scroll_capture_target__set_scroll_bounds.invoke_void_obj(self.0, held0)
}

///|
pub fn ScrollCaptureTarget::set_scroll_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#toString()>
pub fn ScrollCaptureTarget::to_string_(
  self : ScrollCaptureTarget,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_scroll_capture_target__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn ScrollCaptureTarget::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_target__update_position_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureTarget", b"updatePositionInWindow", b"()V", false,
)

///|
/// Refresh the local visible bounds and its offset within the window, based on the current state of the `containing view`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureTarget#updatePositionInWindow()>
pub fn ScrollCaptureTarget::update_position_in_window(
  self : ScrollCaptureTarget,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_scroll_capture_target__update_position_in_window.invoke_void_0(self.0)
}

///|
pub fn ScrollCaptureTarget::update_position_in_window_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollCaptureTarget::cast(
  obj : T,
) -> ScrollCaptureTarget? {
  @JniRuntime.cast(obj.as_jobject())
}
