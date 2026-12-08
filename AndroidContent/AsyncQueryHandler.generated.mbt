///|
/// A helper class to help make handling asynchronous `ContentResolver` queries easier.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler>
/// java: android.content.AsyncQueryHandler
pub struct AsyncQueryHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler with fn from_jobject(obj) {
  AsyncQueryHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler with fn static_class_name() {
  Some(b"android/content/AsyncQueryHandler")
}

///|
pub impl Eq for AsyncQueryHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncQueryHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncQueryHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncQueryHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncQueryHandler with Eq::{equal, not_equal}

///|
pub extend AsyncQueryHandler with Hash::{hash_combine, hash}

///|
pub extend AsyncQueryHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncQueryHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncQueryHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncQueryHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncQueryHandler {
  fn as_async_query_handler(Self) -> AsyncQueryHandler
}

///|
pub impl IsAsyncQueryHandler for AsyncQueryHandler with fn as_async_query_handler(
  self,
) {
  self
}

///|
pub extend AsyncQueryHandler with IsAsyncQueryHandler::{as_async_query_handler}

///|
pub impl @AndroidOs.IsHandler for AsyncQueryHandler with fn as_handler(self) {
  @AndroidOs.Handler::from_jobject(self.0)
}

///|
pub extend AsyncQueryHandler with @AndroidOs.IsHandler::{as_handler}

///|
pub impl @JavaLang.IsObject for AsyncQueryHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncQueryHandler with @JavaLang.IsObject::{as_object}

///|
let m_async_query_handler__cancel_operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"cancelOperation", b"(I)V", false,
)

///|
/// Attempts to cancel operation that has not already started.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#cancelOperation(int)>
pub fn AsyncQueryHandler::cancel_operation(
  self : AsyncQueryHandler,
  token : Int32,
) -> Unit {
  m_async_query_handler__cancel_operation.invoke_void_i32(self.0, token)
}

///|
let m_async_query_handler__create_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"createHandler", b"(Landroid/os/Looper;)Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#createHandler(android.os.Looper)>
pub fn[T : @AndroidOs.IsLooper] AsyncQueryHandler::create_handler(
  self : AsyncQueryHandler,
  looper : T,
) -> @AndroidOs.Handler? {
  let value = m_async_query_handler__create_handler.invoke_obj_obj(
    self.0,
    looper.as_looper().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_async_query_handler__handle_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"handleMessage", b"(Landroid/os/Message;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#handleMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::handle_message(
  self : AsyncQueryHandler,
  msg : T,
) -> Unit {
  m_async_query_handler__handle_message.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_async_query_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"<init>", b"(Landroid/content/ContentResolver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#AsyncQueryHandler(android.content.ContentResolver)>
pub fn[T : IsContentResolver] AsyncQueryHandler::new(
  cr : T,
) -> AsyncQueryHandler {
  let made = m_async_query_handler__new.invoke_new_obj(
    cr.as_content_resolver().as_jobject(),
  )
  match made {
    Some(obj) => AsyncQueryHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncQueryHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_query_handler__on_delete_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"onDeleteComplete", b"(ILjava/lang/Object;I)V",
  false,
)

///|
/// Called when an asynchronous delete is completed.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#onDeleteComplete(int,%20java.lang.Object,%20int)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::on_delete_complete(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T,
  result : Int32,
) -> Unit {
  let args = m_async_query_handler__on_delete_complete.borrow_args(3)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, result)
  m_async_query_handler__on_delete_complete.invoke_void(self.0, args)
  m_async_query_handler__on_delete_complete.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_async_query_handler__on_insert_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"onInsertComplete", b"(ILjava/lang/Object;Landroid/net/Uri;)V",
  false,
)

///|
/// Called when an asynchronous insert is completed.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#onInsertComplete(int,%20java.lang.Object,%20android.net.Uri)>
pub fn[T1 : @JavaLang.IsObject, T2 : @AndroidNet.IsUri] AsyncQueryHandler::on_insert_complete(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T1,
  uri : T2,
) -> Unit {
  let args = m_async_query_handler__on_insert_complete.borrow_args(3)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_async_query_handler__on_insert_complete.invoke_void(self.0, args)
  m_async_query_handler__on_insert_complete.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_async_query_handler__on_query_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"onQueryComplete", b"(ILjava/lang/Object;Landroid/database/Cursor;)V",
  false,
)

///|
/// Called when an asynchronous query is completed.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#onQueryComplete(int,%20java.lang.Object,%20android.database.Cursor)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::on_query_complete(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T,
  cursor : @JniRuntime.JObject,
) -> Unit {
  let args = m_async_query_handler__on_query_complete.borrow_args(3)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_jobject()
  args.set_obj(2, held2)
  m_async_query_handler__on_query_complete.invoke_void(self.0, args)
  m_async_query_handler__on_query_complete.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_async_query_handler__on_update_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"onUpdateComplete", b"(ILjava/lang/Object;I)V",
  false,
)

