///|
/// java: org.xmlpull.v1.XmlSerializer
/// shell: name only
pub struct XmlSerializer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for XmlSerializer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlSerializer with fn from_jobject(obj) {
  XmlSerializer(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlSerializer with fn static_class_name() {
  Some(b"org/xmlpull/v1/XmlSerializer")
}

///|
pub impl Eq for XmlSerializer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for XmlSerializer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlSerializer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlSerializer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlSerializer with Eq::{equal, not_equal}

///|
pub extend XmlSerializer with Hash::{hash_combine, hash}

///|
pub extend XmlSerializer with Show::{output, to_string}

///|
pub impl @debug.Debug for XmlSerializer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "XmlSerializer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlSerializer with @debug.Debug::{to_repr}

///|
pub(open) trait IsXmlSerializer {
  fn as_xml_serializer(Self) -> XmlSerializer
}

///|
pub impl IsXmlSerializer for XmlSerializer with fn as_xml_serializer(self) {
  self
}

///|
pub extend XmlSerializer with IsXmlSerializer::{as_xml_serializer}
