///|
/// Represents a request for HTTP authentication.
/// Docs: <https://developer.android.com/reference/android/webkit/HttpAuthHandler>
/// java: android.webkit.HttpAuthHandler
pub struct HttpAuthHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpAuthHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpAuthHandler with fn from_jobject(obj) {
  HttpAuthHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpAuthHandler with fn static_class_name() {
  Some(b"android/webkit/HttpAuthHandler")
}

///|
pub impl Eq for HttpAuthHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpAuthHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpAuthHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpAuthHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpAuthHandler with Eq::{equal, not_equal}

///|
pub extend HttpAuthHandler with Hash::{hash_combine, hash}

///|
pub extend HttpAuthHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpAuthHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HttpAuthHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HttpAuthHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpAuthHandler {
  fn as_http_auth_handler(Self) -> HttpAuthHandler
}

///|
pub impl IsHttpAuthHandler for HttpAuthHandler with fn as_http_auth_handler(
  self,
) {
  self
}

///|
pub extend HttpAuthHandler with IsHttpAuthHandler::{as_http_auth_handler}

///|
pub impl @AndroidOs.IsHandler for HttpAuthHandler with fn as_handler(self) {
  @AndroidOs.Handler::from_jobject(self.0)
}

///|
pub extend HttpAuthHandler with @AndroidOs.IsHandler::{as_handler}

///|
pub impl @JavaLang.IsObject for HttpAuthHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpAuthHandler with @JavaLang.IsObject::{as_object}

///|
let m_http_auth_handler__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/HttpAuthHandler", b"cancel", b"()V", false,
)

///|
/// Instructs the WebView to cancel the authentication request.
/// Docs: <https://developer.android.com/reference/android/webkit/HttpAuthHandler#cancel()>
pub fn HttpAuthHandler::cancel(self : HttpAuthHandler) -> Unit {
  m_http_auth_handler__cancel.invoke_void_0(self.0)
}

///|
let m_http_auth_handler__proceed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/HttpAuthHandler", b"proceed", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Instructs the WebView to proceed with the authentication with the given credentials.
/// Docs: <https://developer.android.com/reference/android/webkit/HttpAuthHandler#proceed(java.lang.String,%20java.lang.String)>
pub fn HttpAuthHandler::proceed(
  self : HttpAuthHandler,
  username : String,
  password : String,
) -> Unit {
  let args = m_http_auth_handler__proceed.borrow_args(2)
  args.set_string(0, username)
  args.set_string(1, password)
  m_http_auth_handler__proceed.invoke_void(self.0, args)
  args.drop_locals()
  m_http_auth_handler__proceed.release_args()
}

///|
let m_http_auth_handler__use_http_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/HttpAuthHandler", b"useHttpAuthUsernamePassword", b"()Z", false,
)

///|
/// Gets whether the credentials stored for the current host (i.e.
/// Docs: <https://developer.android.com/reference/android/webkit/HttpAuthHandler#useHttpAuthUsernamePassword()>
pub fn HttpAuthHandler::use_http_auth_username_password(
  self : HttpAuthHandler,
) -> Bool {
  let value = m_http_auth_handler__use_http_auth_username_password.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpAuthHandler::cast(
  obj : T,
) -> HttpAuthHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Subclasses must implement this to receive messages.
/// Docs: <https://developer.android.com/reference/android/os/Handler#handleMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::handle_message(
  self : HttpAuthHandler,
  msg : T,
) -> Unit {
  self.as_handler().handle_message(msg)
}

///|
/// Handle system messages here.
/// Docs: <https://developer.android.com/reference/android/os/Handler#dispatchMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::dispatch_message(
  self : HttpAuthHandler,
  msg : T,
) -> Unit {
  self.as_handler().dispatch_message(msg)
}

///|
/// Returns a string representing the name of the specified message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#getMessageName(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::get_message_name(
  self : HttpAuthHandler,
  message : T,
) -> String {
  self.as_handler().get_message_name(message)
}

