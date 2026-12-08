///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;Landroidx/wear/watchface/complications/data/GoalProgressComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.GoalProgressComplicationData$Builder
pub struct GoalProgressComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Builder with fn from_jobject(
  obj,
) {
  GoalProgressComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  )
}

///|
pub impl Eq for GoalProgressComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GoalProgressComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GoalProgressComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GoalProgressComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GoalProgressComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend GoalProgressComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend GoalProgressComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GoalProgressComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GoalProgressComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GoalProgressComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGoalProgressComplicationData_Builder {
  fn as_goal_progress_complication_data_builder(Self) -> GoalProgressComplicationData_Builder
}

///|
pub impl IsGoalProgressComplicationData_Builder for GoalProgressComplicationData_Builder with fn as_goal_progress_complication_data_builder(
  self,
) {
  self
}

///|
pub extend GoalProgressComplicationData_Builder with IsGoalProgressComplicationData_Builder::{
  as_goal_progress_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for GoalProgressComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend GoalProgressComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for GoalProgressComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GoalProgressComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_goal_progress_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/GoalProgressComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#build()>
pub fn GoalProgressComplicationData_Builder::build(
  self : GoalProgressComplicationData_Builder,
) -> GoalProgressComplicationData {
  let value = m_goal_progress_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GoalProgressComplicationData::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"<init>", b"(FFLandroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#Builder(float,%20float,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] GoalProgressComplicationData_Builder::new(
  value : Float,
  target_value : Float,
  content_description : T,
) -> GoalProgressComplicationData_Builder {
  let args = m_goal_progress_complication_data_builder__new.borrow_args(3)
  args.set_f32(0, value)
  args.set_f32(1, target_value)
  let held2 = content_description.as_complication_text().as_jobject()
  args.set_obj(2, held2)
  let made = m_goal_progress_complication_data_builder__new.invoke_new(args)
  m_goal_progress_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_goal_progress_complication_data_builder__new_dynamic_float_float_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"<init>", b"(FLandroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;FLandroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#Builder(float,%20androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat,%20float,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[
  T1 : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat,
  T3 : IsComplicationText,
] GoalProgressComplicationData_Builder::new_dynamic_float_float_complication_text(
  value : Float,
  dynamic_value : T1?,
  target_value : Float,
  content_description : T3,
) -> GoalProgressComplicationData_Builder {
  let args = m_goal_progress_complication_data_builder__new_dynamic_float_float_complication_text.borrow_args(
    4,
  )
  args.set_f32(0, value)
  let held1 = match dynamic_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dynamic_builders_dynamic_float().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_f32(2, target_value)
  let held3 = content_description.as_complication_text().as_jobject()
  args.set_obj(3, held3)
  let made = m_goal_progress_complication_data_builder__new_dynamic_float_float_complication_text.invoke_new(
    args,
  )
  m_goal_progress_complication_data_builder__new_dynamic_float_float_complication_text.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_goal_progress_complication_data_builder__new_dynamic_float_float_float_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"<init>", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;FFLandroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#Builder(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat,%20float,%20float,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat,
  T3 : IsComplicationText,
] GoalProgressComplicationData_Builder::new_dynamic_float_float_float_complication_text(
  dynamic_value : T0,
  fallback_value : Float,
  target_value : Float,
  content_description : T3,
) -> GoalProgressComplicationData_Builder {
  let args = m_goal_progress_complication_data_builder__new_dynamic_float_float_float_complication_text.borrow_args(
    4,
  )
  let held0 = dynamic_value.as_dynamic_builders_dynamic_float().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, fallback_value)
  args.set_f32(2, target_value)
  let held3 = content_description.as_complication_text().as_jobject()
  args.set_obj(3, held3)
  let made = m_goal_progress_complication_data_builder__new_dynamic_float_float_float_complication_text.invoke_new(
    args,
  )
  m_goal_progress_complication_data_builder__new_dynamic_float_float_float_complication_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_goal_progress_complication_data_builder__set_color_ramp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setColorRamp", b"(Landroidx/wear/watchface/complications/data/ColorRamp;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setColorRamp(androidx.wear.watchface.complications.data.ColorRamp)>
pub fn[T : IsColorRamp] GoalProgressComplicationData_Builder::set_color_ramp(
  self : GoalProgressComplicationData_Builder,
  color_ramp : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match color_ramp {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_ramp().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_color_ramp.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setMonochromaticImage", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setMonochromaticImage(androidx.wear.watchface.complications.data.MonochromaticImage)>
pub fn[T : IsMonochromaticImage] GoalProgressComplicationData_Builder::set_monochromatic_image(
  self : GoalProgressComplicationData_Builder,
  monochromatic_image : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_monochromatic_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setSmallImage", b"(Landroidx/wear/watchface/complications/data/SmallImage;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setSmallImage(androidx.wear.watchface.complications.data.SmallImage)>
pub fn[T : IsSmallImage] GoalProgressComplicationData_Builder::set_small_image(
  self : GoalProgressComplicationData_Builder,
  small_image : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_small_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] GoalProgressComplicationData_Builder::set_tap_action(
  self : GoalProgressComplicationData_Builder,
  tap_action : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setText", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setText(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] GoalProgressComplicationData_Builder::set_text(
  self : GoalProgressComplicationData_Builder,
  text : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_text.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setTitle", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setTitle(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] GoalProgressComplicationData_Builder::set_title(
  self : GoalProgressComplicationData_Builder,
  title : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_title.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_goal_progress_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/GoalProgressComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] GoalProgressComplicationData_Builder::set_valid_time_range(
  self : GoalProgressComplicationData_Builder,
  valid_time_range : T?,
) -> GoalProgressComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_goal_progress_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GoalProgressComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => GoalProgressComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GoalProgressComplicationData_Builder::cast(
  obj : T,
) -> GoalProgressComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] GoalProgressComplicationData_Builder::set_data_source(
  self : GoalProgressComplicationData_Builder,
  data_source : T?,
) -> GoalProgressComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    GoalProgressComplicationData_Builder,
    GoalProgressComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn GoalProgressComplicationData_Builder::set_persistence_policy(
  self : GoalProgressComplicationData_Builder,
  persistence_policy : Int32,
) -> GoalProgressComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    GoalProgressComplicationData_Builder,
    GoalProgressComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn GoalProgressComplicationData_Builder::set_display_policy(
  self : GoalProgressComplicationData_Builder,
  display_policy : Int32,
) -> GoalProgressComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    GoalProgressComplicationData_Builder,
    GoalProgressComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsGoalProgressComplicationData] GoalProgressComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : GoalProgressComplicationData_Builder,
  fallback : T?,
) -> GoalProgressComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    GoalProgressComplicationData_Builder,
    GoalProgressComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_goal_progress_complication_data()),
  )
}
