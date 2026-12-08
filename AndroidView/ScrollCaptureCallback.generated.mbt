///|
/// A ScrollCaptureCallback is responsible for providing rendered snapshots of scrolling content for the scroll capture system.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureCallback>
/// java: android.view.ScrollCaptureCallback
pub struct ScrollCaptureCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureCallback with fn from_jobject(
  obj,
) {
  ScrollCaptureCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollCaptureCallback with fn static_class_name() {
  Some(b"android/view/ScrollCaptureCallback")
}

///|
pub impl Eq for ScrollCaptureCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollCaptureCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollCaptureCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollCaptureCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollCaptureCallback with Eq::{equal, not_equal}

///|
pub extend ScrollCaptureCallback with Hash::{hash_combine, hash}

///|
pub extend ScrollCaptureCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollCaptureCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollCaptureCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollCaptureCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollCaptureCallback {
  fn as_scroll_capture_callback(Self) -> ScrollCaptureCallback
}

///|
pub impl IsScrollCaptureCallback for ScrollCaptureCallback with fn as_scroll_capture_callback(
  self,
) {
  self
}

///|
pub extend ScrollCaptureCallback with IsScrollCaptureCallback::{
  as_scroll_capture_callback,
}

///|
pub impl @JavaLang.IsObject for ScrollCaptureCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollCaptureCallback with @JavaLang.IsObject::{as_object}

///|
let m_scroll_capture_callback__on_scroll_capture_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureCallback", b"onScrollCaptureEnd", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Signals that capture has ended.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureCallback#onScrollCaptureEnd(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ScrollCaptureCallback::on_scroll_capture_end(
  self : ScrollCaptureCallback,
  on_ready : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_scroll_capture_callback__on_scroll_capture_end.invoke_void_obj(
    self.0,
    on_ready.as_runnable().as_jobject(),
  )
}

///|
pub fn ScrollCaptureCallback::on_scroll_capture_end_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_callback__on_scroll_capture_image_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureCallback", b"onScrollCaptureImageRequest", b"(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Landroid/graphics/Rect;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// An image capture has been requested from the scrolling content.
/// signature: (Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Landroid/graphics/Rect;Ljava/util/function/Consumer<Landroid/graphics/Rect;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureCallback#onScrollCaptureImageRequest(android.view.ScrollCaptureSession,%20android.os.CancellationSignal,%20android.graphics.Rect,%20java.util.function.Consumer)>
pub fn[
  T0 : IsScrollCaptureSession,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @AndroidGraphics.IsRect,
  T3 : @JavaUtilFunction.IsConsumer,
] ScrollCaptureCallback::on_scroll_capture_image_request(
  self : ScrollCaptureCallback,
  session : T0,
  signal : T1,
  capture_area : T2,
  on_complete : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_scroll_capture_callback__on_scroll_capture_image_request.borrow_args(
    4,
  )
  let held0 = session.as_scroll_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(1, held1)
  let held2 = capture_area.as_rect().as_jobject()
  args.set_obj(2, held2)
  let held3 = on_complete.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_scroll_capture_callback__on_scroll_capture_image_request.invoke_void(
    self.0,
    args,
  )
  m_scroll_capture_callback__on_scroll_capture_image_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn ScrollCaptureCallback::on_scroll_capture_image_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_callback__on_scroll_capture_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureCallback", b"onScrollCaptureSearch", b"(Landroid/os/CancellationSignal;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// The system is searching for the appropriate scrolling container to capture and would like to know the size and position of scrolling content handled by this callback.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Landroid/graphics/Rect;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureCallback#onScrollCaptureSearch(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] ScrollCaptureCallback::on_scroll_capture_search(
  self : ScrollCaptureCallback,
  signal : T0,
  on_ready : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_scroll_capture_callback__on_scroll_capture_search.invoke_void_obj_obj(
    self.0,
    signal.as_cancellation_signal().as_jobject(),
    on_ready.as_consumer().as_jobject(),
  )
}

///|
pub fn ScrollCaptureCallback::on_scroll_capture_search_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_scroll_capture_callback__on_scroll_capture_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScrollCaptureCallback", b"onScrollCaptureStart", b"(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Scroll Capture has selected this callback to provide the scrolling image content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ScrollCaptureCallback#onScrollCaptureStart(android.view.ScrollCaptureSession,%20android.os.CancellationSignal,%20java.lang.Runnable)>
pub fn[
  T0 : IsScrollCaptureSession,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaLang.IsRunnable,
] ScrollCaptureCallback::on_scroll_capture_start(
  self : ScrollCaptureCallback,
  session : T0,
  signal : T1,
  on_ready : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_scroll_capture_callback__on_scroll_capture_start.borrow_args(3)
  let held0 = session.as_scroll_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = signal.as_cancellation_signal().as_jobject()
  args.set_obj(1, held1)
  let held2 = on_ready.as_runnable().as_jobject()
  args.set_obj(2, held2)
  m_scroll_capture_callback__on_scroll_capture_start.invoke_void(self.0, args)
  m_scroll_capture_callback__on_scroll_capture_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ScrollCaptureCallback::on_scroll_capture_start_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollCaptureCallback::cast(
  obj : T,
) -> ScrollCaptureCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
