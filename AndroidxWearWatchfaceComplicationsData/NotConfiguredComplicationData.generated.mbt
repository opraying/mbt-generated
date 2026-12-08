///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData>
/// java: androidx.wear.watchface.complications.data.NotConfiguredComplicationData
pub struct NotConfiguredComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData with fn from_jobject(
  obj,
) {
  NotConfiguredComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData",
  )
}

///|
pub impl Eq for NotConfiguredComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotConfiguredComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotConfiguredComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotConfiguredComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotConfiguredComplicationData with Eq::{equal, not_equal}

///|
pub extend NotConfiguredComplicationData with Hash::{hash_combine, hash}

///|
pub extend NotConfiguredComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for NotConfiguredComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotConfiguredComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotConfiguredComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotConfiguredComplicationData {
  fn as_not_configured_complication_data(Self) -> NotConfiguredComplicationData
}

///|
pub impl IsNotConfiguredComplicationData for NotConfiguredComplicationData with fn as_not_configured_complication_data(
  self,
) {
  self
}

///|
pub extend NotConfiguredComplicationData with IsNotConfiguredComplicationData::{
  as_not_configured_complication_data,
}

///|
pub impl IsComplicationData for NotConfiguredComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend NotConfiguredComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for NotConfiguredComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotConfiguredComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_not_configured_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/NotConfiguredComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData#Companion>
pub fn NotConfiguredComplicationData::get_companion() -> NotConfiguredComplicationData_Companion {
  match f_not_configured_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NotConfiguredComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotConfiguredComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_not_configured_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData#TYPE>
pub fn NotConfiguredComplicationData::get_type() -> ComplicationType {
  match f_not_configured_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_not_configured_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NotConfiguredComplicationData::get_content_description(
  self : NotConfiguredComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_not_configured_complication_data__get_content_description.invoke_obj_obj(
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
let m_not_configured_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData#NotConfiguredComplicationData()>
pub fn NotConfiguredComplicationData::new() -> NotConfiguredComplicationData {
  let made = m_not_configured_complication_data__new.invoke_new_0()
  match made {
    Some(obj) => NotConfiguredComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotConfiguredComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_not_configured_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData#toString()>
pub fn NotConfiguredComplicationData::to_string_(
  self : NotConfiguredComplicationData,
) -> String {
  let value = m_not_configured_complication_data__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] NotConfiguredComplicationData::cast(
  obj : T,
) -> NotConfiguredComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn NotConfiguredComplicationData::tap_action(
  self : NotConfiguredComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn NotConfiguredComplicationData::valid_time_range(
  self : NotConfiguredComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn NotConfiguredComplicationData::data_source(
  self : NotConfiguredComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn NotConfiguredComplicationData::persistence_policy(
  self : NotConfiguredComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn NotConfiguredComplicationData::display_policy(
  self : NotConfiguredComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn NotConfiguredComplicationData::dynamic_value_invalidation_fallback(
  self : NotConfiguredComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn NotConfiguredComplicationData::validate(
  self : NotConfiguredComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn NotConfiguredComplicationData::is_tap_action_lost_due_to_serialization(
  self : NotConfiguredComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn NotConfiguredComplicationData::set_tap_action_lost_due_to_serialization(
  self : NotConfiguredComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn NotConfiguredComplicationData::as_wire_complication_data(
  self : NotConfiguredComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hasPlaceholderFields()>
pub fn NotConfiguredComplicationData::has_placeholder_fields(
  self : NotConfiguredComplicationData,
) -> Bool {
  self.as_complication_data().has_placeholder_fields()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] NotConfiguredComplicationData::get_next_change_instant(
  self : NotConfiguredComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotConfiguredComplicationData::equals(
  self : NotConfiguredComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] NotConfiguredComplicationData::equals_unevaluated(
  self : NotConfiguredComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn NotConfiguredComplicationData::hash_code(
  self : NotConfiguredComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
