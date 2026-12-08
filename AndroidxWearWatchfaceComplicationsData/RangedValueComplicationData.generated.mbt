///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData>
/// java: androidx.wear.watchface.complications.data.RangedValueComplicationData
pub struct RangedValueComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData with fn from_jobject(
  obj,
) {
  RangedValueComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/RangedValueComplicationData",
  )
}

///|
pub impl Eq for RangedValueComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RangedValueComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RangedValueComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RangedValueComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RangedValueComplicationData with Eq::{equal, not_equal}

///|
pub extend RangedValueComplicationData with Hash::{hash_combine, hash}

///|
pub extend RangedValueComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for RangedValueComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RangedValueComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RangedValueComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsRangedValueComplicationData {
  fn as_ranged_value_complication_data(Self) -> RangedValueComplicationData
}

///|
pub impl IsRangedValueComplicationData for RangedValueComplicationData with fn as_ranged_value_complication_data(
  self,
) {
  self
}

///|
pub extend RangedValueComplicationData with IsRangedValueComplicationData::{
  as_ranged_value_complication_data,
}

///|
pub impl IsComplicationData for RangedValueComplicationData with fn as_complication_data(
  self,
) {
  ComplicationData::from_jobject(self.0)
}

///|
pub extend RangedValueComplicationData with IsComplicationData::{
  as_complication_data,
}

///|
pub impl @JavaLang.IsObject for RangedValueComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RangedValueComplicationData with @JavaLang.IsObject::{as_object}

///|
let f_ranged_value_complication_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"Companion",
  b"Landroidx/wear/watchface/complications/data/RangedValueComplicationData$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#Companion>
pub fn RangedValueComplicationData::get_companion() -> RangedValueComplicationData_Companion {
  match f_ranged_value_complication_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RangedValueComplicationData_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RangedValueComplicationData_Companion::from_jobject(obj)
  }
}

///|
let f_ranged_value_complication_data__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"PLACEHOLDER",
  b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#PLACEHOLDER>
pub fn RangedValueComplicationData::get_placeholder() -> Float {
  f_ranged_value_complication_data__placeholder.get_static_f32()
}

