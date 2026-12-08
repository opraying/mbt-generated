///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData>
/// java: androidx.wear.watchface.complications.data.LongTextComplicationData
pub struct LongTextComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData with fn from_jobject(
  obj,
) {
  LongTextComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/LongTextComplicationData")
}

///|
pub impl Eq for LongTextComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongTextComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongTextComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongTextComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongTextComplicationData with Eq::{equal, not_equal}

///|
pub extend LongTextComplicationData with Hash::{hash_combine, hash}

///|
pub extend LongTextComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for LongTextComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongTextComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongTextComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongTextComplicationData {
  fn as_long_text_complication_data(Self) -> LongTextComplicationData
}

///|
pub impl IsLongTextComplicationData for LongTextComplicationData with fn as_long_text_complication_data(
  self,
) {
  self
}

///|
pub extend LongTextComplicationData with IsLongTextComplicationData::{
  as_long_text_complication_data,
}

///|
pub impl IsComplicationData for LongTextComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend LongTextComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for LongTextComplicationData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LongTextComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_long_text_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/LongTextComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#Companion>
pub fn LongTextComplicationData::get_companion() -> LongTextComplicationData_Companion {
  match f_long_text_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LongTextComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_long_text_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#TYPE>
pub fn LongTextComplicationData::get_type() -> ComplicationType {
  match f_long_text_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getContentDescription()>
pub fn LongTextComplicationData::content_description(
  self : LongTextComplicationData,
) -> ComplicationText? {
  let value = m_long_text_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_long_text_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LongTextComplicationData::get_content_description(
  self : LongTextComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_long_text_complication_data__get_content_description.invoke_obj_obj(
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
let m_long_text_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] LongTextComplicationData::get_next_change_instant(
  self : LongTextComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_long_text_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_long_text_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#hasPlaceholderFields()>
pub fn LongTextComplicationData::has_placeholder_fields(
  self : LongTextComplicationData,
) -> Bool {
  let value = m_long_text_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_long_text_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getMonochromaticImage",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getMonochromaticImage()>
pub fn LongTextComplicationData::monochromatic_image(
  self : LongTextComplicationData,
) -> MonochromaticImage? {
  let value = m_long_text_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_long_text_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/LongTextComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#LongTextComplicationData(androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.LongTextComplicationData)>
pub fn[
  T0 : IsComplicationText,
  T1 : IsComplicationText,
  T2 : IsMonochromaticImage,
  T3 : IsSmallImage,
  T4 : IsComplicationText,
  T5 : @AndroidApp.IsPendingIntent,
  T6 : IsTimeRange,
  T7 : @AndroidSupportWearableComplications.IsComplicationData,
  T8 : @AndroidContent.IsComponentName,
  T11 : IsLongTextComplicationData,
] LongTextComplicationData::new(
  text : T0,
  title : T1?,
  monochromatic_image : T2?,
  small_image : T3?,
  content_description : T4?,
  tap_action : T5?,
  valid_time_range : T6?,
  cached_wire_complication_data : T7?,
  data_source : T8?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T11?,
) -> LongTextComplicationData {
  let args = m_long_text_complication_data__new.borrow_args(12)
  let held0 = text.as_complication_text().as_jobject()
  args.set_obj(0, held0)
  let held1 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(1, held1)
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
  let held4 = match content_description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(8, held8)
  args.set_i32(9, persistence_policy)
  args.set_i32(10, display_policy)
  let held11 = match dynamic_value_invalidation_fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_long_text_complication_data().as_jobject()
  }
  args.set_obj(11, held11)
  let made = m_long_text_complication_data__new.invoke_new(args)
  m_long_text_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held11)
  match made {
    Some(obj) => LongTextComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long_text_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getSmallImage()>
pub fn LongTextComplicationData::small_image(
  self : LongTextComplicationData,
) -> SmallImage? {
  let value = m_long_text_complication_data__small_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_long_text_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getText",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getText()>
pub fn LongTextComplicationData::text(
  self : LongTextComplicationData,
) -> ComplicationText {
  let value = m_long_text_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"getTitle",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#getTitle()>
pub fn LongTextComplicationData::title(
  self : LongTextComplicationData,
) -> ComplicationText? {
  let value = m_long_text_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_long_text_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData#toString()>
pub fn LongTextComplicationData::to_string_(
  self : LongTextComplicationData,
) -> String {
  let value = m_long_text_complication_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LongTextComplicationData::cast(
  obj : T,
) -> LongTextComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn LongTextComplicationData::tap_action(
  self : LongTextComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn LongTextComplicationData::valid_time_range(
  self : LongTextComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn LongTextComplicationData::data_source(
  self : LongTextComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn LongTextComplicationData::persistence_policy(
  self : LongTextComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn LongTextComplicationData::display_policy(
  self : LongTextComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn LongTextComplicationData::dynamic_value_invalidation_fallback(
  self : LongTextComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn LongTextComplicationData::validate(
  self : LongTextComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn LongTextComplicationData::is_tap_action_lost_due_to_serialization(
  self : LongTextComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn LongTextComplicationData::set_tap_action_lost_due_to_serialization(
  self : LongTextComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn LongTextComplicationData::as_wire_complication_data(
  self : LongTextComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LongTextComplicationData::equals(
  self : LongTextComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] LongTextComplicationData::equals_unevaluated(
  self : LongTextComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn LongTextComplicationData::hash_code(
  self : LongTextComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
