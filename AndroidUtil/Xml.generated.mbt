///|
/// XML utility methods.
/// Docs: <https://developer.android.com/reference/android/util/Xml>
/// java: android.util.Xml
pub struct Xml(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Xml with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Xml with fn from_jobject(obj) {
  Xml(obj)
}

///|
pub impl @JniRuntime.JavaObject for Xml with fn static_class_name() {
  Some(b"android/util/Xml")
}

///|
pub impl Eq for Xml with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Xml with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Xml with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Xml with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Xml with Eq::{equal, not_equal}

///|
pub extend Xml with Hash::{hash_combine, hash}

///|
pub extend Xml with Show::{output, to_string}

///|
pub impl @debug.Debug for Xml with fn to_repr(self) {
  @debug.Repr::opaque_("Xml", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Xml with @debug.Debug::{to_repr}

///|
pub(open) trait IsXml {
  fn as_xml(Self) -> Xml
}

///|
pub impl IsXml for Xml with fn as_xml(self) {
  self
}

///|
pub extend Xml with IsXml::{as_xml}

///|
pub impl @JavaLang.IsObject for Xml with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Xml with @JavaLang.IsObject::{as_object}

///|
let f_xml__feature_relaxed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Xml", b"FEATURE_RELAXED", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml#FEATURE_RELAXED>
pub fn Xml::get_feature_relaxed() -> String? {
  match f_xml__feature_relaxed.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Xml::set_feature_relaxed(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_xml__feature_relaxed.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_xml__as_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"asAttributeSet", b"(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;",
  true,
)

///|
/// Return an AttributeSet interface for use with the given XmlPullParser.
/// Docs: <https://developer.android.com/reference/android/util/Xml#asAttributeSet(org.xmlpull.v1.XmlPullParser)>
pub fn[T : @OrgXmlpullV1.IsXmlPullParser] Xml::as_attribute_set(
  parser : T,
) -> AttributeSet? {
  let value = m_xml__as_attribute_set.invoke_static_obj_obj(
    parser.as_xml_pull_parser().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AttributeSet::from_jobject(obj))
  }
}

///|
let m_xml__find_encoding_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"findEncodingByName", b"(Ljava/lang/String;)Landroid/util/Xml$Encoding;",
  true,
)

///|
/// Finds an encoding by name.
/// Docs: <https://developer.android.com/reference/android/util/Xml#findEncodingByName(java.lang.String)>
pub fn Xml::find_encoding_by_name(
  encoding_name : String,
) -> Xml_Encoding? raise @JniRuntime.JniError {
  let args = m_xml__find_encoding_by_name.borrow_args(1)
  args.set_string(0, encoding_name)
  let value = m_xml__find_encoding_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_xml__find_encoding_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Xml_Encoding::from_jobject(obj))
  }
}

///|
let m_xml__new_pull_parser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"newPullParser", b"()Lorg/xmlpull/v1/XmlPullParser;", true,
)

///|
/// Returns a new pull parser with namespace support.
/// Docs: <https://developer.android.com/reference/android/util/Xml#newPullParser()>
pub fn Xml::new_pull_parser() -> @OrgXmlpullV1.XmlPullParser? {
  let value = m_xml__new_pull_parser.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@OrgXmlpullV1.XmlPullParser::from_jobject(obj))
  }
}

///|
let m_xml__new_serializer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"newSerializer", b"()Lorg/xmlpull/v1/XmlSerializer;", true,
)

///|
/// Creates a new xml serializer.
/// Docs: <https://developer.android.com/reference/android/util/Xml#newSerializer()>
pub fn Xml::new_serializer() -> @OrgXmlpullV1.XmlSerializer? {
  let value = m_xml__new_serializer.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@OrgXmlpullV1.XmlSerializer::from_jobject(obj))
  }
}

///|
let m_xml__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"parse", b"(Ljava/io/Reader;Lorg/xml/sax/ContentHandler;)V",
  true,
)

///|
/// Parses xml from the given reader and fires events on the given SAX handler.
/// Docs: <https://developer.android.com/reference/android/util/Xml#parse(java.io.Reader,%20org.xml.sax.ContentHandler)>
pub fn[T0 : @JavaIo.IsReader, T1 : @OrgXmlSax.IsContentHandler] Xml::parse(
  in_ : T0,
  content_handler : T1,
) -> Unit raise @JniRuntime.JniError {
  let args = m_xml__parse.borrow_args(2)
  let held0 = in_.as_reader().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_handler.as_content_handler().as_jobject()
  args.set_obj(1, held1)
  m_xml__parse.invoke_static_void(args)
  m_xml__parse.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_xml__parse_input_stream_encoding_content_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"parse", b"(Ljava/io/InputStream;Landroid/util/Xml$Encoding;Lorg/xml/sax/ContentHandler;)V",
  true,
)

///|
/// Parses xml from the given input stream and fires events on the given SAX handler.
/// Docs: <https://developer.android.com/reference/android/util/Xml#parse(java.io.InputStream,%20android.util.Xml.Encoding,%20org.xml.sax.ContentHandler)>
pub fn[
  T0 : @JavaIo.IsInputStream,
  T1 : IsXml_Encoding,
  T2 : @OrgXmlSax.IsContentHandler,
] Xml::parse_input_stream_encoding_content_handler(
  in_ : T0,
  encoding : T1,
  content_handler : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_xml__parse_input_stream_encoding_content_handler.borrow_args(3)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = encoding.as_xml_encoding().as_jobject()
  args.set_obj(1, held1)
  let held2 = content_handler.as_content_handler().as_jobject()
  args.set_obj(2, held2)
  m_xml__parse_input_stream_encoding_content_handler.invoke_static_void(args)
  m_xml__parse_input_stream_encoding_content_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_xml__parse_string_content_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml", b"parse", b"(Ljava/lang/String;Lorg/xml/sax/ContentHandler;)V",
  true,
)

///|
/// Parses the given xml string and fires events on the given SAX handler.
/// Docs: <https://developer.android.com/reference/android/util/Xml#parse(java.lang.String,%20org.xml.sax.ContentHandler)>
pub fn[T : @OrgXmlSax.IsContentHandler] Xml::parse_string_content_handler(
  xml : String,
  content_handler : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_xml__parse_string_content_handler.borrow_args(2)
  args.set_string(0, xml)
  let held1 = content_handler.as_content_handler().as_jobject()
  args.set_obj(1, held1)
  m_xml__parse_string_content_handler.invoke_static_void(args)
  args.drop_locals()
  m_xml__parse_string_content_handler.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Xml::cast(obj : T) -> Xml? {
  @JniRuntime.cast(obj.as_jobject())
}