///|
/// Called when an asynchronous update is completed.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#onUpdateComplete(int,%20java.lang.Object,%20int)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::on_update_complete(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T,
  result : Int32,
) -> Unit {
  let args = m_async_query_handler__on_update_complete.borrow_args(3)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, result)
  m_async_query_handler__on_update_complete.invoke_void(self.0, args)
  m_async_query_handler__on_update_complete.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_async_query_handler__start_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"startDelete", b"(ILjava/lang/Object;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// This method begins an asynchronous delete.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#startDelete(int,%20java.lang.Object,%20android.net.Uri,%20java.lang.String,%20java.lang.String[])>
pub fn[T1 : @JavaLang.IsObject, T2 : @AndroidNet.IsUri] AsyncQueryHandler::start_delete(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T1,
  uri : T2,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_async_query_handler__start_delete.borrow_args(5)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, selection)
  let held4 = selection_args.as_jobject()
  args.set_obj(4, held4)
  m_async_query_handler__start_delete.invoke_void(self.0, args)
  args.drop_locals()
  m_async_query_handler__start_delete.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
}

///|
let m_async_query_handler__start_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"startInsert", b"(ILjava/lang/Object;Landroid/net/Uri;Landroid/content/ContentValues;)V",
  false,
)

///|
/// This method begins an asynchronous insert.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#startInsert(int,%20java.lang.Object,%20android.net.Uri,%20android.content.ContentValues)>
pub fn[T1 : @JavaLang.IsObject, T2 : @AndroidNet.IsUri, T3 : IsContentValues] AsyncQueryHandler::start_insert(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T1,
  uri : T2,
  initial_values : T3,
) -> Unit {
  let args = m_async_query_handler__start_insert.borrow_args(4)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = initial_values.as_content_values().as_jobject()
  args.set_obj(3, held3)
  m_async_query_handler__start_insert.invoke_void(self.0, args)
  m_async_query_handler__start_insert.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_async_query_handler__start_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"startQuery", b"(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// This method begins an asynchronous query.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#startQuery(int,%20java.lang.Object,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T1 : @JavaLang.IsObject, T2 : @AndroidNet.IsUri] AsyncQueryHandler::start_query(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T1,
  uri : T2,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  order_by : String,
) -> Unit {
  let args = m_async_query_handler__start_query.borrow_args(7)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = projection.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, selection)
  let held5 = selection_args.as_jobject()
  args.set_obj(5, held5)
  args.set_string(6, order_by)
  m_async_query_handler__start_query.invoke_void(self.0, args)
  args.drop_locals()
  m_async_query_handler__start_query.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
}

