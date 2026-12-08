///|
/// Manages tracing of WebViews.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController>
/// java: android.webkit.TracingController
pub struct TracingController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracingController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracingController with fn from_jobject(obj) {
  TracingController(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracingController with fn static_class_name() {
  Some(b"android/webkit/TracingController")
}

///|
pub impl Eq for TracingController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracingController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracingController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracingController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracingController with Eq::{equal, not_equal}

///|
pub extend TracingController with Hash::{hash_combine, hash}

///|
pub extend TracingController with Show::{output, to_string}

///|
pub impl @debug.Debug for TracingController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TracingController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TracingController with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracingController {
  fn as_tracing_controller(Self) -> TracingController
}

///|
pub impl IsTracingController for TracingController with fn as_tracing_controller(
  self,
) {
  self
}

///|
pub extend TracingController with IsTracingController::{as_tracing_controller}

///|
pub impl @JavaLang.IsObject for TracingController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracingController with @JavaLang.IsObject::{as_object}

///|
let m_tracing_controller__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingController", b"getInstance", b"()Landroid/webkit/TracingController;",
  true,
)

///|
/// Returns the default TracingController instance.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController#getInstance()>
pub fn TracingController::instance() -> TracingController raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_controller__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      TracingController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TracingController::from_jobject(obj)
  }
}

///|
pub fn TracingController::instance_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_controller__is_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingController", b"isTracing", b"()Z", false,
)

///|
/// Returns whether the WebView framework is tracing.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController#isTracing()>
pub fn TracingController::is_tracing(
  self : TracingController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_controller__is_tracing.invoke_bool_0(self.0)
  value
}

///|
pub fn TracingController::is_tracing_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingController", b"<init>", b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController#TracingController()>
pub fn TracingController::new() -> TracingController raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_tracing_controller__new.invoke_new_0()
  match made {
    Some(obj) => TracingController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TracingController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TracingController::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_controller__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingController", b"start", b"(Landroid/webkit/TracingConfig;)V",
  false,
)

///|
/// Starts tracing all webviews.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController#start(android.webkit.TracingConfig)>
pub fn[T : IsTracingConfig] TracingController::start(
  self : TracingController,
  tracing_config : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_tracing_controller__start.invoke_void_obj(
    self.0,
    tracing_config.as_tracing_config().as_jobject(),
  )
}

///|
pub fn TracingController::start_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_controller__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingController", b"stop", b"(Ljava/io/OutputStream;Ljava/util/concurrent/Executor;)Z",
  false,
)

///|
/// Stops tracing and flushes tracing data to the specified outputStream.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingController#stop(java.io.OutputStream,%20java.util.concurrent.Executor)>
pub fn[T0 : @JavaIo.IsOutputStream, T1 : @JavaUtilConcurrent.IsExecutor] TracingController::stop(
  self : TracingController,
  output_stream : T0?,
  executor : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_tracing_controller__stop.borrow_args(2)
  let held0 = match output_stream {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_output_stream().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let value = m_tracing_controller__stop.invoke_bool(self.0, args)
  m_tracing_controller__stop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn TracingController::stop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] TracingController::cast(
  obj : T,
) -> TracingController? {
  @JniRuntime.cast(obj.as_jobject())
}
