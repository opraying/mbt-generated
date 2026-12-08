///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData>
/// java: androidx.wear.watchface.complications.data.NoDataComplicationData
pub struct NoDataComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData with fn from_jobject(
  obj,
) {
  NoDataComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/NoDataComplicationData")
}

///|
pub impl Eq for NoDataComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoDataComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoDataComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoDataComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoDataComplicationData with Eq::{equal, not_equal}

///|
pub extend NoDataComplicationData with Hash::{hash_combine, hash}

///|
pub extend NoDataComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for NoDataComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoDataComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoDataComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoDataComplicationData {
  fn as_no_data_complication_data(Self) -> NoDataComplicationData
}

///|
pub impl IsNoDataComplicationData for NoDataComplicationData with fn as_no_data_complication_data(
  self,
) {
  self
}

///|
pub extend NoDataComplicationData with IsNoDataComplicationData::{
  as_no_data_complication_data,
}

///|
pub impl IsComplicationData for NoDataComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend NoDataComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for NoDataComplicationData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoDataComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_no_data_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/NoDataComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#Companion>
pub fn NoDataComplicationData::get_companion() -> NoDataComplicationData_Companion {
  match f_no_data_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NoDataComplicationData_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoDataComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_no_data_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#TYPE>
pub fn NoDataComplicationData::get_type() -> ComplicationType {
  match f_no_data_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_no_data_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#getContentDescription()>
pub fn NoDataComplicationData::content_description(
  self : NoDataComplicationData,
) -> ComplicationText? {
  let value = m_no_data_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_no_data_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NoDataComplicationData::get_content_description(
  self : NoDataComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_no_data_complication_data__get_content_description.invoke_obj_obj(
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
let m_no_data_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#NoDataComplicationData()>
pub fn NoDataComplicationData::new() -> NoDataComplicationData {
  let made = m_no_data_complication_data__new.invoke_new_0()
  match made {
    Some(obj) => NoDataComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoDataComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_data_complication_data__new_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#NoDataComplicationData(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] NoDataComplicationData::new_complication_data(
  placeholder : T,
) -> NoDataComplicationData {
  let made = m_no_data_complication_data__new_complication_data.invoke_new_obj(
    placeholder.as_complication_data().as_jobject(),
  )
  match made {
    Some(obj) => NoDataComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoDataComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_data_complication_data__new_complication_data_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;Landroid/support/wearable/complications/ComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#NoDataComplicationData(androidx.wear.watchface.complications.data.ComplicationData,%20android.support.wearable.complications.ComplicationData)>
pub fn[
  T0 : IsComplicationData,
  T1 : @AndroidSupportWearableComplications.IsComplicationData,
] NoDataComplicationData::new_complication_data_complication_data(
  placeholder : T0?,
  cached_wire_complication_data : T1?,
) -> NoDataComplicationData {
  let args = m_no_data_complication_data__new_complication_data_complication_data.borrow_args(
    2,
  )
  let held0 = match placeholder {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_no_data_complication_data__new_complication_data_complication_data.invoke_new(
    args,
  )
  m_no_data_complication_data__new_complication_data_complication_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NoDataComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoDataComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_data_complication_data__placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"getPlaceholder",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#getPlaceholder()>
pub fn NoDataComplicationData::placeholder(
  self : NoDataComplicationData,
) -> ComplicationData? {
  let value = m_no_data_complication_data__placeholder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationData::from_jobject(obj))
  }
}

///|
let m_no_data_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoDataComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData#toString()>
pub fn NoDataComplicationData::to_string_(
  self : NoDataComplicationData,
) -> String {
  let value = m_no_data_complication_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoDataComplicationData::cast(
  obj : T,
) -> NoDataComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn NoDataComplicationData::tap_action(
  self : NoDataComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn NoDataComplicationData::valid_time_range(
  self : NoDataComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn NoDataComplicationData::data_source(
  self : NoDataComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn NoDataComplicationData::persistence_policy(
  self : NoDataComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn NoDataComplicationData::display_policy(
  self : NoDataComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn NoDataComplicationData::dynamic_value_invalidation_fallback(
  self : NoDataComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn NoDataComplicationData::validate(self : NoDataComplicationData) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn NoDataComplicationData::is_tap_action_lost_due_to_serialization(
  self : NoDataComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn NoDataComplicationData::set_tap_action_lost_due_to_serialization(
  self : NoDataComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn NoDataComplicationData::as_wire_complication_data(
  self : NoDataComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hasPlaceholderFields()>
pub fn NoDataComplicationData::has_placeholder_fields(
  self : NoDataComplicationData,
) -> Bool {
  self.as_complication_data().has_placeholder_fields()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] NoDataComplicationData::get_next_change_instant(
  self : NoDataComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NoDataComplicationData::equals(
  self : NoDataComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] NoDataComplicationData::equals_unevaluated(
  self : NoDataComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn NoDataComplicationData::hash_code(
  self : NoDataComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
