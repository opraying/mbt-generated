///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData>
/// java: androidx.wear.watchface.complications.data.PhotoImageComplicationData
pub struct PhotoImageComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData with fn from_jobject(
  obj,
) {
  PhotoImageComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for PhotoImageComplicationData with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/PhotoImageComplicationData")
}

///|
pub impl Eq for PhotoImageComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PhotoImageComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PhotoImageComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PhotoImageComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PhotoImageComplicationData with Eq::{equal, not_equal}

///|
pub extend PhotoImageComplicationData with Hash::{hash_combine, hash}

///|
pub extend PhotoImageComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for PhotoImageComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PhotoImageComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PhotoImageComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsPhotoImageComplicationData {
  fn as_photo_image_complication_data(Self) -> PhotoImageComplicationData
}

///|
pub impl IsPhotoImageComplicationData for PhotoImageComplicationData with fn as_photo_image_complication_data(
  self,
) {
  self
}

///|
pub extend PhotoImageComplicationData with IsPhotoImageComplicationData::{
  as_photo_image_complication_data,
}

///|
pub impl IsComplicationData for PhotoImageComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend PhotoImageComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for PhotoImageComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PhotoImageComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_photo_image_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/PhotoImageComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#Companion>
pub fn PhotoImageComplicationData::get_companion() -> PhotoImageComplicationData_Companion {
  match f_photo_image_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PhotoImageComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_photo_image_complication_data__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"PLACEHOLDER",
  b"Landroid/graphics/drawable/Icon;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#PLACEHOLDER>
pub fn PhotoImageComplicationData::get_placeholder() -> @AndroidGraphicsDrawable.Icon {
  match f_photo_image_complication_data__placeholder.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let f_photo_image_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#TYPE>
pub fn PhotoImageComplicationData::get_type() -> ComplicationType {
  match f_photo_image_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_photo_image_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#getContentDescription()>
pub fn PhotoImageComplicationData::content_description(
  self : PhotoImageComplicationData,
) -> ComplicationText? {
  let value = m_photo_image_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_photo_image_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PhotoImageComplicationData::get_content_description(
  self : PhotoImageComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_photo_image_complication_data__get_content_description.invoke_obj_obj(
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
let m_photo_image_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#hasPlaceholderFields()>
pub fn PhotoImageComplicationData::has_placeholder_fields(
  self : PhotoImageComplicationData,
) -> Bool {
  let value = m_photo_image_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_photo_image_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"<init>",
  b"(Landroid/graphics/drawable/Icon;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;IILandroidx/wear/watchface/complications/data/PhotoImageComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#PhotoImageComplicationData(android.graphics.drawable.Icon,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int,%20androidx.wear.watchface.complications.data.PhotoImageComplicationData)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsIcon,
  T1 : IsComplicationText,
  T2 : @AndroidApp.IsPendingIntent,
  T3 : IsTimeRange,
  T4 : @AndroidSupportWearableComplications.IsComplicationData,
  T5 : @AndroidContent.IsComponentName,
  T8 : IsPhotoImageComplicationData,
] PhotoImageComplicationData::new(
  photo_image : T0,
  content_description : T1?,
  tap_action : T2?,
  valid_time_range : T3?,
  cached_wire_complication_data : T4?,
  data_source : T5?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T8?,
) -> PhotoImageComplicationData {
  let args = m_photo_image_complication_data__new.borrow_args(9)
  let held0 = photo_image.as_icon().as_jobject()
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
    Some(obj) => obj.as_photo_image_complication_data().as_jobject()
  }
  args.set_obj(8, held8)
  let made = m_photo_image_complication_data__new.invoke_new(args)
  m_photo_image_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => PhotoImageComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PhotoImageComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_photo_image_complication_data__photo_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"getPhotoImage",
  b"()Landroid/graphics/drawable/Icon;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#getPhotoImage()>
pub fn PhotoImageComplicationData::photo_image(
  self : PhotoImageComplicationData,
) -> @AndroidGraphicsDrawable.Icon {
  let value = m_photo_image_complication_data__photo_image.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let m_photo_image_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/PhotoImageComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/PhotoImageComplicationData#toString()>
pub fn PhotoImageComplicationData::to_string_(
  self : PhotoImageComplicationData,
) -> String {
  let value = m_photo_image_complication_data__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] PhotoImageComplicationData::cast(
  obj : T,
) -> PhotoImageComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn PhotoImageComplicationData::tap_action(
  self : PhotoImageComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn PhotoImageComplicationData::valid_time_range(
  self : PhotoImageComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn PhotoImageComplicationData::data_source(
  self : PhotoImageComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn PhotoImageComplicationData::persistence_policy(
  self : PhotoImageComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn PhotoImageComplicationData::display_policy(
  self : PhotoImageComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn PhotoImageComplicationData::dynamic_value_invalidation_fallback(
  self : PhotoImageComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn PhotoImageComplicationData::validate(
  self : PhotoImageComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn PhotoImageComplicationData::is_tap_action_lost_due_to_serialization(
  self : PhotoImageComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn PhotoImageComplicationData::set_tap_action_lost_due_to_serialization(
  self : PhotoImageComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn PhotoImageComplicationData::as_wire_complication_data(
  self : PhotoImageComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] PhotoImageComplicationData::get_next_change_instant(
  self : PhotoImageComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  self.as_complication_data().get_next_change_instant(after_instant)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PhotoImageComplicationData::equals(
  self : PhotoImageComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] PhotoImageComplicationData::equals_unevaluated(
  self : PhotoImageComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn PhotoImageComplicationData::hash_code(
  self : PhotoImageComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
