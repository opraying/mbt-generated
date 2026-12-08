///|
/// The XML parsing interface returned for an XML resource.
/// Docs: <https://developer.android.com/reference/android/content/res/XmlResourceParser>
/// java: android.content.res.XmlResourceParser
pub struct XmlResourceParser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for XmlResourceParser with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlResourceParser with fn from_jobject(obj) {
  XmlResourceParser(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlResourceParser with fn static_class_name() {
  Some(b"android/content/res/XmlResourceParser")
}

///|
pub impl Eq for XmlResourceParser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for XmlResourceParser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlResourceParser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlResourceParser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlResourceParser with Eq::{equal, not_equal}

///|
pub extend XmlResourceParser with Hash::{hash_combine, hash}

///|
pub extend XmlResourceParser with Show::{output, to_string}

///|
pub impl @debug.Debug for XmlResourceParser with fn to_repr(self) {
  @debug.Repr::opaque_(
    "XmlResourceParser",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlResourceParser with @debug.Debug::{to_repr}

///|
pub(open) trait IsXmlResourceParser {
  fn as_xml_resource_parser(Self) -> XmlResourceParser
}

///|
pub impl IsXmlResourceParser for XmlResourceParser with fn as_xml_resource_parser(
  self,
) {
  self
}

///|
pub extend XmlResourceParser with IsXmlResourceParser::{as_xml_resource_parser}

///|
pub impl @AndroidUtil.IsAttributeSet for XmlResourceParser with fn as_attribute_set(
  self,
) {
  @AndroidUtil.AttributeSet::from_jobject(self.0)
}

///|
pub extend XmlResourceParser with @AndroidUtil.IsAttributeSet::{
  as_attribute_set,
}

///|
pub impl @JavaLang.IsAutoCloseable for XmlResourceParser with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend XmlResourceParser with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for XmlResourceParser with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend XmlResourceParser with @JavaLang.IsObject::{as_object}

///|
pub impl @OrgXmlpullV1.IsXmlPullParser for XmlResourceParser with fn as_xml_pull_parser(
  self,
) {
  @OrgXmlpullV1.XmlPullParser::from_jobject(self.0)
}

///|
pub extend XmlResourceParser with @OrgXmlpullV1.IsXmlPullParser::{
  as_xml_pull_parser,
}

///|
let m_xml_resource_parser__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/XmlResourceParser", b"close", b"()V", false,
)

///|
/// Close this parser. Calls on the interface are no longer valid after this call.
/// Docs: <https://developer.android.com/reference/android/content/res/XmlResourceParser#close()>
pub fn XmlResourceParser::close(self : XmlResourceParser) -> Unit {
  m_xml_resource_parser__close.invoke_void_0(self.0)
}

///|
let m_xml_resource_parser__get_attribute_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/XmlResourceParser", b"getAttributeNamespace", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/XmlResourceParser#getAttributeNamespace(int)>
pub fn XmlResourceParser::get_attribute_namespace(
  self : XmlResourceParser,
  index : Int32,
) -> String? {
  let value = m_xml_resource_parser__get_attribute_namespace.invoke_string_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] XmlResourceParser::cast(
  obj : T,
) -> XmlResourceParser? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the resource ID associated with the given attribute name.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeNameResource(int)>
pub fn XmlResourceParser::get_attribute_name_resource(
  self : XmlResourceParser,
  index : Int32,
) -> Int32 {
  self.as_attribute_set().get_attribute_name_resource(index)
}

///|
/// Return the index of the value of 'attribute' in the list 'options'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeListValue(java.lang.String,%20java.lang.String,%20java.lang.String[],%20int)>
pub fn XmlResourceParser::get_attribute_list_value_string_string_array_string_int(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  options : @JniRuntime.JObjectArray[@JavaLang.JString],
  default_value : Int32,
) -> Int32 {
  self
  .as_attribute_set()
  .get_attribute_list_value_string_string_array_string_int(
    namespace_, attribute, options, default_value,
  )
}

///|
/// Return the boolean value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeBooleanValue(java.lang.String,%20java.lang.String,%20boolean)>
pub fn XmlResourceParser::get_attribute_boolean_value_string_string_bool(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  default_value : Bool,
) -> Bool {
  self
  .as_attribute_set()
  .get_attribute_boolean_value_string_string_bool(
    namespace_, attribute, default_value,
  )
}

///|
/// Return the value of 'attribute' as a resource identifier.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeResourceValue(java.lang.String,%20java.lang.String,%20int)>
pub fn XmlResourceParser::get_attribute_resource_value_string_string_int(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  self
  .as_attribute_set()
  .get_attribute_resource_value_string_string_int(
    namespace_, attribute, default_value,
  )
}

///|
/// Return the integer value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeIntValue(java.lang.String,%20java.lang.String,%20int)>
pub fn XmlResourceParser::get_attribute_int_value_string_string_int(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  self
  .as_attribute_set()
  .get_attribute_int_value_string_string_int(
    namespace_, attribute, default_value,
  )
}

///|
/// Return the boolean value of 'attribute' that is formatted as an unsigned value.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeUnsignedIntValue(java.lang.String,%20java.lang.String,%20int)>
pub fn XmlResourceParser::get_attribute_unsigned_int_value_string_string_int(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  default_value : Int32,
) -> Int32 {
  self
  .as_attribute_set()
  .get_attribute_unsigned_int_value_string_string_int(
    namespace_, attribute, default_value,
  )
}

///|
/// Return the float value of 'attribute'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeFloatValue(java.lang.String,%20java.lang.String,%20float)>
pub fn XmlResourceParser::get_attribute_float_value_string_string_float(
  self : XmlResourceParser,
  namespace_ : String,
  attribute : String,
  default_value : Float,
) -> Float {
  self
  .as_attribute_set()
  .get_attribute_float_value_string_string_float(
    namespace_, attribute, default_value,
  )
}

///|
/// Return the index of the value of attribute at 'index' in the list 'options'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeListValue(int,%20java.lang.String[],%20int)>
pub fn XmlResourceParser::get_attribute_list_value(
  self : XmlResourceParser,
  index : Int32,
  options : @JniRuntime.JObjectArray[@JavaLang.JString],
  default_value : Int32,
) -> Int32 {
  self
  .as_attribute_set()
  .get_attribute_list_value(index, options, default_value)
}

///|
/// Return the boolean value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeBooleanValue(int,%20boolean)>
pub fn XmlResourceParser::get_attribute_boolean_value(
  self : XmlResourceParser,
  index : Int32,
  default_value : Bool,
) -> Bool {
  self.as_attribute_set().get_attribute_boolean_value(index, default_value)
}

///|
/// Return the value of attribute at 'index' as a resource identifier.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeResourceValue(int,%20int)>
pub fn XmlResourceParser::get_attribute_resource_value(
  self : XmlResourceParser,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  self.as_attribute_set().get_attribute_resource_value(index, default_value)
}

///|
/// Return the integer value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeIntValue(int,%20int)>
pub fn XmlResourceParser::get_attribute_int_value(
  self : XmlResourceParser,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  self.as_attribute_set().get_attribute_int_value(index, default_value)
}

///|
/// Return the integer value of attribute at 'index' that is formatted as an unsigned value.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeUnsignedIntValue(int,%20int)>
pub fn XmlResourceParser::get_attribute_unsigned_int_value(
  self : XmlResourceParser,
  index : Int32,
  default_value : Int32,
) -> Int32 {
  self.as_attribute_set().get_attribute_unsigned_int_value(index, default_value)
}

///|
/// Return the float value of attribute at 'index'.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getAttributeFloatValue(int,%20float)>
pub fn XmlResourceParser::get_attribute_float_value(
  self : XmlResourceParser,
  index : Int32,
  default_value : Float,
) -> Float {
  self.as_attribute_set().get_attribute_float_value(index, default_value)
}

///|
/// Return the value of the "id" attribute or null if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getIdAttribute()>
pub fn XmlResourceParser::id_attribute(self : XmlResourceParser) -> String? {
  self.as_attribute_set().id_attribute()
}

///|
/// Return the value of the "class" attribute or null if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getClassAttribute()>
pub fn XmlResourceParser::class_attribute(self : XmlResourceParser) -> String? {
  self.as_attribute_set().class_attribute()
}

///|
/// Return the integer value of the "id" attribute or defaultValue if there is none.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getIdAttributeResourceValue(int)>
pub fn XmlResourceParser::get_id_attribute_resource_value(
  self : XmlResourceParser,
  default_value : Int32,
) -> Int32 {
  self.as_attribute_set().get_id_attribute_resource_value(default_value)
}

///|
/// Return the value of the "style" attribute or 0 if there is not one.
/// Docs: <https://developer.android.com/reference/android/util/AttributeSet#getStyleAttribute()>
pub fn XmlResourceParser::style_attribute(self : XmlResourceParser) -> Int32 {
  self.as_attribute_set().style_attribute()
}
