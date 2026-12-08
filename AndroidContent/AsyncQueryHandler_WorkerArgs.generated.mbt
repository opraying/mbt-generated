///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs>
/// java: android.content.AsyncQueryHandler$WorkerArgs
pub struct AsyncQueryHandler_WorkerArgs(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerArgs with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerArgs with fn from_jobject(
  obj,
) {
  AsyncQueryHandler_WorkerArgs(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncQueryHandler_WorkerArgs with fn static_class_name() {
  Some(b"android/content/AsyncQueryHandler$WorkerArgs")
}

///|
pub impl Eq for AsyncQueryHandler_WorkerArgs with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncQueryHandler_WorkerArgs with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncQueryHandler_WorkerArgs with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncQueryHandler_WorkerArgs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncQueryHandler_WorkerArgs with Eq::{equal, not_equal}

///|
pub extend AsyncQueryHandler_WorkerArgs with Hash::{hash_combine, hash}

///|
pub extend AsyncQueryHandler_WorkerArgs with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncQueryHandler_WorkerArgs with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncQueryHandler_WorkerArgs",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncQueryHandler_WorkerArgs with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncQueryHandler_WorkerArgs {
  fn as_async_query_handler_worker_args(Self) -> AsyncQueryHandler_WorkerArgs
}

///|
pub impl IsAsyncQueryHandler_WorkerArgs for AsyncQueryHandler_WorkerArgs with fn as_async_query_handler_worker_args(
  self,
) {
  self
}

///|
pub extend AsyncQueryHandler_WorkerArgs with IsAsyncQueryHandler_WorkerArgs::{
  as_async_query_handler_worker_args,
}

///|
pub impl @JavaLang.IsObject for AsyncQueryHandler_WorkerArgs with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncQueryHandler_WorkerArgs with @JavaLang.IsObject::{as_object}

///|
let f_async_query_handler_worker_args__cookie : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"cookie", b"Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#cookie>
pub fn AsyncQueryHandler_WorkerArgs::get_cookie(
  self : AsyncQueryHandler_WorkerArgs,
) -> @JavaLang.Object? {
  match f_async_query_handler_worker_args__cookie.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_cookie(
  self : AsyncQueryHandler_WorkerArgs,
  value : @JavaLang.Object,
) -> Unit {
  f_async_query_handler_worker_args__cookie.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__handler : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"handler", b"Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#handler>
pub fn AsyncQueryHandler_WorkerArgs::get_handler(
  self : AsyncQueryHandler_WorkerArgs,
) -> @AndroidOs.Handler? {
  match f_async_query_handler_worker_args__handler.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_handler(
  self : AsyncQueryHandler_WorkerArgs,
  value : @AndroidOs.Handler,
) -> Unit {
  f_async_query_handler_worker_args__handler.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__order_by : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"orderBy", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#orderBy>
pub fn AsyncQueryHandler_WorkerArgs::get_order_by(
  self : AsyncQueryHandler_WorkerArgs,
) -> String? {
  match f_async_query_handler_worker_args__order_by.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_order_by(
  self : AsyncQueryHandler_WorkerArgs,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_async_query_handler_worker_args__order_by.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_async_query_handler_worker_args__projection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"projection", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#projection>
pub fn AsyncQueryHandler_WorkerArgs::get_projection(
  self : AsyncQueryHandler_WorkerArgs,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_async_query_handler_worker_args__projection.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_projection(
  self : AsyncQueryHandler_WorkerArgs,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_async_query_handler_worker_args__projection.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__result : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"result", b"Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#result>
pub fn AsyncQueryHandler_WorkerArgs::get_result(
  self : AsyncQueryHandler_WorkerArgs,
) -> @JavaLang.Object? {
  match f_async_query_handler_worker_args__result.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_result(
  self : AsyncQueryHandler_WorkerArgs,
  value : @JavaLang.Object,
) -> Unit {
  f_async_query_handler_worker_args__result.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__selection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"selection", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#selection>
pub fn AsyncQueryHandler_WorkerArgs::get_selection(
  self : AsyncQueryHandler_WorkerArgs,
) -> String? {
  match f_async_query_handler_worker_args__selection.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_selection(
  self : AsyncQueryHandler_WorkerArgs,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_async_query_handler_worker_args__selection.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_async_query_handler_worker_args__selection_args : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"selectionArgs", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#selectionArgs>
pub fn AsyncQueryHandler_WorkerArgs::get_selection_args(
  self : AsyncQueryHandler_WorkerArgs,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_async_query_handler_worker_args__selection_args.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_selection_args(
  self : AsyncQueryHandler_WorkerArgs,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_async_query_handler_worker_args__selection_args.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"uri", b"Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#uri>
pub fn AsyncQueryHandler_WorkerArgs::get_uri(
  self : AsyncQueryHandler_WorkerArgs,
) -> @AndroidNet.Uri? {
  match f_async_query_handler_worker_args__uri.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_uri(
  self : AsyncQueryHandler_WorkerArgs,
  value : @AndroidNet.Uri,
) -> Unit {
  f_async_query_handler_worker_args__uri.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_async_query_handler_worker_args__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"values", b"Landroid/content/ContentValues;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#values>
pub fn AsyncQueryHandler_WorkerArgs::get_values(
  self : AsyncQueryHandler_WorkerArgs,
) -> ContentValues? {
  match f_async_query_handler_worker_args__values.get_obj(self.0) {
    None => None
    Some(obj) => Some(ContentValues::from_jobject(obj))
  }
}

///|
pub fn AsyncQueryHandler_WorkerArgs::set_values(
  self : AsyncQueryHandler_WorkerArgs,
  value : ContentValues,
) -> Unit {
  f_async_query_handler_worker_args__values.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_async_query_handler_worker_args__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AsyncQueryHandler$WorkerArgs", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/AsyncQueryHandler.WorkerArgs#WorkerArgs()>
pub fn AsyncQueryHandler_WorkerArgs::new() -> AsyncQueryHandler_WorkerArgs {
  let made = m_async_query_handler_worker_args__new.invoke_new_0()
  match made {
    Some(obj) => AsyncQueryHandler_WorkerArgs::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncQueryHandler_WorkerArgs::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncQueryHandler_WorkerArgs::cast(
  obj : T,
) -> AsyncQueryHandler_WorkerArgs? {
  @JniRuntime.cast(obj.as_jobject())
}