///|
/// Returns a new `android.os.Message Message` from the global message pool.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage()>
pub fn HttpAuthHandler::obtain_message(
  self : HttpAuthHandler,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message()
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what member of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int)>
pub fn HttpAuthHandler::obtain_message_int(
  self : HttpAuthHandler,
  what : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int(what)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what and obj members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpAuthHandler::obtain_message_int_object(
  self : HttpAuthHandler,
  what : Int32,
  obj : T?,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_object(what, obj)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, arg1 and arg2 members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int)>
pub fn HttpAuthHandler::obtain_message_int_int_int(
  self : HttpAuthHandler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_int_int(what, arg1, arg2)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, obj, arg1,and arg2 values on the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpAuthHandler::obtain_message_int_int_int_object(
  self : HttpAuthHandler,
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
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::post(
  self : HttpAuthHandler,
  r : T,
) -> Bool {
  self.as_handler().post(r)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::post_at_time(
  self : HttpAuthHandler,
  r : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time(r, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] HttpAuthHandler::post_at_time_object_long(
  self : HttpAuthHandler,
  r : T0,
  token : T1?,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time_object_long(r, token, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::post_delayed(
  self : HttpAuthHandler,
  r : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().post_delayed(r, delay_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] HttpAuthHandler::post_delayed_object_long(
  self : HttpAuthHandler,
  r : T0,
  token : T1?,
  delay_millis : Int64,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().post_delayed_object_long(r, token, delay_millis)
}

///|
/// Posts a message to an object that implements Runnable.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtFrontOfQueue(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::post_at_front_of_queue(
  self : HttpAuthHandler,
  r : T,
) -> Bool {
  self.as_handler().post_at_front_of_queue(r)
}

///|
/// Remove any pending posts of Runnable r that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::remove_callbacks(
  self : HttpAuthHandler,
  r : T,
) -> Unit {
  self.as_handler().remove_callbacks(r)
}

///|
/// Remove any pending posts of Runnable r with Object token that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] HttpAuthHandler::remove_callbacks_object(
  self : HttpAuthHandler,
  r : T0,
  token : T1?,
) -> Unit {
  self.as_handler().remove_callbacks_object(r, token)
}

///|
/// Pushes a message onto the end of the message queue after all pending messages before the current time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::send_message(
  self : HttpAuthHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message(msg)
}

///|
/// Sends a Message containing only the what value.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessage(int)>
pub fn HttpAuthHandler::send_empty_message(
  self : HttpAuthHandler,
  what : Int32,
) -> Bool {
  self.as_handler().send_empty_message(what)
}

///|
/// Sends a Message containing only the what value, to be delivered after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageDelayed(int,%20long)>
pub fn HttpAuthHandler::send_empty_message_delayed(
  self : HttpAuthHandler,
  what : Int32,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_delayed(what, delay_millis)
}

///|
/// Sends a Message containing only the what value, to be delivered at a specific time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageAtTime(int,%20long)>
pub fn HttpAuthHandler::send_empty_message_at_time(
  self : HttpAuthHandler,
  what : Int32,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_at_time(what, uptime_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before (current time + delayMillis).
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageDelayed(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::send_message_delayed(
  self : HttpAuthHandler,
  msg : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_message_delayed(msg, delay_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before the absolute time (in milliseconds) uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtTime(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::send_message_at_time(
  self : HttpAuthHandler,
  msg : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_message_at_time(msg, uptime_millis)
}

///|
/// Enqueue a message at the front of the message queue, to be processed on the next iteration of the message loop.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtFrontOfQueue(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] HttpAuthHandler::send_message_at_front_of_queue(
  self : HttpAuthHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message_at_front_of_queue(msg)
}

///|
/// Remove any pending posts of messages with code 'what' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int)>
pub fn HttpAuthHandler::remove_messages(
  self : HttpAuthHandler,
  what : Int32,
) -> Unit {
  self.as_handler().remove_messages(what)
}

///|
/// Remove any pending posts of messages with code 'what' and whose obj is 'object' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpAuthHandler::remove_messages_object(
  self : HttpAuthHandler,
  what : Int32,
  object : T?,
) -> Unit {
  self.as_handler().remove_messages_object(what, object)
}

///|
/// Remove any pending posts of callbacks and sent messages whose obj is token.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacksAndMessages(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpAuthHandler::remove_callbacks_and_messages(
  self : HttpAuthHandler,
  token : T?,
) -> Unit {
  self.as_handler().remove_callbacks_and_messages(token)
}

///|
/// Check if there are any pending posts of messages with code 'what' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int)>
pub fn HttpAuthHandler::has_messages(
  self : HttpAuthHandler,
  what : Int32,
) -> Bool {
  self.as_handler().has_messages(what)
}

///|
/// Check if there are any pending posts of messages with code 'what' and whose obj is 'object' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpAuthHandler::has_messages_object(
  self : HttpAuthHandler,
  what : Int32,
  object : T?,
) -> Bool {
  self.as_handler().has_messages_object(what, object)
}

///|
/// Check if there are any pending posts of messages with callback r in the message queue.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] HttpAuthHandler::has_callbacks(
  self : HttpAuthHandler,
  r : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().has_callbacks(r)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#getLooper()>
pub fn HttpAuthHandler::looper(self : HttpAuthHandler) -> @AndroidOs.Looper {
  self.as_handler().looper()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] HttpAuthHandler::dump(
  self : HttpAuthHandler,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_handler().dump(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#toString()>
pub fn HttpAuthHandler::to_string_(self : HttpAuthHandler) -> String? {
  self.as_handler().to_string_()
}