///|
let m_async_query_handler__start_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler", b"startUpdate", b"(ILjava/lang/Object;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// This method begins an asynchronous update.
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler#startUpdate(int,%20java.lang.Object,%20android.net.Uri,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T1 : @JavaLang.IsObject, T2 : @AndroidNet.IsUri, T3 : IsContentValues] AsyncQueryHandler::start_update(
  self : AsyncQueryHandler,
  token : Int32,
  cookie : T1,
  uri : T2,
  values : T3,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_async_query_handler__start_update.borrow_args(6)
  args.set_i32(0, token)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = values.as_content_values().as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, selection)
  let held5 = selection_args.as_jobject()
  args.set_obj(5, held5)
  m_async_query_handler__start_update.invoke_void(self.0, args)
  args.drop_locals()
  m_async_query_handler__start_update.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncQueryHandler::cast(
  obj : T,
) -> AsyncQueryHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Handle system messages here.
/// Docs: <https://developer.android.com/reference/android/os/Handler#dispatchMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::dispatch_message(
  self : AsyncQueryHandler,
  msg : T,
) -> Unit {
  self.as_handler().dispatch_message(msg)
}

///|
/// Returns a string representing the name of the specified message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#getMessageName(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::get_message_name(
  self : AsyncQueryHandler,
  message : T,
) -> String {
  self.as_handler().get_message_name(message)
}