///|
let f_ranged_value_complication_data__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"TYPE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#TYPE>
pub fn RangedValueComplicationData::get_type() -> ComplicationType {
  match f_ranged_value_complication_data__type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#TYPE_PERCENTAGE>
pub const RangedValueComplicationData_TYPE_PERCENTAGE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#TYPE_RATING>
pub const RangedValueComplicationData_TYPE_RATING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#TYPE_UNDEFINED>
pub const RangedValueComplicationData_TYPE_UNDEFINED : Int32 = 0

///|
let m_ranged_value_complication_data__color_ramp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getColorRamp",
  b"()Landroidx/wear/watchface/complications/data/ColorRamp;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getColorRamp()>
pub fn RangedValueComplicationData::color_ramp(
  self : RangedValueComplicationData,
) -> ColorRamp? {
  let value = m_ranged_value_complication_data__color_ramp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorRamp::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getContentDescription",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getContentDescription()>
pub fn RangedValueComplicationData::content_description(
  self : RangedValueComplicationData,
) -> ComplicationText? {
  let value = m_ranged_value_complication_data__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getDynamicValue",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getDynamicValue()>
pub fn RangedValueComplicationData::dynamic_value(
  self : RangedValueComplicationData,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat? {
  let value = m_ranged_value_complication_data__dynamic_value.invoke_obj_0(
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
let m_ranged_value_complication_data__get_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getContentDescription",
  b"(Landroid/content/Context;)Landroid/support/wearable/complications/TimeDependentText;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getContentDescription(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] RangedValueComplicationData::get_content_description(
  self : RangedValueComplicationData,
  context : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_ranged_value_complication_data__get_content_description.invoke_obj_obj(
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
let m_ranged_value_complication_data__get_next_change_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getNextChangeInstant",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getNextChangeInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] RangedValueComplicationData::get_next_change_instant(
  self : RangedValueComplicationData,
  after_instant : T,
) -> @JavaTime.Instant {
  let value = m_ranged_value_complication_data__get_next_change_instant.invoke_obj_obj(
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
let m_ranged_value_complication_data__has_placeholder_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"hasPlaceholderFields",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#hasPlaceholderFields()>
pub fn RangedValueComplicationData::has_placeholder_fields(
  self : RangedValueComplicationData,
) -> Bool {
  let value = m_ranged_value_complication_data__has_placeholder_fields.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_ranged_value_complication_data__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getMax",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getMax()>
pub fn RangedValueComplicationData::max(
  self : RangedValueComplicationData,
) -> Float {
  let value = m_ranged_value_complication_data__max.invoke_f32_0(self.0)
  value
}

///|
let m_ranged_value_complication_data__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getMin",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getMin()>
pub fn RangedValueComplicationData::min(
  self : RangedValueComplicationData,
) -> Float {
  let value = m_ranged_value_complication_data__min.invoke_f32_0(self.0)
  value
}

///|
let m_ranged_value_complication_data__monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getMonochromaticImage",
  b"()Landroidx/wear/watchface/complications/data/MonochromaticImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getMonochromaticImage()>
pub fn RangedValueComplicationData::monochromatic_image(
  self : RangedValueComplicationData,
) -> MonochromaticImage? {
  let value = m_ranged_value_complication_data__monochromatic_image.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MonochromaticImage::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"<init>",
  b"(FLandroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;FFLandroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;Landroid/app/PendingIntent;Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData;Landroid/content/ComponentName;Landroidx/wear/watchface/complications/data/ColorRamp;IIILandroidx/wear/watchface/complications/data/RangedValueComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#RangedValueComplicationData(float,%20androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat,%20float,%20float,%20androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText,%20android.app.PendingIntent,%20androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData,%20android.content.ComponentName,%20androidx.wear.watchface.complications.data.ColorRamp,%20int,%20int,%20int,%20androidx.wear.watchface.complications.data.RangedValueComplicationData)>
pub fn[
  T1 : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat,
  T4 : IsMonochromaticImage,
  T5 : IsSmallImage,
  T6 : IsComplicationText,
  T7 : IsComplicationText,
  T8 : IsComplicationText,
  T9 : @AndroidApp.IsPendingIntent,
  T10 : IsTimeRange,
  T11 : @AndroidSupportWearableComplications.IsComplicationData,
  T12 : @AndroidContent.IsComponentName,
  T13 : IsColorRamp,
  T17 : IsRangedValueComplicationData,
] RangedValueComplicationData::new(
  value : Float,
  dynamic_value : T1?,
  min : Float,
  max : Float,
  monochromatic_image : T4?,
  small_image : T5?,
  title : T6?,
  text : T7?,
  content_description : T8?,
  tap_action : T9?,
  valid_time_range : T10?,
  cached_wire_complication_data : T11?,
  data_source : T12?,
  color_ramp : T13?,
  value_type : Int32,
  persistence_policy : Int32,
  display_policy : Int32,
  dynamic_value_invalidation_fallback : T17?,
) -> RangedValueComplicationData {
  let args = m_ranged_value_complication_data__new.borrow_args(18)
  args.set_f32(0, value)
  let held1 = match dynamic_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dynamic_builders_dynamic_float().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_f32(2, min)
  args.set_f32(3, max)
  let held4 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match content_description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(8, held8)
  let held9 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(9, held9)
  let held10 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(10, held10)
  let held11 = match cached_wire_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  args.set_obj(11, held11)
  let held12 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(12, held12)
  let held13 = match color_ramp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_ramp().as_jobject()
  }
  args.set_obj(13, held13)
  args.set_i32(14, value_type)
  args.set_i32(15, persistence_policy)
  args.set_i32(16, display_policy)
  let held17 = match dynamic_value_invalidation_fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_ranged_value_complication_data().as_jobject()
  }
  args.set_obj(17, held17)
  let made = m_ranged_value_complication_data__new.invoke_new(args)
  m_ranged_value_complication_data__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  @JniRuntime.keepalive(held17)
  match made {
    Some(obj) => RangedValueComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RangedValueComplicationData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ranged_value_complication_data__small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getSmallImage",
  b"()Landroidx/wear/watchface/complications/data/SmallImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getSmallImage()>
pub fn RangedValueComplicationData::small_image(
  self : RangedValueComplicationData,
) -> SmallImage? {
  let value = m_ranged_value_complication_data__small_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SmallImage::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getText",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getText()>
pub fn RangedValueComplicationData::text(
  self : RangedValueComplicationData,
) -> ComplicationText? {
  let value = m_ranged_value_complication_data__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getTitle",
  b"()Landroidx/wear/watchface/complications/data/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getTitle()>
pub fn RangedValueComplicationData::title(
  self : RangedValueComplicationData,
) -> ComplicationText? {
  let value = m_ranged_value_complication_data__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_ranged_value_complication_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#toString()>
pub fn RangedValueComplicationData::to_string_(
  self : RangedValueComplicationData,
) -> String {
  let value = m_ranged_value_complication_data__to_string_.invoke_string_0(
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
let m_ranged_value_complication_data__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"validate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#validate()>
pub fn RangedValueComplicationData::validate(
  self : RangedValueComplicationData,
) -> Unit {
  m_ranged_value_complication_data__validate.invoke_void_0(self.0)
}

///|
let m_ranged_value_complication_data__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getValue",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getValue()>
pub fn RangedValueComplicationData::value(
  self : RangedValueComplicationData,
) -> Float {
  let value = m_ranged_value_complication_data__value.invoke_f32_0(self.0)
  value
}

///|
let m_ranged_value_complication_data__value_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/RangedValueComplicationData", b"getValueType",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData#getValueType()>
pub fn RangedValueComplicationData::value_type(
  self : RangedValueComplicationData,
) -> Int32 {
  let value = m_ranged_value_complication_data__value_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RangedValueComplicationData::cast(
  obj : T,
) -> RangedValueComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getTapAction()>
pub fn RangedValueComplicationData::tap_action(
  self : RangedValueComplicationData,
) -> @AndroidApp.PendingIntent? {
  self.as_complication_data().tap_action()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getValidTimeRange()>
pub fn RangedValueComplicationData::valid_time_range(
  self : RangedValueComplicationData,
) -> TimeRange {
  self.as_complication_data().valid_time_range()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDataSource()>
pub fn RangedValueComplicationData::data_source(
  self : RangedValueComplicationData,
) -> @AndroidContent.ComponentName? {
  self.as_complication_data().data_source()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getPersistencePolicy()>
pub fn RangedValueComplicationData::persistence_policy(
  self : RangedValueComplicationData,
) -> Int32 {
  self.as_complication_data().persistence_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDisplayPolicy()>
pub fn RangedValueComplicationData::display_policy(
  self : RangedValueComplicationData,
) -> Int32 {
  self.as_complication_data().display_policy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#getDynamicValueInvalidationFallback()>
pub fn RangedValueComplicationData::dynamic_value_invalidation_fallback(
  self : RangedValueComplicationData,
) -> ComplicationData? {
  self.as_complication_data().dynamic_value_invalidation_fallback()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#isTapActionLostDueToSerialization()>
pub fn RangedValueComplicationData::is_tap_action_lost_due_to_serialization(
  self : RangedValueComplicationData,
) -> Bool {
  self.as_complication_data().is_tap_action_lost_due_to_serialization()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#setTapActionLostDueToSerialization(boolean)>
pub fn RangedValueComplicationData::set_tap_action_lost_due_to_serialization(
  self : RangedValueComplicationData,
  arg0 : Bool,
) -> Unit {
  self.as_complication_data().set_tap_action_lost_due_to_serialization(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#asWireComplicationData()>
pub fn RangedValueComplicationData::as_wire_complication_data(
  self : RangedValueComplicationData,
) -> @AndroidSupportWearableComplications.ComplicationData {
  self.as_complication_data().as_wire_complication_data()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RangedValueComplicationData::equals(
  self : RangedValueComplicationData,
  other : T?,
) -> Bool {
  self.as_complication_data().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#equalsUnevaluated(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : IsComplicationData] RangedValueComplicationData::equals_unevaluated(
  self : RangedValueComplicationData,
  other : T,
) -> Bool {
  self.as_complication_data().equals_unevaluated(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData#hashCode()>
pub fn RangedValueComplicationData::hash_code(
  self : RangedValueComplicationData,
) -> Int32 {
  self.as_complication_data().hash_code()
}
