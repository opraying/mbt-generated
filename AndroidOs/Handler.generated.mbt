///|
/// A Handler allows you to send and process `Message` and Runnable objects associated with a thread's `MessageQueue`.
/// Docs: <https://developer.android.com/reference/android/os/Handler>
/// java: android.os.Handler
pub struct Handler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Handler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Handler with fn from_jobject(obj) {
  Handler(obj)
}

///|
pub impl @JniRuntime.JavaObject for Handler with fn static_class_name() {
  Some(b"android/os/Handler")
}

///|
pub impl Eq for Handler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Handler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Handler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Handler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Handler with Eq::{equal, not_equal}

///|
pub extend Handler with Hash::{hash_combine, hash}

///|
pub extend Handler with Show::{output, to_string}

///|
pub impl @debug.Debug for Handler with fn to_repr(self) {
  @debug.Repr::opaque_("Handler", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Handler with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandler {
  fn as_handler(Self) -> Handler
}

///|
pub impl IsHandler for Handler with fn as_handler(self) {
  self
}

///|
pub extend Handler with IsHandler::{as_handler}

///|
pub impl @JavaLang.IsObject for Handler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Handler with @JavaLang.IsObject::{as_object}

///|
let m_handler__create_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"createAsync", b"(Landroid/os/Looper;)Landroid/os/Handler;",
  true,
)

///|
/// Create a new Handler whose posted messages and runnables are not subject to synchronization barriers such as display vsync.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#createAsync(android.os.Looper)>
pub fn[T : IsLooper] Handler::create_async(
  looper : T,
) -> Handler raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_handler__create_async.invoke_static_obj_obj(
    looper.as_looper().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Handler::from_jobject(obj)
  }
}

///|
pub fn Handler::create_async_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_handler__create_async_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"createAsync", b"(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroid/os/Handler;",
  true,
)

///|
/// Create a new Handler whose posted messages and runnables are not subject to synchronization barriers such as display vsync.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#createAsync(android.os.Looper,%20android.os.Handler.Callback)>
pub fn[T0 : IsLooper, T1 : IsHandler_Callback] Handler::create_async_callback(
  looper : T0,
  callback : T1,
) -> Handler raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_handler__create_async_callback.borrow_args(2)
  let held0 = looper.as_looper().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_handler_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_handler__create_async_callback.invoke_static_obj(args)
  m_handler__create_async_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Handler::from_jobject(obj)
  }
}

///|
pub fn Handler::create_async_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_handler__dispatch_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"dispatchMessage", b"(Landroid/os/Message;)V", false,
)

///|
/// Handle system messages here.
/// Docs: <https://developer.android.com/reference/android/os/Handler#dispatchMessage(android.os.Message)>
pub fn[T : IsMessage] Handler::dispatch_message(
  self : Handler,
  msg : T,
) -> Unit {
  m_handler__dispatch_message.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_handler__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] Handler::dump(
  self : Handler,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_handler__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_handler__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_handler__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_handler__get_message_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"getMessageName", b"(Landroid/os/Message;)Ljava/lang/String;",
  false,
)

///|
/// Returns a string representing the name of the specified message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#getMessageName(android.os.Message)>
pub fn[T : IsMessage] Handler::get_message_name(
  self : Handler,
  message : T,
) -> String {
  let value = m_handler__get_message_name.invoke_string_obj(
    self.0,
    message.as_message().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_handler__handle_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"handleMessage", b"(Landroid/os/Message;)V", false,
)

///|
/// Subclasses must implement this to receive messages.
/// Docs: <https://developer.android.com/reference/android/os/Handler#handleMessage(android.os.Message)>
pub fn[T : IsMessage] Handler::handle_message(self : Handler, msg : T) -> Unit {
  m_handler__handle_message.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_handler__has_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"hasCallbacks", b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Check if there are any pending posts of messages with callback r in the message queue.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Handler::has_callbacks(
  self : Handler,
  r : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_handler__has_callbacks.invoke_bool_obj(
    self.0,
    r.as_runnable().as_jobject(),
  )
  value
}

///|
pub fn Handler::has_callbacks_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_handler__has_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"hasMessages", b"(I)Z", false,
)

///|
/// Check if there are any pending posts of messages with code 'what' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int)>
pub fn Handler::has_messages(self : Handler, what : Int32) -> Bool {
  let value = m_handler__has_messages.invoke_bool_i32(self.0, what)
  value
}

///|
let m_handler__has_messages_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"hasMessages", b"(ILjava/lang/Object;)Z", false,
)

