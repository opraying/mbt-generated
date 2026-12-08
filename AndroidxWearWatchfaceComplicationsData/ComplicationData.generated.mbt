///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData>
/// java: androidx.wear.watchface.complications.data.ComplicationData
pub struct ComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn from_jobject(obj) {
  ComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationData")
}

///|
pub impl Eq for ComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationData with Eq::{equal, not_equal}

///|
pub extend ComplicationData with Hash::{hash_combine, hash}

///|
pub extend ComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationData {
  fn as_complication_data(Self) -> ComplicationData
}

///|
pub impl IsComplicationData for ComplicationData with fn as_complication_data(
  self,
) {
  self
}

///|
pub extend ComplicationData with IsComplicationData::{as_complication_data}

///|
pub impl @JavaLang.IsObject for ComplicationData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationData with @JavaLang.IsObject::{as_object}

///|
let m_complication_data__as_wire_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"asWireComplicationData",
  b"()Landroid/support/wearable/complications/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn ComplicationData::as_wire_complication_data(
  self : ComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  let value = m_complication_data__as_wire_complication_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(obj)
  }
}

///|
let m_complication_data__data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getDataSource",
  b"()Landroid/content/ComponentName;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn ComplicationData::data_source(
  self : ComplicationData,
) -> @AndroidContent.ComponentName? {
  let value = m_complication_data__data_source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_complication_data__display_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getDisplayPolicy",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn ComplicationData::display_policy(self : ComplicationData) -> Int32 {
  let value = m_complication_data__display_policy.invoke_i32_0(self.0)
  value
}

///|
let m_complication_data__dynamic_value_invalidation_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getDynamicValueInvalidationFallback",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn ComplicationData::dynamic_value_invalidation_fallback(
  self : ComplicationData,
) -> ComplicationData? {
  let value = m_complication_data__dynamic_value_invalidation_fallback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationData::from_jobject(obj))
  }
}

///|
let m_complication_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComplicationData::equals(
  self : ComplicationData,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_complication_data__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_complication_data__equals_unevaluated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"equalsUnevaluated",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] ComplicationData::equals_unevaluated(
  self : ComplicationData,
  other : T,
) -> Bool {
  let value = m_complication_data__equals_unevaluated.invoke_bool_obj(
    self.0,
    other.as_complication_data().as_jobject(),
  )
  value
}

///|
let m_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ComplicationData::get_content_description(
  self : ComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_complication_data__get_content_description.invoke_obj_obj(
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
let m_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] ComplicationData::get_next_change_instant(
  self : ComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_complication_data__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getType", b"()Landroidx/wear/watchface/complications/data/ComplicationType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getType()>
pub fn ComplicationData::get_type(self : ComplicationData) -> ComplicationType {
  let value = m_complication_data__get_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hasPlaceholderFields()>
pub fn ComplicationData::has_placeholder_fields(
  self : ComplicationData,
) -> Bool {
  let value = m_complication_data__has_placeholder_fields.invoke_bool_0(self.0)
  value
}

///|
let m_complication_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn ComplicationData::hash_code(self : ComplicationData) -> Int32 {
  let value = m_complication_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_complication_data__is_tap_action_lost_due_to_serialization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"isTapActionLostDueToSerialization",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn ComplicationData::is_tap_action_lost_due_to_serialization(
  self : ComplicationData,
) -> Bool {
  let value = m_complication_data__is_tap_action_lost_due_to_serialization.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_complication_data__persistence_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getPersistencePolicy",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn ComplicationData::persistence_policy(self : ComplicationData) -> Int32 {
  let value = m_complication_data__persistence_policy.invoke_i32_0(self.0)
  value
}

///|
let m_complication_data__set_tap_action_lost_due_to_serialization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"setTapActionLostDueToSerialization",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn ComplicationData::set_tap_action_lost_due_to_serialization(
  self : ComplicationData,
  arg0 : Bool,
) -> Unit {
  m_complication_data__set_tap_action_lost_due_to_serialization.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_complication_data__tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getTapAction",
  b"()Landroid/app/PendingIntent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn ComplicationData::tap_action(
  self : ComplicationData,
) -> @AndroidApp.PendingIntent? {
  let value = m_complication_data__tap_action.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_complication_data__valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"getValidTimeRange",
  b"()Landroidx/wear/watchface/complications/data/TimeRange;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn ComplicationData::valid_time_range(self : ComplicationData) -> TimeRange {
  let value = m_complication_data__valid_time_range.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeRange::from_jobject(obj)
  }
}

///|
let m_complication_data__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData", b"validate", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn ComplicationData::validate(self : ComplicationData) -> Unit {
  m_complication_data__validate.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationData::cast(
  obj : T,
) -> ComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}
