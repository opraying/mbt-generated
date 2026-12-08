///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData.Companion>
/// java: androidx.wear.watchface.XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData$Companion
pub struct XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn from_jobject(
  obj,
) {
  XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion(
    obj,
  )
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData$Companion",
  )
}

///|
pub impl Eq for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion {
  fn as_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion(
    Self,
  ) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion
}

///|
pub impl IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn as_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion(
  self,
) {
  self
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion::{
  as_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion,
}

///|
pub impl @JavaLang.IsObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData$Companion",
  b"inflate", b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;FF)Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData.Companion#inflate(android.content.res.Resources,%20android.content.res.XmlResourceParser,%20float,%20float)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion::inflate(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion,
  resources : T0,
  parser : T1,
  complication_scale_x : Float,
  complication_scale_y : Float,
) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData {
  let args = m_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion__inflate.borrow_args(
    4,
  )
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, complication_scale_x)
  args.set_f32(3, complication_scale_y)
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion__inflate.invoke_obj(
    self.0,
    args,
  )
  m_xml_schema_and_complication_slots_definition_complication_slot_static_data_companion__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion::cast(
  obj : T,
) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
