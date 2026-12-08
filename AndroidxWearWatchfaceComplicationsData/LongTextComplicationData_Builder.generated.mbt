///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;Landroidx/wear/watchface/complications/data/LongTextComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.LongTextComplicationData$Builder
pub struct LongTextComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData_Builder with fn from_jobject(
  obj,
) {
  LongTextComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongTextComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  )
}

///|
pub impl Eq for LongTextComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongTextComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongTextComplicationData_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongTextComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongTextComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend LongTextComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend LongTextComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LongTextComplicationData_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongTextComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongTextComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongTextComplicationData_Builder {
  fn as_long_text_complication_data_builder(Self) -> LongTextComplicationData_Builder
}

///|
pub impl IsLongTextComplicationData_Builder for LongTextComplicationData_Builder with fn as_long_text_complication_data_builder(
  self,
) {
  self
}

///|
pub extend LongTextComplicationData_Builder with IsLongTextComplicationData_Builder::{
  as_long_text_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for LongTextComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend LongTextComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for LongTextComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LongTextComplicationData_Builder with @JavaLang.IsObject::{as_object}

///|
let m_long_text_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/LongTextComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#build()>
pub fn LongTextComplicationData_Builder::build(
  self : LongTextComplicationData_Builder,
) -> LongTextComplicationData {
  let value = m_long_text_complication_data_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#Builder(androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T0 : IsComplicationText, T1 : IsComplicationText] LongTextComplicationData_Builder::new(
  text : T0,
  content_description : T1,
) -> LongTextComplicationData_Builder {
  let args = m_long_text_complication_data_builder__new.borrow_args(2)
  let held0 = text.as_complication_text().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.as_complication_text().as_jobject()
  args.set_obj(1, held1)
  let made = m_long_text_complication_data_builder__new.invoke_new(args)
  m_long_text_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long_text_complication_data_builder__set_monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"setMonochromaticImage", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;)Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#setMonochromaticImage(androidx.wear.watchface.complications.data.MonochromaticImage)>
pub fn[T : IsMonochromaticImage] LongTextComplicationData_Builder::set_monochromatic_image(
  self : LongTextComplicationData_Builder,
  icon : T?,
) -> LongTextComplicationData_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  let value = m_long_text_complication_data_builder__set_monochromatic_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data_builder__set_small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"setSmallImage", b"(Landroidx/wear/watchface/complications/data/SmallImage;)Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#setSmallImage(androidx.wear.watchface.complications.data.SmallImage)>
pub fn[T : IsSmallImage] LongTextComplicationData_Builder::set_small_image(
  self : LongTextComplicationData_Builder,
  small_image : T?,
) -> LongTextComplicationData_Builder {
  let held0 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  let value = m_long_text_complication_data_builder__set_small_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] LongTextComplicationData_Builder::set_tap_action(
  self : LongTextComplicationData_Builder,
  tap_action : T?,
) -> LongTextComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_long_text_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"setTitle", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#setTitle(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] LongTextComplicationData_Builder::set_title(
  self : LongTextComplicationData_Builder,
  title : T?,
) -> LongTextComplicationData_Builder {
  let held0 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_long_text_complication_data_builder__set_title.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_long_text_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/LongTextComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/LongTextComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/LongTextComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] LongTextComplicationData_Builder::set_valid_time_range(
  self : LongTextComplicationData_Builder,
  valid_time_range : T?,
) -> LongTextComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_long_text_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LongTextComplicationData_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongTextComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LongTextComplicationData_Builder::cast(
  obj : T,
) -> LongTextComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] LongTextComplicationData_Builder::set_data_source(
  self : LongTextComplicationData_Builder,
  data_source : T?,
) -> LongTextComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    LongTextComplicationData_Builder,
    LongTextComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn LongTextComplicationData_Builder::set_persistence_policy(
  self : LongTextComplicationData_Builder,
  persistence_policy : Int32,
) -> LongTextComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    LongTextComplicationData_Builder,
    LongTextComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn LongTextComplicationData_Builder::set_display_policy(
  self : LongTextComplicationData_Builder,
  display_policy : Int32,
) -> LongTextComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    LongTextComplicationData_Builder,
    LongTextComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsLongTextComplicationData] LongTextComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : LongTextComplicationData_Builder,
  fallback : T?,
) -> LongTextComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    LongTextComplicationData_Builder,
    LongTextComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_long_text_complication_data()),
  )
}
