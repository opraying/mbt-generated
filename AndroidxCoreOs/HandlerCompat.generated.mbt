///|
/// Helper for accessing features in `Handler`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerCompat>
/// java: androidx.core.os.HandlerCompat
pub struct HandlerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandlerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandlerCompat with fn from_jobject(obj) {
  HandlerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandlerCompat with fn static_class_name() {
  Some(b"androidx/core/os/HandlerCompat")
}

///|
pub impl Eq for HandlerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandlerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandlerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandlerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandlerCompat with Eq::{equal, not_equal}

///|
pub extend HandlerCompat with Hash::{hash_combine, hash}

///|
pub extend HandlerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for HandlerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HandlerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HandlerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandlerCompat {
  fn as_handler_compat(Self) -> HandlerCompat
}

///|
pub impl IsHandlerCompat for HandlerCompat with fn as_handler_compat(self) {
  self
}

///|
pub extend HandlerCompat with IsHandlerCompat::{as_handler_compat}

///|
pub impl @JavaLang.IsObject for HandlerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandlerCompat with @JavaLang.IsObject::{as_object}

///|
let m_handler_compat__create_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerCompat", b"createAsync", b"(Landroid/os/Looper;)Landroid/os/Handler;",
  true,
)

///|
/// Create a new Handler whose posted messages and runnables are not subject to synchronization barriers such as display vsync.
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerCompat#createAsync(android.os.Looper)>
pub fn[T : @AndroidOs.IsLooper] HandlerCompat::create_async(
  looper : T,
) -> @AndroidOs.Handler {
  let value = m_handler_compat__create_async.invoke_static_obj_obj(
    looper.as_looper().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_handler_compat__create_async_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerCompat", b"createAsync", b"(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroid/os/Handler;",
  true,
)

///|
/// Create a new Handler whose posted messages and runnables are not subject to synchronization barriers such as display vsync.
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerCompat#createAsync(android.os.Looper,%20android.os.Handler.Callback)>
pub fn[T0 : @AndroidOs.IsLooper, T1 : @AndroidOs.IsHandler_Callback] HandlerCompat::create_async_callback(
  looper : T0,
  callback : T1,
) -> @AndroidOs.Handler {
  let args = m_handler_compat__create_async_callback.borrow_args(2)
  let held0 = looper.as_looper().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_handler_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_handler_compat__create_async_callback.invoke_static_obj(args)
  m_handler_compat__create_async_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_handler_compat__has_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerCompat", b"hasCallbacks", b"(Landroid/os/Handler;Ljava/lang/Runnable;)Z",
  true,
)

///|
/// Checks if there are any pending posts of messages with callback `r` in the message queue.
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerCompat#hasCallbacks(android.os.Handler,%20java.lang.Runnable)>
pub fn[T0 : @AndroidOs.IsHandler, T1 : @JavaLang.IsRunnable] HandlerCompat::has_callbacks(
  handler : T0,
  r : T1,
) -> Bool {
  let args = m_handler_compat__has_callbacks.borrow_args(2)
  let held0 = handler.as_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_runnable().as_jobject()
  args.set_obj(1, held1)
  let value = m_handler_compat__has_callbacks.invoke_static_bool(args)
  m_handler_compat__has_callbacks.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_handler_compat__post_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HandlerCompat", b"postDelayed", b"(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Object;J)Z",
  true,
)

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/androidx/core/os/HandlerCompat#postDelayed(android.os.Handler,%20java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[
  T0 : @AndroidOs.IsHandler,
  T1 : @JavaLang.IsRunnable,
  T2 : @JavaLang.IsObject,
] HandlerCompat::post_delayed(
  handler : T0,
  r : T1,
  token : T2,
  delay_millis : Int64,
) -> Bool {
  let args = m_handler_compat__post_delayed.borrow_args(4)
  let held0 = handler.as_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = r.as_runnable().as_jobject()
  args.set_obj(1, held1)
  let held2 = token.as_object().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, delay_millis)
  let value = m_handler_compat__post_delayed.invoke_static_bool(args)
  m_handler_compat__post_delayed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HandlerCompat::cast(
  obj : T,
) -> HandlerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
