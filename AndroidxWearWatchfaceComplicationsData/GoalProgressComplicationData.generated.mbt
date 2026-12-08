///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData>
/// java: androidx.wear.watchface.complications.data.GoalProgressComplicationData
pub struct GoalProgressComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData with fn from_jobject(
  obj,
) {
  GoalProgressComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/GoalProgressComplicationData",
  )
}

///|
pub impl Eq for GoalProgressComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GoalProgressComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GoalProgressComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GoalProgressComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GoalProgressComplicationData with Eq::{equal, not_equal}

///|
pub extend GoalProgressComplicationData with Hash::{hash_combine, hash}

///|
pub extend GoalProgressComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for GoalProgressComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GoalProgressComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GoalProgressComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsGoalProgressComplicationData {
  fn as_goal_progress_complication_data(Self) -> GoalProgressComplicationData
}

///|
pub impl IsGoalProgressComplicationData for GoalProgressComplicationData with fn as_goal_progress_complication_data(
  self,
) {
  self
}

///|
pub extend GoalProgressComplicationData with IsGoalProgressComplicationData::{
  as_goal_progress_complication_data,
}

///|
pub impl IsComplicationData for GoalProgressComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend GoalProgressComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for GoalProgressComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GoalProgressComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_goal_progress_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#Companion>
pub fn GoalProgressComplicationData::get_companion() -> GoalProgressComplicationData_Companion {
  match f_goal_progress_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_goal_progress_complication_data__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"PLACEHOLDER",
  b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#PLACEHOLDER>
pub fn GoalProgressComplicationData::get_placeholder() -> Float {
  f_goal_progress_complication_data__placeholder.get_static_f32()
}

///|
let f_goal_progress_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#TYPE>
pub fn GoalProgressComplicationData::get_type() -> ComplicationType {
  match f_goal_progress_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data__color_ramp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getColorRamp",
  b"()Landroidx/wear/watchface/complications/data/ColorRamp;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getColorRamp()>
pub fn GoalProgressComplicationData::color_ramp(
  self : GoalProgressComplicationData,
) -> ColorRamp? {
  let value = m_goal_progress_complication_data__color_ramp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorRamp::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getContentDescription()>
pub fn GoalProgressComplicationData::content_description(
  self : GoalProgressComplicationData,
) -> ComplicationText? {
  let value = m_goal_progress_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getDynamicValue",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getDynamicValue()>
pub fn GoalProgressComplicationData::dynamic_value(
  self : GoalProgressComplicationData,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat? {
  let value = m_goal_progress_complication_data__dynamic_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_goal_progress_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] GoalProgressComplicationData::get_content_description(
  self : GoalProgressComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_goal_progress_complication_data__get_content_description.invoke_obj_obj(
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
let m_goal_progress_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] GoalProgressComplicationData::get_next_change_instant(
  self : GoalProgressComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_goal_progress_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_goal_progress_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#hasPlaceholderFields()>
pub fn GoalProgressComplicationData::has_placeholder_fields(
  self : GoalProgressComplicationData,
) -> Bool {
  let value = m_goal_progress_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_goal_progress_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getMonochromaticImage",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getMonochromaticImage()>
pub fn GoalProgressComplicationData::monochromatic_image(
  self : GoalProgressComplicationData,
) -> MonochromaticImage? {
  let value = m_goal_progress_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"<init>",
  b"(FLandroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;FLandroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;Landroidx/wear/watchface/complications/data/ColorRamp;IILandroidx/wear/watchface/complications/data/GoalProgressComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#GoalProgressComplicationData(float,%20androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat,%20float,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20androidx.wear.watchface.complications.data.ColorRamp,%20int,%20int,%20androidx.wear.watchface.complications.data.GoalProgressComplicationData)>
pub fn[
  T1 : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat,
  T3 : IsMonochromaticImage,
  T4 : IsSmallImage,
  T5 : IsComplicationText,
  T6 : IsComplicationText,
  T7 : IsComplicationText,
  T8 : @AndroidApp.IsPendingIntent,
  T9 : IsTimeRange,
  T10 : @AndroidSupportWearableComplications.IsComplicationData,
  T11 : @AndroidContent.IsComponentName,
  T12 : IsColorRamp,
  T15 : IsGoalProgressComplicationData,
] GoalProgressComplicationData::new(
  value : Float,
  dynamic_value : T1?,
  target_value : Float,
  monochromatic_image : T3?,
  small_image : T4?,
  title : T5?,
  text : T6?,
  content_description : T7?,
  tap_action : T8?,
  valid_time_range : T9?,
  cached_wire_complication_data : T10?,
  data_source : T11?,
  color_ramp : T12?,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T15?,
) -> GoalProgressComplicationData {
  let args = m_goal_progress_complication_data__new.borrow_args(16)
  args.set_f32(0, value)
  let held1 = match dynamic_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dynamic_builders_dynamic_float().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_f32(2, target_value)
  let held3 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = match content_description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(8, held8)
  let held9 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(9, held9)
  let held10 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(10, held10)
  let held11 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(11, held11)
  let held12 = match color_ramp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_ramp().as_jobject()
  }
  args.set_obj(12, held12)
  args.set_i32(13, persistence_policy)
  args.set_i32(14, display_policy)
  let held15 = match dynamic_value_invalidation_fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_goal_progress_complication_data().as_jobject()
  }
  args.set_obj(15, held15)
  let made = m_goal_progress_complication_data__new.invoke_new(args)
  m_goal_progress_complication_data__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held15)
  match made {
    Some(obj) => GoalProgressComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_goal_progress_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getSmallImage()>
pub fn GoalProgressComplicationData::small_image(
  self : GoalProgressComplicationData,
) -> SmallImage? {
  let value = m_goal_progress_complication_data__small_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__target_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getTargetValue",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getTargetValue()>
pub fn GoalProgressComplicationData::target_value(
  self : GoalProgressComplicationData,
) -> Float {
  let value = m_goal_progress_complication_data__target_value.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_goal_progress_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getText",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getText()>
pub fn GoalProgressComplicationData::text(
  self : GoalProgressComplicationData,
) -> ComplicationText? {
  let value = m_goal_progress_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getTitle",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getTitle()>
pub fn GoalProgressComplicationData::title(
  self : GoalProgressComplicationData,
) -> ComplicationText? {
  let value = m_goal_progress_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_goal_progress_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#toString()>
pub fn GoalProgressComplicationData::to_string_(
  self : GoalProgressComplicationData,
) -> String {
  let value = m_goal_progress_complication_data__to_string_.invoke_string_0(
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
let m_goal_progress_complication_data__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"validate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#validate()>
pub fn GoalProgressComplicationData::validate(
  self : GoalProgressComplicationData,
) -> Unit {
  m_goal_progress_complication_data__validate.invoke_void_0(self.0)
}

///|
let m_goal_progress_complication_data__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData", b"getValue",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData#getValue()>
pub fn GoalProgressComplicationData::value(
  self : GoalProgressComplicationData,
) -> Float {
  let value = m_goal_progress_complication_data__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GoalProgressComplicationData::cast(
  obj : T,
) -> GoalProgressComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn GoalProgressComplicationData::tap_action(
  self : GoalProgressComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn GoalProgressComplicationData::valid_time_range(
  self : GoalProgressComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn GoalProgressComplicationData::data_source(
  self : GoalProgressComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn GoalProgressComplicationData::persistence_policy(
  self : GoalProgressComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn GoalProgressComplicationData::display_policy(
  self : GoalProgressComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn GoalProgressComplicationData::dynamic_value_invalidation_fallback(
  self : GoalProgressComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn GoalProgressComplicationData::is_tap_action_lost_due_to_serialization(
  self : GoalProgressComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn GoalProgressComplicationData::set_tap_action_lost_due_to_serialization(
  self : GoalProgressComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn GoalProgressComplicationData::as_wire_complication_data(
  self : GoalProgressComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GoalProgressComplicationData::equals(
  self : GoalProgressComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] GoalProgressComplicationData::equals_unevaluated(
  self : GoalProgressComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn GoalProgressComplicationData::hash_code(
  self : GoalProgressComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
