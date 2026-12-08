///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandlerFactory>
/// java: java.net.URLStreamHandlerFactory
pub struct URLStreamHandlerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLStreamHandlerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLStreamHandlerFactory with fn from_jobject(
  obj,
) {
  URLStreamHandlerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLStreamHandlerFactory with fn static_class_name() {
  Some(b"java/net/URLStreamHandlerFactory")
}

///|
pub impl Eq for URLStreamHandlerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLStreamHandlerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLStreamHandlerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLStreamHandlerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLStreamHandlerFactory with Eq::{equal, not_equal}

///|
pub extend URLStreamHandlerFactory with Hash::{hash_combine, hash}

///|
pub extend URLStreamHandlerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for URLStreamHandlerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URLStreamHandlerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URLStreamHandlerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLStreamHandlerFactory {
  fn as_url_stream_handler_factory(Self) -> URLStreamHandlerFactory
}

///|
pub impl IsURLStreamHandlerFactory for URLStreamHandlerFactory with fn as_url_stream_handler_factory(
  self,
) {
  self
}

///|
pub extend URLStreamHandlerFactory with IsURLStreamHandlerFactory::{
  as_url_stream_handler_factory,
}

///|
pub impl @JavaLang.IsObject for URLStreamHandlerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLStreamHandlerFactory with @JavaLang.IsObject::{as_object}

///|
let m_url_stream_handler_factory__create_url_stream_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandlerFactory", b"createURLStreamHandler", b"(Ljava/lang/String;)Ljava/net/URLStreamHandler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandlerFactory#createURLStreamHandler(java.lang.String)>
pub fn URLStreamHandlerFactory::create_url_stream_handler(
  self : URLStreamHandlerFactory,
  arg0 : String,
) -> URLStreamHandler? {
  let args = m_url_stream_handler_factory__create_url_stream_handler.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  let value = m_url_stream_handler_factory__create_url_stream_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_stream_handler_factory__create_url_stream_handler.release_args()
  match value {
    None => None
    Some(obj) => Some(URLStreamHandler::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] URLStreamHandlerFactory::cast(
  obj : T,
) -> URLStreamHandlerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.URLStreamHandlerFactory.createURLStreamHandler`.
pub fn URLStreamHandlerFactory::implement(
  create_url_stream_handler : (String?) -> URLStreamHandler? raise?,
) -> URLStreamHandlerFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/net/URLStreamHandlerFactory"],
    (__sig, __args) => {
      if __sig ==
        "createURLStreamHandler(Ljava/lang/String;)Ljava/net/URLStreamHandler;" &&
        __args.length() >= 1 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        match create_url_stream_handler(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  URLStreamHandlerFactory::from_jobject(__proxy)
}