///|
/// Check if there are any pending posts of messages with code 'what' and whose obj is 'object' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Handler::has_messages_object(
  self : Handler,
  what : Int32,
  object : T?,
) -> Bool {
  let args = m_handler__has_messages_object.borrow_args(2)
  args.set_i32(0, what)
  let held1 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_handler__has_messages_object.invoke_bool(self.0, args)
  m_handler__has_messages_object.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_handler__looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"getLooper", b"()Landroid/os/Looper;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#getLooper()>
pub fn Handler::looper(self : Handler) -> Looper {
  let value = m_handler__looper.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Looper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Looper::from_jobject(obj)
  }
}

///|
let m_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"<init>", b"()V", false,
)

///|
/// Default constructor associates this handler with the `Looper` for the current thread.
/// Docs: <https://developer.android.com/reference/android/os/Handler#Handler()>
pub fn Handler::new() -> Handler {
  let made = m_handler__new.invoke_new_0()
  match made {
    Some(obj) => Handler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler__new_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"<init>", b"(Landroid/os/Handler$Callback;)V", false,
)

///|
/// Constructor associates this handler with the `Looper` for the current thread and takes a callback interface in which you can handle messages.
/// Docs: <https://developer.android.com/reference/android/os/Handler#Handler(android.os.Handler.Callback)>
pub fn[T : IsHandler_Callback] Handler::new_callback(callback : T?) -> Handler {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler_callback().as_jobject()
  }
  let made = m_handler__new_callback.invoke_new_obj(held0)
  match made {
    Some(obj) => Handler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler__new_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"<init>", b"(Landroid/os/Looper;)V", false,
)

///|
/// Use the provided `Looper` instead of the default one.
/// Docs: <https://developer.android.com/reference/android/os/Handler#Handler(android.os.Looper)>
pub fn[T : IsLooper] Handler::new_looper(looper : T) -> Handler {
  let made = m_handler__new_looper.invoke_new_obj(
    looper.as_looper().as_jobject(),
  )
  match made {
    Some(obj) => Handler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler__new_looper_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"<init>", b"(Landroid/os/Looper;Landroid/os/Handler$Callback;)V",
  false,
)

///|
/// Use the provided `Looper` instead of the default one and take a callback interface in which to handle messages.
/// Docs: <https://developer.android.com/reference/android/os/Handler#Handler(android.os.Looper,%20android.os.Handler.Callback)>
pub fn[T0 : IsLooper, T1 : IsHandler_Callback] Handler::new_looper_callback(
  looper : T0,
  callback : T1?,
) -> Handler {
  let args = m_handler__new_looper_callback.borrow_args(2)
  let held0 = looper.as_looper().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_handler__new_looper_callback.invoke_new(args)
  m_handler__new_looper_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Handler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Handler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler__obtain_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"obtainMessage", b"()Landroid/os/Message;", false,
)

///|
/// Returns a new `android.os.Message Message` from the global message pool.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage()>
pub fn Handler::obtain_message(self : Handler) -> Message {
  let value = m_handler__obtain_message.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Message::from_jobject(obj)
  }
}

///|
let m_handler__obtain_message_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"obtainMessage", b"(I)Landroid/os/Message;", false,
)

///|
/// Same as `#obtainMessage()`, except that it also sets the what member of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int)>
pub fn Handler::obtain_message_int(self : Handler, what : Int32) -> Message {
  let value = m_handler__obtain_message_int.invoke_obj_i32(self.0, what)
  match value {
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Message::from_jobject(obj)
  }
}

///|
let m_handler__obtain_message_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"obtainMessage", b"(III)Landroid/os/Message;", false,
)

///|
/// Same as `#obtainMessage()`, except that it also sets the what, arg1 and arg2 members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int)>
pub fn Handler::obtain_message_int_int_int(
  self : Handler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> Message {
  let args = m_handler__obtain_message_int_int_int.borrow_args(3)
  args.set_i32(0, what)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_handler__obtain_message_int_int_int.invoke_obj(self.0, args)
  m_handler__obtain_message_int_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Message::from_jobject(obj)
  }
}

///|
let m_handler__obtain_message_int_int_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"obtainMessage", b"(IIILjava/lang/Object;)Landroid/os/Message;",
  false,
)

///|
/// Same as `#obtainMessage()`, except that it also sets the what, obj, arg1,and arg2 values on the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Handler::obtain_message_int_int_int_object(
  self : Handler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
  obj : T?,
) -> Message {
  let args = m_handler__obtain_message_int_int_int_object.borrow_args(4)
  args.set_i32(0, what)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let held3 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_handler__obtain_message_int_int_int_object.invoke_obj(
    self.0,
    args,
  )
  m_handler__obtain_message_int_int_int_object.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Message::from_jobject(obj)
  }
}

