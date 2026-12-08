///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.Companion>
/// java: androidx.wear.watchface.XmlSchemaAndComplicationSlotsDefinition$Companion
pub struct XmlSchemaAndComplicationSlotsDefinition_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_Companion with fn from_jobject(
  obj,
) {
  XmlSchemaAndComplicationSlotsDefinition_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$Companion",
  )
}

///|
pub impl Eq for XmlSchemaAndComplicationSlotsDefinition_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for XmlSchemaAndComplicationSlotsDefinition_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlSchemaAndComplicationSlotsDefinition_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for XmlSchemaAndComplicationSlotsDefinition_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "XmlSchemaAndComplicationSlotsDefinition_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsXmlSchemaAndComplicationSlotsDefinition_Companion {
  fn as_xml_schema_and_complication_slots_definition_companion(Self) -> XmlSchemaAndComplicationSlotsDefinition_Companion
}

///|
pub impl IsXmlSchemaAndComplicationSlotsDefinition_Companion for XmlSchemaAndComplicationSlotsDefinition_Companion with fn as_xml_schema_and_complication_slots_definition_companion(
  self,
) {
  self
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with IsXmlSchemaAndComplicationSlotsDefinition_Companion::{
  as_xml_schema_and_complication_slots_definition_companion,
}

///|
pub impl @JavaLang.IsObject for XmlSchemaAndComplicationSlotsDefinition_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_xml_schema_and_complication_slots_definition_companion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$Companion", b"inflate",
  b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;)Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.Companion#inflate(android.content.res.Resources,%20android.content.res.XmlResourceParser)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] XmlSchemaAndComplicationSlotsDefinition_Companion::inflate(
  self : XmlSchemaAndComplicationSlotsDefinition_Companion,
  resources : T0,
  parser : T1,
) -> XmlSchemaAndComplicationSlotsDefinition raise @JniRuntime.JniError {
  let value = m_xml_schema_and_complication_slots_definition_companion__inflate.invoke_obj_obj_obj(
    self.0,
    resources.as_resources().as_jobject(),
    parser.as_xml_resource_parser().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => XmlSchemaAndComplicationSlotsDefinition::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] XmlSchemaAndComplicationSlotsDefinition_Companion::cast(
  obj : T,
) -> XmlSchemaAndComplicationSlotsDefinition_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
