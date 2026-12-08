///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData>
/// java: androidx.wear.watchface.complications.data.ShortTextComplicationData
pub struct ShortTextComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData with fn from_jobject(
  obj,
) {
  ShortTextComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ShortTextComplicationData")
}

///|
pub impl Eq for ShortTextComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortTextComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortTextComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortTextComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortTextComplicationData with Eq::{equal, not_equal}

///|
pub extend ShortTextComplicationData with Hash::{hash_combine, hash}

///|
pub extend ShortTextComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortTextComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShortTextComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortTextComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortTextComplicationData {
  fn as_short_text_complication_data(Self) -> ShortTextComplicationData
}

///|
pub impl IsShortTextComplicationData for ShortTextComplicationData with fn as_short_text_complication_data(
  self,
) {
  self
}

///|
pub extend ShortTextComplicationData with IsShortTextComplicationData::{
  as_short_text_complication_data,
}

///|
pub impl IsComplicationData for ShortTextComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend ShortTextComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for ShortTextComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortTextComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_short_text_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/ShortTextComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#Companion>
pub fn ShortTextComplicationData::get_companion() -> ShortTextComplicationData_Companion {
  match f_short_text_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ShortTextComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ShortTextComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_short_text_complication_data__max_text_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"MAX_TEXT_LENGTH",
  b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#MAX_TEXT_LENGTH>
pub fn ShortTextComplicationData::get_max_text_length() -> Int32 {
  f_short_text_complication_data__max_text_length.get_static_i32()
}

///|
let f_short_text_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#TYPE>
pub fn ShortTextComplicationData::get_type() -> ComplicationType {
  match f_short_text_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_short_text_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getContentDescription()>
pub fn ShortTextComplicationData::content_description(
  self : ShortTextComplicationData,
) -> ComplicationText? {
  let value = m_short_text_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_short_text_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ShortTextComplicationData::get_content_description(
  self : ShortTextComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_short_text_complication_data__get_content_description.invoke_obj_obj(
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
let m_short_text_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] ShortTextComplicationData::get_next_change_instant(
  self : ShortTextComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_short_text_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_short_text_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#hasPlaceholderFields()>
pub fn ShortTextComplicationData::has_placeholder_fields(
  self : ShortTextComplicationData,
) -> Bool {
  let value = m_short_text_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_short_text_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getMonochromaticImage",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getMonochromaticImage()>
pub fn ShortTextComplicationData::monochromatic_image(
  self : ShortTextComplicationData,
) -> MonochromaticImage? {
  let value = m_short_text_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_short_text_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/ShortTextComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#ShortTextComplicationData(androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.ShortTextComplicationData)>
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
  T11 : IsShortTextComplicationData,
] ShortTextComplicationData::new(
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
) -> ShortTextComplicationData {
  let args = m_short_text_complication_data__new.borrow_args(12)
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
    Some(obj) => obj.as_short_text_complication_data().as_jobject()
  }
  args.set_obj(11, held11)
  let made = m_short_text_complication_data__new.invoke_new(args)
  m_short_text_complication_data__new.release_args()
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
    Some(obj) => ShortTextComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShortTextComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_short_text_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getSmallImage()>
pub fn ShortTextComplicationData::small_image(
  self : ShortTextComplicationData,
) -> SmallImage? {
  let value = m_short_text_complication_data__small_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_short_text_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getText",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getText()>
pub fn ShortTextComplicationData::text(
  self : ShortTextComplicationData,
) -> ComplicationText {
  let value = m_short_text_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
let m_short_text_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"getTitle",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#getTitle()>
pub fn ShortTextComplicationData::title(
  self : ShortTextComplicationData,
) -> ComplicationText? {
  let value = m_short_text_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_short_text_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ShortTextComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData#toString()>
pub fn ShortTextComplicationData::to_string_(
  self : ShortTextComplicationData,
) -> String {
  let value = m_short_text_complication_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortTextComplicationData::cast(
  obj : T,
) -> ShortTextComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn ShortTextComplicationData::tap_action(
  self : ShortTextComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn ShortTextComplicationData::valid_time_range(
  self : ShortTextComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn ShortTextComplicationData::data_source(
  self : ShortTextComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn ShortTextComplicationData::persistence_policy(
  self : ShortTextComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn ShortTextComplicationData::display_policy(
  self : ShortTextComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn ShortTextComplicationData::dynamic_value_invalidation_fallback(
  self : ShortTextComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn ShortTextComplicationData::validate(
  self : ShortTextComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn ShortTextComplicationData::is_tap_action_lost_due_to_serialization(
  self : ShortTextComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn ShortTextComplicationData::set_tap_action_lost_due_to_serialization(
  self : ShortTextComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn ShortTextComplicationData::as_wire_complication_data(
  self : ShortTextComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ShortTextComplicationData::equals(
  self : ShortTextComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] ShortTextComplicationData::equals_unevaluated(
  self : ShortTextComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn ShortTextComplicationData::hash_code(
  self : ShortTextComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
