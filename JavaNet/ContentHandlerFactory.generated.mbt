///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandlerFactory>
/// java: java.net.ContentHandlerFactory
pub struct ContentHandlerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentHandlerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentHandlerFactory with fn from_jobject(
  obj,
) {
  ContentHandlerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentHandlerFactory with fn static_class_name() {
  Some(b"java/net/ContentHandlerFactory")
}

///|
pub impl Eq for ContentHandlerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentHandlerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentHandlerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentHandlerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentHandlerFactory with Eq::{equal, not_equal}

///|
pub extend ContentHandlerFactory with Hash::{hash_combine, hash}

///|
pub extend ContentHandlerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentHandlerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentHandlerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentHandlerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentHandlerFactory {
  fn as_content_handler_factory(Self) -> ContentHandlerFactory
}

///|
pub impl IsContentHandlerFactory for ContentHandlerFactory with fn as_content_handler_factory(
  self,
) {
  self
}

///|
pub extend ContentHandlerFactory with IsContentHandlerFactory::{
  as_content_handler_factory,
}

///|
pub impl @JavaLang.IsObject for ContentHandlerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentHandlerFactory with @JavaLang.IsObject::{as_object}

///|
let m_content_handler_factory__create_content_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ContentHandlerFactory", b"createContentHandler", b"(Ljava/lang/String;)Ljava/net/ContentHandler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ContentHandlerFactory#createContentHandler(java.lang.String)>
pub fn ContentHandlerFactory::create_content_handler(
  self : ContentHandlerFactory,
  arg0 : String,
) -> ContentHandler? {
  let args = m_content_handler_factory__create_content_handler.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_content_handler_factory__create_content_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_handler_factory__create_content_handler.release_args()
  match value {
    None => None
    Some(obj) => Some(ContentHandler::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentHandlerFactory::cast(
  obj : T,
) -> ContentHandlerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.ContentHandlerFactory.createContentHandler`.
pub fn ContentHandlerFactory::implement(
  create_content_handler : (String?) -> ContentHandler? raise?,
) -> ContentHandlerFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/ContentHandlerFactory"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "createContentHandler(Ljava/lang/String;)Ljava/net/ContentHandler;" &&
      __args.length() >= 1 {
      let __a0 : String? = match __args[0] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      match create_content_handler(__a0) {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  ContentHandlerFactory::from_jobject(__proxy)
}
