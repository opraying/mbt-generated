///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData>
/// java: androidx.wear.watchface.XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData
pub struct XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn from_jobject(
  obj,
) {
  XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  )
}

///|
pub impl Eq for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with Eq::{
  equal,
  not_equal,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with Hash::{
  hash_combine,
  hash,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData {
  fn as_xml_schema_and_complication_slots_definition_complication_slot_static_data(
    Self,
  ) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData
}

///|
pub impl IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn as_xml_schema_and_complication_slots_definition_complication_slot_static_data(
  self,
) {
  self
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with IsXmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::{
  as_xml_schema_and_complication_slots_definition_complication_slot_static_data,
}

///|
pub impl @JavaLang.IsObject for XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData with @JavaLang.IsObject::{
  as_object,
}

///|
let f_xml_schema_and_complication_slots_definition_complication_slot_static_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"Companion", b"Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#Companion>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::get_companion() -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion {
  match
    f_xml_schema_and_complication_slots_definition_complication_slot_static_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData_Companion::from_jobject(
        obj,
      )
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__accessibility_traversal_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getAccessibilityTraversalIndex", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getAccessibilityTraversalIndex()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::accessibility_traversal_index(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @JavaLang.Integer? {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__accessibility_traversal_index.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounding_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getBoundingArc", b"()Landroidx/wear/watchface/BoundingArc;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getBoundingArc()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::bounding_arc(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> BoundingArc? {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounding_arc.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(BoundingArc::from_jobject(obj))
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getBounds", b"()Landroidx/wear/watchface/complications/ComplicationSlotBounds;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getBounds()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::bounds(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @AndroidxWearWatchfaceComplications.ComplicationSlotBounds {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplications.ComplicationSlotBounds::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplications.ComplicationSlotBounds::from_jobject(
        obj,
      )
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounds_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getBoundsType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getBoundsType()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::bounds_type(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> Int32 {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__bounds_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__default_data_source_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getDefaultDataSourcePolicy", b"()Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getDefaultDataSourcePolicy()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::default_data_source_policy(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__default_data_source_policy.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy::from_jobject(
        obj,
      )
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__fixed_complication_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getFixedComplicationDataSource", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getFixedComplicationDataSource()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::fixed_complication_data_source(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> Bool {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__fixed_complication_data_source.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__initially_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getInitiallyEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getInitiallyEnabled()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::initially_enabled(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> Bool {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__initially_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getNameResourceId", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getNameResourceId()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::name_resource_id(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @JavaLang.Integer? {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__name_resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"<init>", b"(ILjava/lang/Integer;ILandroidx/wear/watchface/complications/ComplicationSlotBounds;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;ZZLjava/lang/Integer;Ljava/lang/Integer;Landroidx/wear/watchface/BoundingArc;)V",
  false,
)

///|
/// signature: (ILjava/lang/Integer;ILandroidx/wear/watchface/complications/ComplicationSlotBounds;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;ZZLjava/lang/Integer;Ljava/lang/Integer;Landroidx/wear/watchface/BoundingArc;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#ComplicationSlotStaticData(int,%20java.lang.Integer,%20int,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20boolean,%20boolean,%20java.lang.Integer,%20java.lang.Integer,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T1 : @JavaLang.IsInteger,
  T3 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T4 : @JavaUtil.IsList,
  T5 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T8 : @JavaLang.IsInteger,
  T9 : @JavaLang.IsInteger,
  T10 : IsBoundingArc,
] XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::new(
  slot_id : Int32,
  accessibility_traversal_index : T1?,
  bounds_type : Int32,
  bounds : T3,
  supported_types : T4,
  default_data_source_policy : T5,
  initially_enabled : Bool,
  fixed_complication_data_source : Bool,
  name_resource_id : T8?,
  screen_reader_name_resource_id : T9?,
  bounding_arc : T10?,
) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData {
  let args = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__new.borrow_args(
    11,
  )
  args.set_i32(0, slot_id)
  let held1 = match accessibility_traversal_index {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, bounds_type)
  let held3 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(3, held3)
  let held4 = supported_types.as_list().as_jobject()
  args.set_obj(4, held4)
  let held5 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(5, held5)
  args.set_bool(6, initially_enabled)
  args.set_bool(7, fixed_complication_data_source)
  let held8 = match name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(8, held8)
  let held9 = match screen_reader_name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(9, held9)
  let held10 = match bounding_arc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bounding_arc().as_jobject()
  }
  args.set_obj(10, held10)
  let made = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__new.invoke_new(
    args,
  )
  m_xml_schema_and_complication_slots_definition_complication_slot_static_data__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  match made {
    Some(obj) =>
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__screen_reader_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getScreenReaderNameResourceId", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getScreenReaderNameResourceId()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::screen_reader_name_resource_id(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @JavaLang.Integer? {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__screen_reader_name_resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__slot_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getSlotId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getSlotId()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::slot_id(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> Int32 {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__slot_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_xml_schema_and_complication_slots_definition_complication_slot_static_data__supported_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData",
  b"getSupportedTypes", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/complications/data/ComplicationType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition.ComplicationSlotStaticData#getSupportedTypes()>
pub fn XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::supported_types(
  self : XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
) -> @JavaUtil.List[@AndroidxWearWatchfaceComplicationsData.ComplicationType] {
  let value = m_xml_schema_and_complication_slots_definition_complication_slot_static_data__supported_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData::cast(
  obj : T,
) -> XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData? {
  @JniRuntime.cast(obj.as_jobject())
}
