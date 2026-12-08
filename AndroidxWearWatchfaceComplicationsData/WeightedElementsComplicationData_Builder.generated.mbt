///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.WeightedElementsComplicationData$Builder
pub struct WeightedElementsComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Builder with fn from_jobject(
  obj,
) {
  WeightedElementsComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  )
}

///|
pub impl Eq for WeightedElementsComplicationData_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WeightedElementsComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WeightedElementsComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeightedElementsComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeightedElementsComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend WeightedElementsComplicationData_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WeightedElementsComplicationData_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WeightedElementsComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WeightedElementsComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WeightedElementsComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWeightedElementsComplicationData_Builder {
  fn as_weighted_elements_complication_data_builder(Self) -> WeightedElementsComplicationData_Builder
}

///|
pub impl IsWeightedElementsComplicationData_Builder for WeightedElementsComplicationData_Builder with fn as_weighted_elements_complication_data_builder(
  self,
) {
  self
}

///|
pub extend WeightedElementsComplicationData_Builder with IsWeightedElementsComplicationData_Builder::{
  as_weighted_elements_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for WeightedElementsComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for WeightedElementsComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_weighted_elements_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#build()>
pub fn WeightedElementsComplicationData_Builder::build(
  self : WeightedElementsComplicationData_Builder,
) -> WeightedElementsComplicationData {
  let value = m_weighted_elements_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WeightedElementsComplicationData::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"<init>", b"(Ljava/util/List;Landroidx/wear/watchface/complications/data/ComplicationText;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element;>;Landroidx/wear/watchface/complications/data/ComplicationText;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#Builder(java.util.List,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsComplicationText] WeightedElementsComplicationData_Builder::new(
  elements : T0,
  content_description : T1,
) -> WeightedElementsComplicationData_Builder {
  let args = m_weighted_elements_complication_data_builder__new.borrow_args(2)
  let held0 = elements.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = content_description.as_complication_text().as_jobject()
  args.set_obj(1, held1)
  let made = m_weighted_elements_complication_data_builder__new.invoke_new(args)
  m_weighted_elements_complication_data_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_weighted_elements_complication_data_builder__set_element_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setElementBackgroundColor", b"(I)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setElementBackgroundColor(int)>
pub fn WeightedElementsComplicationData_Builder::set_element_background_color(
  self : WeightedElementsComplicationData_Builder,
  element_background_color : Int32,
) -> WeightedElementsComplicationData_Builder {
  let value = m_weighted_elements_complication_data_builder__set_element_background_color.invoke_obj_i32(
    self.0,
    element_background_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setMonochromaticImage", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setMonochromaticImage(androidx.wear.watchface.complications.data.MonochromaticImage)>
pub fn[T : IsMonochromaticImage] WeightedElementsComplicationData_Builder::set_monochromatic_image(
  self : WeightedElementsComplicationData_Builder,
  monochromatic_image : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_monochromatic_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setSmallImage", b"(Landroidx/wear/watchface/complications/data/SmallImage;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setSmallImage(androidx.wear.watchface.complications.data.SmallImage)>
pub fn[T : IsSmallImage] WeightedElementsComplicationData_Builder::set_small_image(
  self : WeightedElementsComplicationData_Builder,
  small_image : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_small_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_tap_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setTapAction", b"(Landroid/app/PendingIntent;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setTapAction(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] WeightedElementsComplicationData_Builder::set_tap_action(
  self : WeightedElementsComplicationData_Builder,
  tap_action : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match tap_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_tap_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setText", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setText(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] WeightedElementsComplicationData_Builder::set_text(
  self : WeightedElementsComplicationData_Builder,
  text : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_text.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setTitle", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setTitle(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] WeightedElementsComplicationData_Builder::set_title(
  self : WeightedElementsComplicationData_Builder,
  title : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_title.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_weighted_elements_complication_data_builder__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder",
  b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;)Landroidx/wear/watchface/complications/data/WeightedElementsComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Builder#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange)>
pub fn[T : IsTimeRange] WeightedElementsComplicationData_Builder::set_valid_time_range(
  self : WeightedElementsComplicationData_Builder,
  valid_time_range : T?,
) -> WeightedElementsComplicationData_Builder {
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  let value = m_weighted_elements_complication_data_builder__set_valid_time_range.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WeightedElementsComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WeightedElementsComplicationData_Builder::cast(
  obj : T,
) -> WeightedElementsComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] WeightedElementsComplicationData_Builder::set_data_source(
  self : WeightedElementsComplicationData_Builder,
  data_source : T?,
) -> WeightedElementsComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    WeightedElementsComplicationData_Builder,
    WeightedElementsComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn WeightedElementsComplicationData_Builder::set_persistence_policy(
  self : WeightedElementsComplicationData_Builder,
  persistence_policy : Int32,
) -> WeightedElementsComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    WeightedElementsComplicationData_Builder,
    WeightedElementsComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn WeightedElementsComplicationData_Builder::set_display_policy(
  self : WeightedElementsComplicationData_Builder,
  display_policy : Int32,
) -> WeightedElementsComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    WeightedElementsComplicationData_Builder,
    WeightedElementsComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsWeightedElementsComplicationData] WeightedElementsComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : WeightedElementsComplicationData_Builder,
  fallback : T?,
) -> WeightedElementsComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    WeightedElementsComplicationData_Builder,
    WeightedElementsComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_weighted_elements_complication_data()),
  )
}
