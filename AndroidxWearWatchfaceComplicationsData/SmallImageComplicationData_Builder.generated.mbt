///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/SmallImageComplicationData$Builder;Landroidx/wear/watchface/complications/data/SmallImageComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.SmallImageComplicationData$Builder
pub struct SmallImageComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Builder with fn from_jobject(
  obj,
) {
  SmallImageComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Builder",
  )
}

///|
pub impl Eq for SmallImageComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImageComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImageComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImageComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImageComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend SmallImageComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend SmallImageComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImageComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SmallImageComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SmallImageComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImageComplicationData_Builder {
  fn as_small_image_complication_data_builder(Self) -> SmallImageComplicationData_Builder
}

///|
pub impl IsSmallImageComplicationData_Builder for SmallImageComplicationData_Builder with fn as_small_image_complication_data_builder(
  self,
) {
  self
}

///|
pub extend SmallImageComplicationData_Builder with IsSmallImageComplicationData_Builder::{
  as_small_image_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for SmallImageComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend SmallImageComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for SmallImageComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImageComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_small_image_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/SmallImageComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Builder#build()>
pub fn SmallImageComplicationData_Builder::build(
  self : SmallImageComplicationData_Builder,
) -> SmallImageComplicationData {
  let value = m_small_image_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImageComplicationData::from_jobject(obj)
  }
}

///|
let m_small_image_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Builder",
  b"<init>", b"(Landroidx/wear/watchface/complications/data/SmallImage;Landroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Builder#Builder(androidx.wear.watchface.complications.data.SmallImage,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T0 : IsSmallImage, T1 : IsComplicationText] SmallImageComplicationData_Builder::new(
  small_image : T0,
  content_description : T1,
) -> SmallImageComplicationData_Builder {
  let args = m_small_image_complication_data_builder__new.borrow_args(2)
  let held0 = small_image.as_small_image().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.as_complication_text().as_jobject()
  args.set_obj(1, held1)
  let made = m_small_image_complication_data_builder__new.invoke_new(args)
  m_small_image_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SmallImageComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_small_image_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/SmallImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] SmallImageComplicationData_Builder::set_tap_action(
  self : SmallImageComplicationData_Builder,
  tap_action : T?,
) -> SmallImageComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_small_image_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SmallImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_small_image_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/SmallImageComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] SmallImageComplicationData_Builder::set_valid_time_range(
  self : SmallImageComplicationData_Builder,
  valid_time_range : T?,
) -> SmallImageComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_small_image_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SmallImageComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SmallImageComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SmallImageComplicationData_Builder::cast(
  obj : T,
) -> SmallImageComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] SmallImageComplicationData_Builder::set_data_source(
  self : SmallImageComplicationData_Builder,
  data_source : T?,
) -> SmallImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    SmallImageComplicationData_Builder,
    SmallImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn SmallImageComplicationData_Builder::set_persistence_policy(
  self : SmallImageComplicationData_Builder,
  persistence_policy : Int32,
) -> SmallImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    SmallImageComplicationData_Builder,
    SmallImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn SmallImageComplicationData_Builder::set_display_policy(
  self : SmallImageComplicationData_Builder,
  display_policy : Int32,
) -> SmallImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    SmallImageComplicationData_Builder,
    SmallImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsSmallImageComplicationData] SmallImageComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : SmallImageComplicationData_Builder,
  fallback : T?,
) -> SmallImageComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    SmallImageComplicationData_Builder,
    SmallImageComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_small_image_complication_data()),
  )
}
