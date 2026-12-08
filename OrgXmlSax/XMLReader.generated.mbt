///|
/// java: org.xml.sax.XMLReader
/// shell: name only
pub struct XMLReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for XMLReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XMLReader with fn from_jobject(obj) {
  XMLReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for XMLReader with fn static_class_name() {
  Some(b"org/xml/sax/XMLReader")
}

///|
pub impl Eq for XMLReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for XMLReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XMLReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XMLReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XMLReader with Eq::{equal, not_equal}

///|
pub extend XMLReader with Hash::{hash_combine, hash}

///|
pub extend XMLReader with Show::{output, to_string}

///|
pub impl @debug.Debug for XMLReader with fn to_repr(self) {
  @debug.Repr::opaque_("XMLReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend XMLReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsXMLReader {
  fn as_xml_reader(Self) -> XMLReader
}

///|
pub impl IsXMLReader for XMLReader with fn as_xml_reader(self) {
  self
}

///|
pub extend XMLReader with IsXMLReader::{as_xml_reader}
