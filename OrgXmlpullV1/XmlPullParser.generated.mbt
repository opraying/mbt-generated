///|
/// java: org.xmlpull.v1.XmlPullParser
/// shell: name only
pub struct XmlPullParser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for XmlPullParser with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlPullParser with fn from_jobject(obj) {
  XmlPullParser(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlPullParser with fn static_class_name() {
  Some(b"org/xmlpull/v1/XmlPullParser")
}

///|
pub impl Eq for XmlPullParser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for XmlPullParser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlPullParser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlPullParser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlPullParser with Eq::{equal, not_equal}

///|
pub extend XmlPullParser with Hash::{hash_combine, hash}

///|
pub extend XmlPullParser with Show::{output, to_string}

///|
pub impl @debug.Debug for XmlPullParser with fn to_repr(self) {
  @debug.Repr::opaque_(
    "XmlPullParser",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlPullParser with @debug.Debug::{to_repr}

///|
pub(open) trait IsXmlPullParser {
  fn as_xml_pull_parser(Self) -> XmlPullParser
}

///|
pub impl IsXmlPullParser for XmlPullParser with fn as_xml_pull_parser(self) {
  self
}

///|
pub extend XmlPullParser with IsXmlPullParser::{as_xml_pull_parser}
