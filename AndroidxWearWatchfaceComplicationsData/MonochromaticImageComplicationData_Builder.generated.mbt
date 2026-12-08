///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder;Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.MonochromaticImageComplicationData$Builder
pub struct MonochromaticImageComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Builder with fn from_jobject(
  obj,
) {
  MonochromaticImageComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder",
  )
}

///|
pub impl Eq for MonochromaticImageComplicationData_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImageComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImageComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImageComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImageComplicationData_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend MonochromaticImageComplicationData_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MonochromaticImageComplicationData_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MonochromaticImageComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MonochromaticImageComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImageComplicationData_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMonochromaticImageComplicationData_Builder {
  fn as_monochromatic_image_complication_data_builder(Self) -> MonochromaticImageComplicationData_Builder
}

///|
pub impl IsMonochromaticImageComplicationData_Builder for MonochromaticImageComplicationData_Builder with fn as_monochromatic_image_complication_data_builder(
  self,
) {
  self
}

///|
pub extend MonochromaticImageComplicationData_Builder with IsMonochromaticImageComplicationData_Builder::{
  as_monochromatic_image_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for MonochromaticImageComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend MonochromaticImageComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImageComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImageComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_monochromatic_image_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Builder#build()>
pub fn MonochromaticImageComplicationData_Builder::build(
  self : MonochromaticImageComplicationData_Builder,
) -> MonochromaticImageComplicationData {
  let value = m_monochromatic_image_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => MonochromaticImageComplicationData::from_jobject(obj)
  }
}

///|
let m_monochromatic_image_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;Landroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Builder#Builder(androidx.wear.watchface.complications.data.MonochromaticImage,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T0 : IsMonochromaticImage, T1 : IsComplicationText] MonochromaticImageComplicationData_Builder::new(
  monochromatic_image : T0,
  content_description : T1,
) -> MonochromaticImageComplicationData_Builder {
  let args = m_monochromatic_image_complication_data_builder__new.borrow_args(2)
  let held0 = monochromatic_image.as_monochromatic_image().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.as_complication_text().as_jobject()
  args.set_obj(1, held1)
  let made = m_monochromatic_image_complication_data_builder__new.invoke_new(
    args,
  )
  m_monochromatic_image_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MonochromaticImageComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_monochromatic_image_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] MonochromaticImageComplicationData_Builder::set_tap_action(
  self : MonochromaticImageComplicationData_Builder,
  tap_action : T?,
) -> MonochromaticImageComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_monochromatic_image_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => MonochromaticImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_monochromatic_image_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] MonochromaticImageComplicationData_Builder::set_valid_time_range(
  self : MonochromaticImageComplicationData_Builder,
  valid_time_range : T?,
) -> MonochromaticImageComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_monochromatic_image_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MonochromaticImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => MonochromaticImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MonochromaticImageComplicationData_Builder::cast(
  obj : T,
) -> MonochromaticImageComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MonochromaticImageComplicationData_Builder::set_data_source(
  self : MonochromaticImageComplicationData_Builder,
  data_source : T?,
) -> MonochromaticImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    MonochromaticImageComplicationData_Builder,
    MonochromaticImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn MonochromaticImageComplicationData_Builder::set_persistence_policy(
  self : MonochromaticImageComplicationData_Builder,
  persistence_policy : Int32,
) -> MonochromaticImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    MonochromaticImageComplicationData_Builder,
    MonochromaticImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn MonochromaticImageComplicationData_Builder::set_display_policy(
  self : MonochromaticImageComplicationData_Builder,
  display_policy : Int32,
) -> MonochromaticImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    MonochromaticImageComplicationData_Builder,
    MonochromaticImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsMonochromaticImageComplicationData] MonochromaticImageComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : MonochromaticImageComplicationData_Builder,
  fallback : T?,
) -> MonochromaticImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    MonochromaticImageComplicationData_Builder,
    MonochromaticImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_monochromatic_image_complication_data()),
  )
}
