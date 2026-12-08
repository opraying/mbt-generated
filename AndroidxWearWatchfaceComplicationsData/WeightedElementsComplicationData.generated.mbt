///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData>
/// java: androidx.wear.watchface.complications.data.WeightedElementsComplicationData
pub struct WeightedElementsComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData with fn from_jobject(
  obj,
) {
  WeightedElementsComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  )
}

///|
pub impl Eq for WeightedElementsComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WeightedElementsComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WeightedElementsComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeightedElementsComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeightedElementsComplicationData with Eq::{equal, not_equal}

///|
pub extend WeightedElementsComplicationData with Hash::{hash_combine, hash}

///|
pub extend WeightedElementsComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for WeightedElementsComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WeightedElementsComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WeightedElementsComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsWeightedElementsComplicationData {
  fn as_weighted_elements_complication_data(Self) -> WeightedElementsComplicationData
}

///|
pub impl IsWeightedElementsComplicationData for WeightedElementsComplicationData with fn as_weighted_elements_complication_data(
  self,
) {
  self
}

///|
pub extend WeightedElementsComplicationData with IsWeightedElementsComplicationData::{
  as_weighted_elements_complication_data,
}

///|
pub impl IsComplicationData for WeightedElementsComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for WeightedElementsComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_weighted_elements_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"Companion", b"Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#Companion>
pub fn WeightedElementsComplicationData::get_companion() -> WeightedElementsComplicationData_Companion {
  match f_weighted_elements_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_weighted_elements_complication_data__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"PLACEHOLDER", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#PLACEHOLDER>
pub fn WeightedElementsComplicationData::get_placeholder() -> @JavaUtil.List[
  @JniRuntime.JObject,
] {
  match f_weighted_elements_complication_data__placeholder.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let f_weighted_elements_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"TYPE", b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#TYPE>
pub fn WeightedElementsComplicationData::get_type() -> ComplicationType {
  match f_weighted_elements_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getContentDescription", b"()Landroidx/wear/watchface/complications/data/ComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getContentDescription()>
pub fn WeightedElementsComplicationData::content_description(
  self : WeightedElementsComplicationData,
) -> ComplicationText? {
  let value = m_weighted_elements_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_weighted_elements_complication_data__element_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getElementBackgroundColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getElementBackgroundColor()>
pub fn WeightedElementsComplicationData::element_background_color(
  self : WeightedElementsComplicationData,
) -> Int32 {
  let value = m_weighted_elements_complication_data__element_background_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_weighted_elements_complication_data__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getElements", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getElements()>
pub fn WeightedElementsComplicationData::elements(
  self : WeightedElementsComplicationData,
) -> @JavaUtil.List[WeightedElementsComplicationData_Element] {
  let value = m_weighted_elements_complication_data__elements.invoke_obj_0(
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
let m_weighted_elements_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getContentDescription", b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WeightedElementsComplicationData::get_content_description(
  self : WeightedElementsComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_weighted_elements_complication_data__get_content_description.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidSupportWearableComplications.TimeDependentText::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_weighted_elements_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getNextChangeInstant", b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] WeightedElementsComplicationData::get_next_change_instant(
  self : WeightedElementsComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_weighted_elements_complication_data__get_next_change_instant.invoke_obj_obj(
    self.0,
    after_instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"hasPlaceholderFields", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#hasPlaceholderFields()>
pub fn WeightedElementsComplicationData::has_placeholder_fields(
  self : WeightedElementsComplicationData,
) -> Bool {
  let value = m_weighted_elements_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_weighted_elements_complication_data__max_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getMaxElements", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getMaxElements()>
pub fn WeightedElementsComplicationData::max_elements() -> Int32 {
  let value = m_weighted_elements_complication_data__max_elements.invoke_static_i32_0()
  value
}

///|
let m_weighted_elements_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getMonochromaticImage", b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getMonochromaticImage()>
pub fn WeightedElementsComplicationData::monochromatic_image(
  self : WeightedElementsComplicationData,
) -> MonochromaticImage? {
  let value = m_weighted_elements_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_weighted_elements_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"<init>", b"(Ljava/util/List;ILandroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/WeightedElementsComplicationData;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element;>;ILandroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/WeightedElementsComplicationData;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#WeightedElementsComplicationData(java.util.List,%20int,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.WeightedElementsComplicationData)>
pub fn[
  T0 : @JavaUtil.IsList,
  T2 : IsMonochromaticImage,
  T3 : IsSmallImage,
  T4 : IsComplicationText,
  T5 : IsComplicationText,
  T6 : IsComplicationText,
  T7 : @AndroidApp.IsPendingIntent,
  T8 : IsTimeRange,
  T9 : @AndroidSupportWearableComplications.IsComplicationData,
  T10 : @AndroidContent.IsComponentName,
  T13 : IsWeightedElementsComplicationData,
] WeightedElementsComplicationData::new(
  elements : T0,
  element_background_color : Int32,
  monochromatic_image : T2?,
  small_image : T3?,
  title : T4?,
  text : T5?,
  content_description : T6?,
  tap_action : T7?,
  valid_time_range : T8?,
  cached_wire_complication_data : T9?,
  data_source : T10?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T13?,
) -> WeightedElementsComplicationData {
  let args = m_weighted_elements_complication_data__new.borrow_args(14)
  let held0 = elements.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, element_background_color)
  let held2 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match content_description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(8, held8)
  let held9 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(9, held9)
  let held10 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(10, held10)
  args.set_i32(11, persistence_policy)
  args.set_i32(12, display_policy)
  let held13 = match dynamic_value_invalidation_fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_weighted_elements_complication_data().as_jobject()
  }
  args.set_obj(13, held13)
  let made = m_weighted_elements_complication_data__new.invoke_new(args)
  m_weighted_elements_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held13)
  match made {
    Some(obj) => WeightedElementsComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_weighted_elements_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getSmallImage", b"()Landroidx/wear/watchface/complications/data/SmallImage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getSmallImage()>
pub fn WeightedElementsComplicationData::small_image(
  self : WeightedElementsComplicationData,
) -> SmallImage? {
  let value = m_weighted_elements_complication_data__small_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_weighted_elements_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getText", b"()Landroidx/wear/watchface/complications/data/ComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getText()>
pub fn WeightedElementsComplicationData::text(
  self : WeightedElementsComplicationData,
) -> ComplicationText? {
  let value = m_weighted_elements_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_weighted_elements_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"getTitle", b"()Landroidx/wear/watchface/complications/data/ComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#getTitle()>
pub fn WeightedElementsComplicationData::title(
  self : WeightedElementsComplicationData,
) -> ComplicationText? {
  let value = m_weighted_elements_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_weighted_elements_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#toString()>
pub fn WeightedElementsComplicationData::to_string_(
  self : WeightedElementsComplicationData,
) -> String {
  let value = m_weighted_elements_complication_data__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_weighted_elements_complication_data__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData",
  b"validate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData#validate()>
pub fn WeightedElementsComplicationData::validate(
  self : WeightedElementsComplicationData,
) -> Unit {
  m_weighted_elements_complication_data__validate.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] WeightedElementsComplicationData::cast(
  obj : T,
) -> WeightedElementsComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn WeightedElementsComplicationData::tap_action(
  self : WeightedElementsComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn WeightedElementsComplicationData::valid_time_range(
  self : WeightedElementsComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn WeightedElementsComplicationData::data_source(
  self : WeightedElementsComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn WeightedElementsComplicationData::persistence_policy(
  self : WeightedElementsComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn WeightedElementsComplicationData::display_policy(
  self : WeightedElementsComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn WeightedElementsComplicationData::dynamic_value_invalidation_fallback(
  self : WeightedElementsComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn WeightedElementsComplicationData::is_tap_action_lost_due_to_serialization(
  self : WeightedElementsComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn WeightedElementsComplicationData::set_tap_action_lost_due_to_serialization(
  self : WeightedElementsComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn WeightedElementsComplicationData::as_wire_complication_data(
  self : WeightedElementsComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WeightedElementsComplicationData::equals(
  self : WeightedElementsComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] WeightedElementsComplicationData::equals_unevaluated(
  self : WeightedElementsComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn WeightedElementsComplicationData::hash_code(
  self : WeightedElementsComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