///|
/// Returns a new `android.os.Message Message` from the global message pool.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage()>
pub fn AsyncQueryHandler::obtain_message(
  self : AsyncQueryHandler,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message()
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what member of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int)>
pub fn AsyncQueryHandler::obtain_message_int(
  self : AsyncQueryHandler,
  what : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int(what)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what and obj members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::obtain_message_int_object(
  self : AsyncQueryHandler,
  what : Int32,
  obj : T?,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_object(what, obj)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, arg1 and arg2 members of the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int)>
pub fn AsyncQueryHandler::obtain_message_int_int_int(
  self : AsyncQueryHandler,
  what : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> @AndroidOs.Message {
  self.as_handler().obtain_message_int_int_int(what, arg1, arg2)
}

///|
/// Same as `#obtainMessage()`, except that it also sets the what, obj, arg1,and arg2 values on the returned Message.
/// Docs: <https://developer.android.com/reference/android/os/Handler#obtainMessage(int,%20int,%20int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::obtain_message_int_int_int_object(
  self : AsyncQueryHandler,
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
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::post(
  self : AsyncQueryHandler,
  r : T,
) -> Bool {
  self.as_handler().post(r)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::post_at_time(
  self : AsyncQueryHandler,
  r : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time(r, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run at a specific time given by uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtTime(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler::post_at_time_object_long(
  self : AsyncQueryHandler,
  r : T0,
  token : T1?,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().post_at_time_object_long(r, token, uptime_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::post_delayed(
  self : AsyncQueryHandler,
  r : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().post_delayed(r, delay_millis)
}

///|
/// Causes the Runnable r to be added to the message queue, to be run after the specified amount of time elapses.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#postDelayed(java.lang.Runnable,%20java.lang.Object,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler::post_delayed_object_long(
  self : AsyncQueryHandler,
  r : T0,
  token : T1?,
  delay_millis : Int64,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().post_delayed_object_long(r, token, delay_millis)
}

///|
/// Posts a message to an object that implements Runnable.
/// Docs: <https://developer.android.com/reference/android/os/Handler#postAtFrontOfQueue(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::post_at_front_of_queue(
  self : AsyncQueryHandler,
  r : T,
) -> Bool {
  self.as_handler().post_at_front_of_queue(r)
}

///|
/// Remove any pending posts of Runnable r that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::remove_callbacks(
  self : AsyncQueryHandler,
  r : T,
) -> Unit {
  self.as_handler().remove_callbacks(r)
}

///|
/// Remove any pending posts of Runnable r with Object token that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacks(java.lang.Runnable,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : @JavaLang.IsObject] AsyncQueryHandler::remove_callbacks_object(
  self : AsyncQueryHandler,
  r : T0,
  token : T1?,
) -> Unit {
  self.as_handler().remove_callbacks_object(r, token)
}

///|
/// Pushes a message onto the end of the message queue after all pending messages before the current time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::send_message(
  self : AsyncQueryHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message(msg)
}

///|
/// Sends a Message containing only the what value.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessage(int)>
pub fn AsyncQueryHandler::send_empty_message(
  self : AsyncQueryHandler,
  what : Int32,
) -> Bool {
  self.as_handler().send_empty_message(what)
}

///|
/// Sends a Message containing only the what value, to be delivered after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageDelayed(int,%20long)>
pub fn AsyncQueryHandler::send_empty_message_delayed(
  self : AsyncQueryHandler,
  what : Int32,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_delayed(what, delay_millis)
}

///|
/// Sends a Message containing only the what value, to be delivered at a specific time.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendEmptyMessageAtTime(int,%20long)>
pub fn AsyncQueryHandler::send_empty_message_at_time(
  self : AsyncQueryHandler,
  what : Int32,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_empty_message_at_time(what, uptime_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before (current time + delayMillis).
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageDelayed(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::send_message_delayed(
  self : AsyncQueryHandler,
  msg : T,
  delay_millis : Int64,
) -> Bool {
  self.as_handler().send_message_delayed(msg, delay_millis)
}

///|
/// Enqueue a message into the message queue after all pending messages before the absolute time (in milliseconds) uptimeMillis.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtTime(android.os.Message,%20long)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::send_message_at_time(
  self : AsyncQueryHandler,
  msg : T,
  uptime_millis : Int64,
) -> Bool {
  self.as_handler().send_message_at_time(msg, uptime_millis)
}

///|
/// Enqueue a message at the front of the message queue, to be processed on the next iteration of the message loop.
/// Docs: <https://developer.android.com/reference/android/os/Handler#sendMessageAtFrontOfQueue(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AsyncQueryHandler::send_message_at_front_of_queue(
  self : AsyncQueryHandler,
  msg : T,
) -> Bool {
  self.as_handler().send_message_at_front_of_queue(msg)
}

///|
/// Remove any pending posts of messages with code 'what' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int)>
pub fn AsyncQueryHandler::remove_messages(
  self : AsyncQueryHandler,
  what : Int32,
) -> Unit {
  self.as_handler().remove_messages(what)
}

///|
/// Remove any pending posts of messages with code 'what' and whose obj is 'object' that are in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::remove_messages_object(
  self : AsyncQueryHandler,
  what : Int32,
  object : T?,
) -> Unit {
  self.as_handler().remove_messages_object(what, object)
}

///|
/// Remove any pending posts of callbacks and sent messages whose obj is token.
/// Docs: <https://developer.android.com/reference/android/os/Handler#removeCallbacksAndMessages(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::remove_callbacks_and_messages(
  self : AsyncQueryHandler,
  token : T?,
) -> Unit {
  self.as_handler().remove_callbacks_and_messages(token)
}

///|
/// Check if there are any pending posts of messages with code 'what' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int)>
pub fn AsyncQueryHandler::has_messages(
  self : AsyncQueryHandler,
  what : Int32,
) -> Bool {
  self.as_handler().has_messages(what)
}

///|
/// Check if there are any pending posts of messages with code 'what' and whose obj is 'object' in the message queue.
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasMessages(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncQueryHandler::has_messages_object(
  self : AsyncQueryHandler,
  what : Int32,
  object : T?,
) -> Bool {
  self.as_handler().has_messages_object(what, object)
}

///|
/// Check if there are any pending posts of messages with callback r in the message queue.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Handler#hasCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncQueryHandler::has_callbacks(
  self : AsyncQueryHandler,
  r : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_handler().has_callbacks(r)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#getLooper()>
pub fn AsyncQueryHandler::looper(self : AsyncQueryHandler) -> @AndroidOs.Looper {
  self.as_handler().looper()
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] AsyncQueryHandler::dump(
  self : AsyncQueryHandler,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_handler().dump(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler#toString()>
pub fn AsyncQueryHandler::to_string_(self : AsyncQueryHandler) -> String? {
  self.as_handler().to_string_()
}
