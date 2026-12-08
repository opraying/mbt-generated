///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData>
/// java: androidx.wear.watchface.complications.data.MonochromaticImageComplicationData
pub struct MonochromaticImageComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData with fn from_jobject(
  obj,
) {
  MonochromaticImageComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  )
}

///|
pub impl Eq for MonochromaticImageComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImageComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImageComplicationData with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImageComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImageComplicationData with Eq::{equal, not_equal}

///|
pub extend MonochromaticImageComplicationData with Hash::{hash_combine, hash}

///|
pub extend MonochromaticImageComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for MonochromaticImageComplicationData with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MonochromaticImageComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImageComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsMonochromaticImageComplicationData {
  fn as_monochromatic_image_complication_data(Self) -> MonochromaticImageComplicationData
}

///|
pub impl IsMonochromaticImageComplicationData for MonochromaticImageComplicationData with fn as_monochromatic_image_complication_data(
  self,
) {
  self
}

///|
pub extend MonochromaticImageComplicationData with IsMonochromaticImageComplicationData::{
  as_monochromatic_image_complication_data,
}

///|
pub impl IsComplicationData for MonochromaticImageComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend MonochromaticImageComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImageComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImageComplicationData with @JavaLang.IsObject::{
  as_object,
}

///|
let f_monochromatic_image_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"Companion", b"Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#Companion>
pub fn MonochromaticImageComplicationData::get_companion() -> MonochromaticImageComplicationData_Companion {
  match f_monochromatic_image_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => MonochromaticImageComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_monochromatic_image_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"TYPE", b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#TYPE>
pub fn MonochromaticImageComplicationData::get_type() -> ComplicationType {
  match f_monochromatic_image_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_monochromatic_image_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"getContentDescription", b"()Landroidx/wear/watchface/complications/data/ComplicationText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#getContentDescription()>
pub fn MonochromaticImageComplicationData::content_description(
  self : MonochromaticImageComplicationData,
) -> ComplicationText? {
  let value = m_monochromatic_image_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_monochromatic_image_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"getContentDescription", b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MonochromaticImageComplicationData::get_content_description(
  self : MonochromaticImageComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_monochromatic_image_complication_data__get_content_description.invoke_obj_obj(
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
let m_monochromatic_image_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"hasPlaceholderFields", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#hasPlaceholderFields()>
pub fn MonochromaticImageComplicationData::has_placeholder_fields(
  self : MonochromaticImageComplicationData,
) -> Bool {
  let value = m_monochromatic_image_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_monochromatic_image_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"getMonochromaticImage", b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#getMonochromaticImage()>
pub fn MonochromaticImageComplicationData::monochromatic_image(
  self : MonochromaticImageComplicationData,
) -> MonochromaticImage {
  let value = m_monochromatic_image_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MonochromaticImage::from_jobject(obj)
  }
}

///|
let m_monochromatic_image_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/MonochromaticImageComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#MonochromaticImageComplicationData(androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.MonochromaticImageComplicationData)>
pub fn[
  T0 : IsMonochromaticImage,
  T1 : IsComplicationText,
  T2 : @AndroidApp.IsPendingIntent,
  T3 : IsTimeRange,
  T4 : @AndroidSupportWearableComplications.IsComplicationData,
  T5 : @AndroidContent.IsComponentName,
  T8 : IsMonochromaticImageComplicationData,
] MonochromaticImageComplicationData::new(
  monochromatic_image : T0,
  content_description : T1?,
  tap_action : T2?,
  valid_time_range : T3?,
  cached_wire_complication_data : T4?,
  data_source : T5?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T8?,
) -> MonochromaticImageComplicationData {
  let args = m_monochromatic_image_complication_data__new.borrow_args(9)
  let held0 = monochromatic_image.as_monochromatic_image().as_jobject()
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
    Some(obj) => obj.as_monochromatic_image_complication_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_monochromatic_image_complication_data__new.invoke_new(args)
  m_monochromatic_image_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => MonochromaticImageComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_monochromatic_image_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData#toString()>
pub fn MonochromaticImageComplicationData::to_string_(
  self : MonochromaticImageComplicationData,
) -> String {
  let value = m_monochromatic_image_complication_data__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] MonochromaticImageComplicationData::cast(
  obj : T,
) -> MonochromaticImageComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn MonochromaticImageComplicationData::tap_action(
  self : MonochromaticImageComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn MonochromaticImageComplicationData::valid_time_range(
  self : MonochromaticImageComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn MonochromaticImageComplicationData::data_source(
  self : MonochromaticImageComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn MonochromaticImageComplicationData::persistence_policy(
  self : MonochromaticImageComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn MonochromaticImageComplicationData::display_policy(
  self : MonochromaticImageComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn MonochromaticImageComplicationData::dynamic_value_invalidation_fallback(
  self : MonochromaticImageComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn MonochromaticImageComplicationData::validate(
  self : MonochromaticImageComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn MonochromaticImageComplicationData::is_tap_action_lost_due_to_serialization(
  self : MonochromaticImageComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn MonochromaticImageComplicationData::set_tap_action_lost_due_to_serialization(
  self : MonochromaticImageComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn MonochromaticImageComplicationData::as_wire_complication_data(
  self : MonochromaticImageComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] MonochromaticImageComplicationData::get_next_change_instant(
  self : MonochromaticImageComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MonochromaticImageComplicationData::equals(
  self : MonochromaticImageComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] MonochromaticImageComplicationData::equals_unevaluated(
  self : MonochromaticImageComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn MonochromaticImageComplicationData::hash_code(
  self : MonochromaticImageComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
