///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData>
/// java: androidx.wear.watchface.complications.data.EmptyComplicationData
pub struct EmptyComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EmptyComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EmptyComplicationData with fn from_jobject(
  obj,
) {
  EmptyComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for EmptyComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/EmptyComplicationData")
}

///|
pub impl Eq for EmptyComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EmptyComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EmptyComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EmptyComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EmptyComplicationData with Eq::{equal, not_equal}

///|
pub extend EmptyComplicationData with Hash::{hash_combine, hash}

///|
pub extend EmptyComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for EmptyComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EmptyComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EmptyComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsEmptyComplicationData {
  fn as_empty_complication_data(Self) -> EmptyComplicationData
}

///|
pub impl IsEmptyComplicationData for EmptyComplicationData with fn as_empty_complication_data(
  self,
) {
  self
}

///|
pub extend EmptyComplicationData with IsEmptyComplicationData::{
  as_empty_complication_data,
}

///|
pub impl IsComplicationData for EmptyComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend EmptyComplicationData with IsComplicationData::{as_complication_data}

///|
pub impl @JavaLang.IsObject for EmptyComplicationData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EmptyComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_empty_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/EmptyComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/EmptyComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData#Companion>
pub fn EmptyComplicationData::get_companion() -> EmptyComplicationData_Companion {
  match f_empty_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      EmptyComplicationData_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EmptyComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_empty_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/EmptyComplicationData", b"TYPE", b"Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData#TYPE>
pub fn EmptyComplicationData::get_type() -> ComplicationType {
  match f_empty_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_empty_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/EmptyComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EmptyComplicationData::get_content_description(
  self : EmptyComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_empty_complication_data__get_content_description.invoke_obj_obj(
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
let m_empty_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/EmptyComplicationData", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData#EmptyComplicationData()>
pub fn EmptyComplicationData::new() -> EmptyComplicationData {
  let made = m_empty_complication_data__new.invoke_new_0()
  match made {
    Some(obj) => EmptyComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EmptyComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_empty_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/EmptyComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData#toString()>
pub fn EmptyComplicationData::to_string_(
  self : EmptyComplicationData,
) -> String {
  let value = m_empty_complication_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EmptyComplicationData::cast(
  obj : T,
) -> EmptyComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn EmptyComplicationData::tap_action(
  self : EmptyComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn EmptyComplicationData::valid_time_range(
  self : EmptyComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn EmptyComplicationData::data_source(
  self : EmptyComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn EmptyComplicationData::persistence_policy(
  self : EmptyComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn EmptyComplicationData::display_policy(
  self : EmptyComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn EmptyComplicationData::dynamic_value_invalidation_fallback(
  self : EmptyComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn EmptyComplicationData::validate(self : EmptyComplicationData) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn EmptyComplicationData::is_tap_action_lost_due_to_serialization(
  self : EmptyComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn EmptyComplicationData::set_tap_action_lost_due_to_serialization(
  self : EmptyComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn EmptyComplicationData::as_wire_complication_data(
  self : EmptyComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hasPlaceholderFields()>
pub fn EmptyComplicationData::has_placeholder_fields(
  self : EmptyComplicationData,
) -> Bool {
  self.as_complication_data().has_placeholder_fields()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] EmptyComplicationData::get_next_change_instant(
  self : EmptyComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EmptyComplicationData::equals(
  self : EmptyComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] EmptyComplicationData::equals_unevaluated(
  self : EmptyComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn EmptyComplicationData::hash_code(self : EmptyComplicationData) -> Int32 {
  self.as_complication_data().hash_code()
}