///|
let m_handler__obtain_message_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"obtainMessage", b"(ILjava/lang/Object;)Landroid/os/Message;",
  false,
)

///|
/// Same as `#obtainMessage()`, except that it also sets the what and obj members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Handler::obtain_message_int_object(
  self : Handler,
  what : Int32,
  obj : T?,
) -> Message {
  let held1 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_handler__obtain_message_int_object.invoke_obj_i32_obj(
    self.0,
    what,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Message::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Message::from_jobject(obj)
  }
}

///|
let m_handler__post : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"post", b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Causes the Runnable r to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Handler::post(self : Handler, r : T) -> Bool {
  let value = m_handler__post.invoke_bool_obj(
    self.0,
    r.as_runnable().as_jobject(),
  )
  value
}

///|
let m_handler__post_at_front_of_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"postAtFrontOfQueue", b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Posts a message to an object that implements Runnable.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtFrontOfQueue(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Handler::post_at_front_of_queue(
  self : Handler,
  r : T,
) -> Bool {
  let value = m_handler__post_at_front_of_queue.invoke_bool_obj(
    self.0,
    r.as_runnable().as_jobject(),
  )
  value
}

///|
let m_handler__post_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"postAtTime", b"(Ljava/lang/Runnable;J)Z", false,
)

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] Handler::post_at_time(
  self : Handler,
  r : T,
  uptime_millis : Int64,
) -> Bool {
  let args = m_handler__post_at_time.borrow_args(2)
  let held0 = r.as_runnable().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, uptime_millis)
  let value = m_handler__post_at_time.invoke_bool(self.0, args)
  m_handler__post_at_time.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_handler__post_at_time_object_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"postAtTime", b"(Ljava/lang/Runnable;Ljava/lang/Object;J)Z",
  false,
)

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] Handler::post_at_time_object_long(
  self : Handler,
  r : T0,
  token : T1?,
  uptime_millis : Int64,
) -> Bool {
  let args = m_handler__post_at_time_object_long.borrow_args(3)
  let held0 = r.as_runnable().as_jobject()
  args.set_obj(0, held0)
  let held1 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i64(2, uptime_millis)
  let value = m_handler__post_at_time_object_long.invoke_bool(self.0, args)
  m_handler__post_at_time_object_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_handler__post_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"postDelayed", b"(Ljava/lang/Runnable;J)Z", false,
)

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] Handler::post_delayed(
  self : Handler,
  r : T,
  delay_millis : Int64,
) -> Bool {
  let args = m_handler__post_delayed.borrow_args(2)
  let held0 = r.as_runnable().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_millis)
  let value = m_handler__post_delayed.invoke_bool(self.0, args)
  m_handler__post_delayed.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_handler__post_delayed_object_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"postDelayed", b"(Ljava/lang/Runnable;Ljava/lang/Object;J)Z",
  false,
)

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] Handler::post_delayed_object_long(
  self : Handler,
  r : T0,
  token : T1?,
  delay_millis : Int64,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_handler__post_delayed_object_long.borrow_args(3)
  let held0 = r.as_runnable().as_jobject()
  args.set_obj(0, held0)
  let held1 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i64(2, delay_millis)
  let value = m_handler__post_delayed_object_long.invoke_bool(self.0, args)
  m_handler__post_delayed_object_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Handler::post_delayed_object_long_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_handler__remove_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"removeCallbacks", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Remove any pending posts of Runnable r that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Handler::remove_callbacks(
  self : Handler,
  r : T,
) -> Unit {
  m_handler__remove_callbacks.invoke_void_obj(
    self.0,
    r.as_runnable().as_jobject(),
  )
}

///|
let m_handler__remove_callbacks_and_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"removeCallbacksAndMessages", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Remove any pending posts of callbacks and sent messages whose obj is token.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacksAndMessages(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Handler::remove_callbacks_and_messages(
  self : Handler,
  token : T?,
) -> Unit {
  let held0 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_handler__remove_callbacks_and_messages.invoke_void_obj(self.0, held0)
}

///|
let m_handler__remove_callbacks_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"removeCallbacks", b"(Ljava/lang/Runnable;Ljava/lang/Object;)V",
  false,
)

///|
/// Remove any pending posts of Runnable r with Object token that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] Handler::remove_callbacks_object(
  self : Handler,
  r : T0,
  token : T1?,
) -> Unit {
  let held1 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_handler__remove_callbacks_object.invoke_void_obj_obj(
    self.0,
    r.as_runnable().as_jobject(),
    held1,
  )
}

///|
let m_handler__remove_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"removeMessages", b"(I)V", false,
)

