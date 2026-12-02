/// java: org.xmlpull.v1.XmlSerializer
/// shell: name only
pub struct XmlSerializer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for XmlSerializer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for XmlSerializer with from_jobject(obj) {
  XmlSerializer(obj)
}

pub impl @JniRuntime.JavaObject for XmlSerializer with static_class_name() {
  Some(b"org/xmlpull/v1/XmlSerializer")
}

pub impl Eq for XmlSerializer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for XmlSerializer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for XmlSerializer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend XmlSerializer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend XmlSerializer with Eq::{equal, not_equal}

pub extend XmlSerializer with Hash::{hash_combine, hash}

pub extend XmlSerializer with Show::{output, to_string}

pub impl @debug.Debug for XmlSerializer with to_repr(self) {
  @debug.Repr::opaque_("XmlSerializer", @debug.Repr::literal(self.0.to_string()))
}

pub extend XmlSerializer with @debug.Debug::{to_repr}

pub(open) trait IsXmlSerializer {
  as_xml_serializer(Self) -> XmlSerializer
}

pub impl IsXmlSerializer for XmlSerializer with as_xml_serializer(self) {
  self
}

pub extend XmlSerializer with IsXmlSerializer::{as_xml_serializer}

