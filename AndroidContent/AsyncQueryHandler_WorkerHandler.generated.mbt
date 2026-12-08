///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerHandler>
/// java: android.content.AsyncQueryHandler$WorkerHandler
pub struct AsyncQueryHandler_WorkerHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerHandler with fn from_jobject(
  obj,
) {
  AsyncQueryHandler_WorkerHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerHandler with fn static_class_name() {
  Some(b"android/content/AsyncQueryHandler$WorkerHandler")
}

///|
pub impl Eq for AsyncQueryHandler_WorkerHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncQueryHandler_WorkerHandler with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncQueryHandler_WorkerHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncQueryHandler_WorkerHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncQueryHandler_WorkerHandler with Eq::{equal, not_equal}

///|
pub extend AsyncQueryHandler_WorkerHandler with Hash::{hash_combine, hash}

///|
pub extend AsyncQueryHandler_WorkerHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncQueryHandler_WorkerHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncQueryHandler_WorkerHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncQueryHandler_WorkerHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncQueryHandler_WorkerHandler {
  fn as_async_query_handler_worker_handler(Self) -> AsyncQueryHandler_WorkerHandler
}

///|
pub impl IsAsyncQueryHandler_WorkerHandler for AsyncQueryHandler_WorkerHandler with fn as_async_query_handler_worker_handler(
  self,
) {
  self
}

///|
pub extend AsyncQueryHandler_WorkerHandler with IsAsyncQueryHandler_WorkerHandler::{
  as_async_query_handler_worker_handler,
}

///|
pub impl @AndroidOs.IsHandler for AsyncQueryHandler_WorkerHandler with fn as_handler(
  self,
) {
  @AndroidOs.Handler::from_jobject(self.0)
}

///|
pub extend AsyncQueryHandler_WorkerHandler with @AndroidOs.IsHandler::{
  as_handler,
}

///|
pub impl @JavaLang.IsObject for AsyncQueryHandler_WorkerHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncQueryHandler_WorkerHandler with @JavaLang.IsObject::{as_object}

///|
let m_async_query_handler_worker_handler__handle_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler$WorkerHandler", b"handleMessage", b"(Landroid/os/Message;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerHandler#handleMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::handle_message(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
) -> Unit {
  m_async_query_handler_worker_handler__handle_message.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_async_query_handler_worker_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler$WorkerHandler", b"<init>", b"(Landroid/content/AsyncQueryHandler;Landroid/os/Looper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerHandler#WorkerHandler(android.content.AsyncQueryHandler,%20android.os.Looper)>
pub fn[T0 : IsAsyncQueryHandler, T1 : @AndroidOs.IsLooper] AsyncQueryHandler_WorkerHandler::new(
  arg0 : T0,
  looper : T1,
) -> AsyncQueryHandler_WorkerHandler {
  let args = m_async_query_handler_worker_handler__new.borrow_args(2)
  let held0 = arg0.as_async_query_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = looper.as_looper().as_jobject()
  args.set_obj(1, held1)
  let made = m_async_query_handler_worker_handler__new.invoke_new(args)
  m_async_query_handler_worker_handler__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AsyncQueryHandler_WorkerHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncQueryHandler_WorkerHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncQueryHandler_WorkerHandler::cast(
  obj : T,
) -> AsyncQueryHandler_WorkerHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Handle system messages here.
/// Docs: <https://developer.android.com/reference/android/os/Handler#dispatchMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::dispatch_message(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
) -> Unit {
  self.as_handler().dispatch_message(msg)
}

///|
/// Returns a string representing the name of the specified message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#getMessageName(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::get_message_name(
  self : AsyncQueryHandler_WorkerHandler,
  message : T,
) -> String {
  self.as_handler().get_message_name(message)
}

///|
/// Returns a new `android.os.Message Message` from the global message pool.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage()>
pub fn AsyncQueryHandler_WorkerHandler::obtain_message(
  self : AsyncQueryHandler_WorkerHandler,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message()
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what member of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int)>
pub fn AsyncQueryHandler_WorkerHandler::obtain_message_int(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int(what)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what and obj members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::obtain_message_int_object(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  obj : T?,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_object(what, obj)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, arg1 and arg2 members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int)>
pub fn AsyncQueryHandler_WorkerHandler::obtain_message_int_int_int(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_int_int(what, arg1, arg2)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, obj, arg1,and arg2 values on the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::obtain_message_int_int_int_object(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
  obj : T?,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_int_int_object(what, arg1, arg2, obj)
}

///|
/// Causes the Runnable r to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::post(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
) -> Bool {
  self.as_handler().post(r)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::post_at_time(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time(r, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::post_at_time_object_long(
  self : AsyncQueryHandler_WorkerHandler,
  r : T0,
  token : T1?,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time_object_long(r, token, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::post_delayed(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().post_delayed(r, delay_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::post_delayed_object_long(
  self : AsyncQueryHandler_WorkerHandler,
  r : T0,
  token : T1?,
  delay_millis : Int64,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().post_delayed_object_long(r, token, delay_millis)
}

///|
/// Posts a message to an object that implements Runnable.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtFrontOfQueue(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::post_at_front_of_queue(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
) -> Bool {
  self.as_handler().post_at_front_of_queue(r)
}

///|
/// Remove any pending posts of Runnable r that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::remove_callbacks(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
) -> Unit {
  self.as_handler().remove_callbacks(r)
}

///|
/// Remove any pending posts of Runnable r with Object token that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::remove_callbacks_object(
  self : AsyncQueryHandler_WorkerHandler,
  r : T0,
  token : T1?,
) -> Unit {
  self.as_handler().remove_callbacks_object(r, token)
}

///|
/// Pushes a message onto the end of the message queue after all pending messages before the current time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::send_message(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message(msg)
}

///|
/// Sends a Message containing only the what value.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessage(int)>
pub fn AsyncQueryHandler_WorkerHandler::send_empty_message(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
) -> Bool {
  self.as_handler().send_empty_message(what)
}

///|
/// Sends a Message containing only the what value, to be delivered after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageDelayed(int,%20long)>
pub fn AsyncQueryHandler_WorkerHandler::send_empty_message_delayed(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_delayed(what, delay_millis)
}

///|
/// Sends a Message containing only the what value, to be delivered at a specific time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageAtTime(int,%20long)>
pub fn AsyncQueryHandler_WorkerHandler::send_empty_message_at_time(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_at_time(what, uptime_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before (current time + delayMillis).
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageDelayed(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::send_message_delayed(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_message_delayed(msg, delay_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before the absolute time (in milliseconds) uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtTime(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::send_message_at_time(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_message_at_time(msg, uptime_millis)
}

///|
/// Enqueue a message at the front of the message queue, to be processed on the next iteration of the message loop.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtFrontOfQueue(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler_WorkerHandler::send_message_at_front_of_queue(
  self : AsyncQueryHandler_WorkerHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message_at_front_of_queue(msg)
}

///|
/// Remove any pending posts of messages with code 'what' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int)>
pub fn AsyncQueryHandler_WorkerHandler::remove_messages(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
) -> Unit {
  self.as_handler().remove_messages(what)
}

///|
/// Remove any pending posts of messages with code 'what' and whose obj is 'object' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::remove_messages_object(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  object : T?,
) -> Unit {
  self.as_handler().remove_messages_object(what, object)
}

///|
/// Remove any pending posts of callbacks and sent messages whose obj is token.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacksAndMessages(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::remove_callbacks_and_messages(
  self : AsyncQueryHandler_WorkerHandler,
  token : T?,
) -> Unit {
  self.as_handler().remove_callbacks_and_messages(token)
}

///|
/// Check if there are any pending posts of messages with code 'what' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int)>
pub fn AsyncQueryHandler_WorkerHandler::has_messages(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
) -> Bool {
  self.as_handler().has_messages(what)
}

///|
/// Check if there are any pending posts of messages with code 'what' and whose obj is 'object' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler_WorkerHandler::has_messages_object(
  self : AsyncQueryHandler_WorkerHandler,
  what : Int32,
  object : T?,
) -> Bool {
  self.as_handler().has_messages_object(what, object)
}

///|
/// Check if there are any pending posts of messages with callback r in the message queue.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler_WorkerHandler::has_callbacks(
  self : AsyncQueryHandler_WorkerHandler,
  r : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().has_callbacks(r)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#getLooper()>
pub fn AsyncQueryHandler_WorkerHandler::looper(
  self : AsyncQueryHandler_WorkerHandler,
) -> @AndroidOs.Looper {
  self.as_handler().looper()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] AsyncQueryHandler_WorkerHandler::dump(
  self : AsyncQueryHandler_WorkerHandler,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_handler().dump(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#toString()>
pub fn AsyncQueryHandler_WorkerHandler::to_string_(
  self : AsyncQueryHandler_WorkerHandler,
) -> String? {
  self.as_handler().to_string_()
}
