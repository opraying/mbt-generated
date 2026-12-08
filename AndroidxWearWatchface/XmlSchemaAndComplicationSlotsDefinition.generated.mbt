///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition>
/// java: androidx.wear.watchface.XmlSchemaAndComplicationSlotsDefinition
pub struct XmlSchemaAndComplicationSlotsDefinition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition with fn from_jobject(
  obj,
) {
  XmlSchemaAndComplicationSlotsDefinition(obj)
}

///|
pub impl @JniRuntime.JavaObject for XmlSchemaAndComplicationSlotsDefinition with fn static_class_name() {
  Some(b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition")
}

///|
pub impl Eq for XmlSchemaAndComplicationSlotsDefinition with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for XmlSchemaAndComplicationSlotsDefinition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for XmlSchemaAndComplicationSlotsDefinition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with Eq::{equal, not_equal}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with Hash::{
  hash_combine,
  hash,
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for XmlSchemaAndComplicationSlotsDefinition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "XmlSchemaAndComplicationSlotsDefinition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with @debug.Debug::{to_repr}

///|
pub(open) trait IsXmlSchemaAndComplicationSlotsDefinition {
  fn as_xml_schema_and_complication_slots_definition(Self) -> XmlSchemaAndComplicationSlotsDefinition
}

///|
pub impl IsXmlSchemaAndComplicationSlotsDefinition for XmlSchemaAndComplicationSlotsDefinition with fn as_xml_schema_and_complication_slots_definition(
  self,
) {
  self
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with IsXmlSchemaAndComplicationSlotsDefinition::{
  as_xml_schema_and_complication_slots_definition,
}

///|
pub impl @JavaLang.IsObject for XmlSchemaAndComplicationSlotsDefinition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend XmlSchemaAndComplicationSlotsDefinition with @JavaLang.IsObject::{
  as_object,
}

///|
let f_xml_schema_and_complication_slots_definition__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"Companion",
  b"Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#Companion>
pub fn XmlSchemaAndComplicationSlotsDefinition::get_companion() -> XmlSchemaAndComplicationSlotsDefinition_Companion {
  match
    f_xml_schema_and_complication_slots_definition__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      XmlSchemaAndComplicationSlotsDefinition_Companion::from_jobject(obj)
  }
}

///|
let m_xml_schema_and_complication_slots_definition__build_complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"buildComplicationSlotsManager",
  b"(Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/ComplicationSlotInflationFactory;)Landroidx/wear/watchface/ComplicationSlotsManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#buildComplicationSlotsManager(androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.ComplicationSlotInflationFactory)>
pub fn[
  T0 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T1 : IsComplicationSlotInflationFactory,
] XmlSchemaAndComplicationSlotsDefinition::build_complication_slots_manager(
  self : XmlSchemaAndComplicationSlotsDefinition,
  current_user_style_repository : T0,
  complication_slot_inflation_factory : T1,
) -> ComplicationSlotsManager {
  let value = m_xml_schema_and_complication_slots_definition__build_complication_slots_manager.invoke_obj_obj_obj(
    self.0,
    current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject(),
    complication_slot_inflation_factory
    .as_complication_slot_inflation_factory()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_xml_schema_and_complication_slots_definition__complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"getComplicationSlots",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#getComplicationSlots()>
pub fn XmlSchemaAndComplicationSlotsDefinition::complication_slots(
  self : XmlSchemaAndComplicationSlotsDefinition,
) -> @JavaUtil.List[
  XmlSchemaAndComplicationSlotsDefinition_ComplicationSlotStaticData,
] {
  let value = m_xml_schema_and_complication_slots_definition__complication_slots.invoke_obj_0(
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
let m_xml_schema_and_complication_slots_definition__flavors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"getFlavors",
  b"()Landroidx/wear/watchface/style/UserStyleFlavors;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#getFlavors()>
pub fn XmlSchemaAndComplicationSlotsDefinition::flavors(
  self : XmlSchemaAndComplicationSlotsDefinition,
) -> @AndroidxWearWatchfaceStyle.UserStyleFlavors? {
  let value = m_xml_schema_and_complication_slots_definition__flavors.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(obj))
  }
}

///|
let m_xml_schema_and_complication_slots_definition__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSchema;Ljava/util/List;Landroidx/wear/watchface/style/UserStyleFlavors;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSchema;Ljava/util/List<Landroidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition$ComplicationSlotStaticData;>;Landroidx/wear/watchface/style/UserStyleFlavors;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#XmlSchemaAndComplicationSlotsDefinition(androidx.wear.watchface.style.UserStyleSchema,%20java.util.List,%20androidx.wear.watchface.style.UserStyleFlavors)>
pub fn[
  T0 : @AndroidxWearWatchfaceStyle.IsUserStyleSchema,
  T1 : @JavaUtil.IsList,
  T2 : @AndroidxWearWatchfaceStyle.IsUserStyleFlavors,
] XmlSchemaAndComplicationSlotsDefinition::new(
  schema : T0?,
  complication_slots : T1,
  flavors : T2?,
) -> XmlSchemaAndComplicationSlotsDefinition {
  let args = m_xml_schema_and_complication_slots_definition__new.borrow_args(3)
  let held0 = match schema {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_schema().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = complication_slots.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = match flavors {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_style_flavors().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_xml_schema_and_complication_slots_definition__new.invoke_new(
    args,
  )
  m_xml_schema_and_complication_slots_definition__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => XmlSchemaAndComplicationSlotsDefinition::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      XmlSchemaAndComplicationSlotsDefinition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_xml_schema_and_complication_slots_definition__schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition", b"getSchema",
  b"()Landroidx/wear/watchface/style/UserStyleSchema;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/XmlSchemaAndComplicationSlotsDefinition#getSchema()>
pub fn XmlSchemaAndComplicationSlotsDefinition::schema(
  self : XmlSchemaAndComplicationSlotsDefinition,
) -> @AndroidxWearWatchfaceStyle.UserStyleSchema? {
  let value = m_xml_schema_and_complication_slots_definition__schema.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] XmlSchemaAndComplicationSlotsDefinition::cast(
  obj : T,
) -> XmlSchemaAndComplicationSlotsDefinition? {
  @JniRuntime.cast(obj.as_jobject())
}
