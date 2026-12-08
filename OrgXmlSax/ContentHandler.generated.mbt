///|
/// java: org.xml.sax.ContentHandler
/// shell: name only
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
  Some(b"org/xml/sax/ContentHandler")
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