///|
/// Remove any pending posts of messages with code 'what' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int)>
pub fn Handler::remove_messages(self : Handler, what : Int32) -> Unit {
  m_handler__remove_messages.invoke_void_i32(self.0, what)
}

///|
let m_handler__remove_messages_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"removeMessages", b"(ILjava/lang/Object;)V", false,
)

///|
/// Remove any pending posts of messages with code 'what' and whose obj is 'object' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Handler::remove_messages_object(
  self : Handler,
  what : Int32,
  object : T?,
) -> Unit {
  let held1 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_handler__remove_messages_object.invoke_void_i32_obj(self.0, what, held1)
}

///|
let m_handler__send_empty_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendEmptyMessage", b"(I)Z", false,
)

///|
/// Sends a Message containing only the what value.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessage(int)>
pub fn Handler::send_empty_message(self : Handler, what : Int32) -> Bool {
  let value = m_handler__send_empty_message.invoke_bool_i32(self.0, what)
  value
}

///|
let m_handler__send_empty_message_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendEmptyMessageAtTime", b"(IJ)Z", false,
)

///|
/// Sends a Message containing only the what value, to be delivered at a specific time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageAtTime(int,%20long)>
pub fn Handler::send_empty_message_at_time(
  self : Handler,
  what : Int32,
  uptime_millis : Int64,
) -> Bool {
  let args = m_handler__send_empty_message_at_time.borrow_args(2)
  args.set_i32(0, what)
  args.set_i64(1, uptime_millis)
  let value = m_handler__send_empty_message_at_time.invoke_bool(self.0, args)
  m_handler__send_empty_message_at_time.release_args()
  value
}

///|
let m_handler__send_empty_message_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendEmptyMessageDelayed", b"(IJ)Z", false,
)

///|
/// Sends a Message containing only the what value, to be delivered after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageDelayed(int,%20long)>
pub fn Handler::send_empty_message_delayed(
  self : Handler,
  what : Int32,
  delay_millis : Int64,
) -> Bool {
  let args = m_handler__send_empty_message_delayed.borrow_args(2)
  args.set_i32(0, what)
  args.set_i64(1, delay_millis)
  let value = m_handler__send_empty_message_delayed.invoke_bool(self.0, args)
  m_handler__send_empty_message_delayed.release_args()
  value
}

///|
let m_handler__send_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendMessage", b"(Landroid/os/Message;)Z", false,
)

///|
/// Pushes a message onto the end of the message queue after all pending messages before the current time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessage(android.os.Message)>
pub fn[T : IsMessage] Handler::send_message(self : Handler, msg : T) -> Bool {
  let value = m_handler__send_message.invoke_bool_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
  value
}

///|
let m_handler__send_message_at_front_of_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendMessageAtFrontOfQueue", b"(Landroid/os/Message;)Z",
  false,
)

///|
/// Enqueue a message at the front of the message queue, to be processed on the next iteration of the message loop.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtFrontOfQueue(android.os.Message)>
pub fn[T : IsMessage] Handler::send_message_at_front_of_queue(
  self : Handler,
  msg : T,
) -> Bool {
  let value = m_handler__send_message_at_front_of_queue.invoke_bool_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
  value
}

///|
let m_handler__send_message_at_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendMessageAtTime", b"(Landroid/os/Message;J)Z", false,
)

///|
/// Enqueue a message into the message queue after all pending messages before the absolute time (in milliseconds) uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtTime(android.os.Message,%20long)>
pub fn[T : IsMessage] Handler::send_message_at_time(
  self : Handler,
  msg : T,
  uptime_millis : Int64,
) -> Bool {
  let args = m_handler__send_message_at_time.borrow_args(2)
  let held0 = msg.as_message().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, uptime_millis)
  let value = m_handler__send_message_at_time.invoke_bool(self.0, args)
  m_handler__send_message_at_time.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_handler__send_message_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"sendMessageDelayed", b"(Landroid/os/Message;J)Z", false,
)

///|
/// Enqueue a message into the message queue after all pending messages before (current time + delayMillis).
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageDelayed(android.os.Message,%20long)>
pub fn[T : IsMessage] Handler::send_message_delayed(
  self : Handler,
  msg : T,
  delay_millis : Int64,
) -> Bool {
  let args = m_handler__send_message_delayed.borrow_args(2)
  let held0 = msg.as_message().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_millis)
  let value = m_handler__send_message_delayed.invoke_bool(self.0, args)
  m_handler__send_message_delayed.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_handler__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#toString()>
pub fn Handler::to_string_(self : Handler) -> String? {
  let value = m_handler__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Handler::cast(obj : T) -> Handler? {
  @JniRuntime.cast(obj.as_jobject())
}
