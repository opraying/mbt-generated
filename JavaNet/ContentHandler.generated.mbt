///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandler>
/// java: java.net.ContentHandler
pub struct ContentHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentHandler with fn from_jobject(obj) {
  ContentHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentHandler with fn static_class_name() {
  Some(b"java/net/ContentHandler")
}

///|
pub impl Eq for ContentHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentHandler with Eq::{equal, not_equal}

///|
pub extend ContentHandler with Hash::{hash_combine, hash}

///|
pub extend ContentHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentHandler {
  fn as_content_handler(Self) -> ContentHandler
}

///|
pub impl IsContentHandler for ContentHandler with fn as_content_handler(self) {
  self
}

///|
pub extend ContentHandler with IsContentHandler::{as_content_handler}

///|
pub impl @JavaLang.IsObject for ContentHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentHandler with @JavaLang.IsObject::{as_object}

///|
let m_content_handler__get_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ContentHandler", b"getContent", b"(Ljava/net/URLConnection;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandler#getContent(java.net.URLConnection)>
pub fn[T : IsURLConnection] ContentHandler::get_content(
  self : ContentHandler,
  arg0 : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_content_handler__get_content.invoke_obj_obj(
    self.0,
    arg0.as_url_connection().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_content_handler__get_content_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ContentHandler", b"getContent", b"(Ljava/net/URLConnection;[Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandler#getContent(java.net.URLConnection,%20java.lang.Class[])>
pub fn[T : IsURLConnection] ContentHandler::get_content_array_class(
  self : ContentHandler,
  urlc : T,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_content_handler__get_content_array_class.invoke_obj_obj_obj(
    self.0,
    urlc.as_url_connection().as_jobject(),
    classes.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_content_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ContentHandler", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandler#ContentHandler()>
pub fn ContentHandler::new() -> ContentHandler {
  let made = m_content_handler__new.invoke_new_0()
  match made {
    Some(obj) => ContentHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentHandler::cast(
  obj : T,
) -> ContentHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
