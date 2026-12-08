///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData>
/// java: androidx.wear.watchface.complications.data.NoPermissionComplicationData
pub struct NoPermissionComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData with fn from_jobject(
  obj,
) {
  NoPermissionComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NoPermissionComplicationData",
  )
}

///|
pub impl Eq for NoPermissionComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoPermissionComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoPermissionComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoPermissionComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoPermissionComplicationData with Eq::{equal, not_equal}

///|
pub extend NoPermissionComplicationData with Hash::{hash_combine, hash}

///|
pub extend NoPermissionComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for NoPermissionComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoPermissionComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoPermissionComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoPermissionComplicationData {
  fn as_no_permission_complication_data(Self) -> NoPermissionComplicationData
}

///|
pub impl IsNoPermissionComplicationData for NoPermissionComplicationData with fn as_no_permission_complication_data(
  self,
) {
  self
}

///|
pub extend NoPermissionComplicationData with IsNoPermissionComplicationData::{
  as_no_permission_complication_data,
}

///|
pub impl IsComplicationData for NoPermissionComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend NoPermissionComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for NoPermissionComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoPermissionComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_no_permission_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#Companion>
pub fn NoPermissionComplicationData::get_companion() -> NoPermissionComplicationData_Companion {
  match f_no_permission_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NoPermissionComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_no_permission_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#TYPE>
pub fn NoPermissionComplicationData::get_type() -> ComplicationType {
  match f_no_permission_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_no_permission_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NoPermissionComplicationData::get_content_description(
  self : NoPermissionComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_no_permission_complication_data__get_content_description.invoke_obj_obj(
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
let m_no_permission_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] NoPermissionComplicationData::get_next_change_instant(
  self : NoPermissionComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_no_permission_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_no_permission_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getMonochromaticImage",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getMonochromaticImage()>
pub fn NoPermissionComplicationData::monochromatic_image(
  self : NoPermissionComplicationData,
) -> MonochromaticImage? {
  let value = m_no_permission_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_no_permission_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#NoPermissionComplicationData(androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20int,%20int)>
pub fn[
  T0 : IsComplicationText,
  T1 : IsComplicationText,
  T2 : IsMonochromaticImage,
  T3 : IsSmallImage,
  T4 : @AndroidSupportWearableComplications.IsComplicationData,
  T5 : @AndroidContent.IsComponentName,
] NoPermissionComplicationData::new(
  text : T0?,
  title : T1?,
  monochromatic_image : T2?,
  small_image : T3?,
  cached_wire_complication_data : T4?,
  data_source : T5?,
  persistence_policy : Int32,
  display_policy : Int32,
) -> NoPermissionComplicationData {
  let args = m_no_permission_complication_data__new.borrow_args(8)
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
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
  let made = m_no_permission_complication_data__new.invoke_new(args)
  m_no_permission_complication_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => NoPermissionComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_permission_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getSmallImage()>
pub fn NoPermissionComplicationData::small_image(
  self : NoPermissionComplicationData,
) -> SmallImage? {
  let value = m_no_permission_complication_data__small_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_no_permission_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getText",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getText()>
pub fn NoPermissionComplicationData::text(
  self : NoPermissionComplicationData,
) -> ComplicationText? {
  let value = m_no_permission_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_no_permission_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"getTitle",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#getTitle()>
pub fn NoPermissionComplicationData::title(
  self : NoPermissionComplicationData,
) -> ComplicationText? {
  let value = m_no_permission_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_no_permission_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData#toString()>
pub fn NoPermissionComplicationData::to_string_(
  self : NoPermissionComplicationData,
) -> String {
  let value = m_no_permission_complication_data__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] NoPermissionComplicationData::cast(
  obj : T,
) -> NoPermissionComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn NoPermissionComplicationData::tap_action(
  self : NoPermissionComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn NoPermissionComplicationData::valid_time_range(
  self : NoPermissionComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn NoPermissionComplicationData::data_source(
  self : NoPermissionComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn NoPermissionComplicationData::persistence_policy(
  self : NoPermissionComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn NoPermissionComplicationData::display_policy(
  self : NoPermissionComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn NoPermissionComplicationData::dynamic_value_invalidation_fallback(
  self : NoPermissionComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#validate()>
pub fn NoPermissionComplicationData::validate(
  self : NoPermissionComplicationData,
) -> Unit {
  self.as_complication_data().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn NoPermissionComplicationData::is_tap_action_lost_due_to_serialization(
  self : NoPermissionComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn NoPermissionComplicationData::set_tap_action_lost_due_to_serialization(
  self : NoPermissionComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn NoPermissionComplicationData::as_wire_complication_data(
  self : NoPermissionComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hasPlaceholderFields()>
pub fn NoPermissionComplicationData::has_placeholder_fields(
  self : NoPermissionComplicationData,
) -> Bool {
  self.as_complication_data().has_placeholder_fields()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NoPermissionComplicationData::equals(
  self : NoPermissionComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] NoPermissionComplicationData::equals_unevaluated(
  self : NoPermissionComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn NoPermissionComplicationData::hash_code(
  self : NoPermissionComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
