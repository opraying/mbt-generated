///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData>
/// java: androidx.wear.watchface.complications.data.SmallImageComplicationData
pub struct SmallImageComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData with fn from_jobject(
  obj,
) {
  SmallImageComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/SmallImageComplicationData")
}

///|
pub impl Eq for SmallImageComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImageComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImageComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImageComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImageComplicationData with Eq::{equal, not_equal}

///|
pub extend SmallImageComplicationData with Hash::{hash_combine, hash}

///|
pub extend SmallImageComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImageComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SmallImageComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SmallImageComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImageComplicationData {
  fn as_small_image_complication_data(Self) -> SmallImageComplicationData
}

///|
pub impl IsSmallImageComplicationData for SmallImageComplicationData with fn as_small_image_complication_data(
  self,
) {
  self
}

///|
pub extend SmallImageComplicationData with IsSmallImageComplicationData::{
  as_small_image_complication_data,
}

///|
pub impl IsComplicationData for SmallImageComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend SmallImageComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for SmallImageComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImageComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_small_image_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/SmallImageComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#Companion>
pub fn SmallImageComplicationData::get_companion() -> SmallImageComplicationData_Companion {
  match f_small_image_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SmallImageComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_small_image_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#TYPE>
pub fn SmallImageComplicationData::get_type() -> ComplicationType {
  match f_small_image_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_small_image_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#getContentDescription()>
pub fn SmallImageComplicationData::content_description(
  self : SmallImageComplicationData,
) -> ComplicationText? {
  let value = m_small_image_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_small_image_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SmallImageComplicationData::get_content_description(
  self : SmallImageComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_small_image_complication_data__get_content_description.invoke_obj_obj(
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
let m_small_image_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#hasPlaceholderFields()>
pub fn SmallImageComplicationData::has_placeholder_fields(
  self : SmallImageComplicationData,
) -> Bool {
  let value = m_small_image_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_small_image_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/SmallImageComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#SmallImageComplicationData(androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.SmallImageComplicationData)>
pub fn[
  T0 : IsSmallImage,
  T1 : IsComplicationText,
  T2 : @AndroidApp.IsPendingIntent,
  T3 : IsTimeRange,
  T4 : @AndroidSupportWearableComplications.IsComplicationData,
  T5 : @AndroidContent.IsComponentName,
  T8 : IsSmallImageComplicationData,
] SmallImageComplicationData::new(
  small_image : T0,
  content_description : T1?,
  tap_action : T2?,
  valid_time_range : T3?,
  cached_wire_complication_data : T4?,
  data_source : T5?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T8?,
) -> SmallImageComplicationData {
  let args = m_small_image_complication_data__new.borrow_args(9)
  let held0 = small_image.as_small_image().as_jobject()
  args.set_obj(0, held0)
  let held1 = match content_description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(5, held5)
  args.set_i32(6, persistence_policy)
  args.set_i32(7, display_policy)
  let held8 = match dynamic_value_invalidation_fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image_complication_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_small_image_complication_data__new.invoke_new(args)
  m_small_image_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => SmallImageComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_small_image_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#getSmallImage()>
pub fn SmallImageComplicationData::small_image(
  self : SmallImageComplicationData,
) -> SmallImage {
  let value = m_small_image_complication_data__small_image.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImage::from_jobject(obj)
  }
}

///|
let m_small_image_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData#toString()>
pub fn SmallImageComplicationData::to_string_(
  self : SmallImageComplicationData,
) -> String {
  let value = m_small_image_complication_data__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] SmallImageComplicationData::cast(
  obj : T,
) -> SmallImageComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn SmallImageComplicationData::tap_action(
  self : SmallImageComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn SmallImageComplicationData::valid_time_range(
  self : SmallImageComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn SmallImageComplicationData::data_source(
  self : SmallImageComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn SmallImageComplicationData::persistence_policy(
  self : SmallImageComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn SmallImageComplicationData::display_policy(
  self : SmallImageComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn SmallImageComplicationData::dynamic_value_invalidation_fallback(
  self : SmallImageComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn SmallImageComplicationData::validate(
  self : SmallImageComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn SmallImageComplicationData::is_tap_action_lost_due_to_serialization(
  self : SmallImageComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn SmallImageComplicationData::set_tap_action_lost_due_to_serialization(
  self : SmallImageComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn SmallImageComplicationData::as_wire_complication_data(
  self : SmallImageComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] SmallImageComplicationData::get_next_change_instant(
  self : SmallImageComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SmallImageComplicationData::equals(
  self : SmallImageComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] SmallImageComplicationData::equals_unevaluated(
  self : SmallImageComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn SmallImageComplicationData::hash_code(
  self : SmallImageComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
