///|
/// signature: Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder;Landroidx/wear/watchface/complications/data/NoPermissionComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder>
/// java: androidx.wear.watchface.complications.data.NoPermissionComplicationData$Builder
pub struct NoPermissionComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Builder with fn from_jobject(
  obj,
) {
  NoPermissionComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoPermissionComplicationData_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  )
}

///|
pub impl Eq for NoPermissionComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoPermissionComplicationData_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoPermissionComplicationData_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoPermissionComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoPermissionComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend NoPermissionComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend NoPermissionComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NoPermissionComplicationData_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NoPermissionComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoPermissionComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoPermissionComplicationData_Builder {
  fn as_no_permission_complication_data_builder(Self) -> NoPermissionComplicationData_Builder
}

///|
pub impl IsNoPermissionComplicationData_Builder for NoPermissionComplicationData_Builder with fn as_no_permission_complication_data_builder(
  self,
) {
  self
}

///|
pub extend NoPermissionComplicationData_Builder with IsNoPermissionComplicationData_Builder::{
  as_no_permission_complication_data_builder,
}

///|
pub impl IsComplicationData_BaseBuilder for NoPermissionComplicationData_Builder with fn as_complication_data_base_builder(
  self,
) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend NoPermissionComplicationData_Builder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl @JavaLang.IsObject for NoPermissionComplicationData_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoPermissionComplicationData_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_no_permission_complication_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"build", b"()Landroidx/wear/watchface/complications/data/NoPermissionComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#build()>
pub fn NoPermissionComplicationData_Builder::build(
  self : NoPermissionComplicationData_Builder,
) -> NoPermissionComplicationData {
  let value = m_no_permission_complication_data_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoPermissionComplicationData::from_jobject(obj)
  }
}

///|
let m_no_permission_complication_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#Builder()>
pub fn NoPermissionComplicationData_Builder::new() -> NoPermissionComplicationData_Builder {
  let made = m_no_permission_complication_data_builder__new.invoke_new_0()
  match made {
    Some(obj) => NoPermissionComplicationData_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_no_permission_complication_data_builder__set_monochromatic_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"setMonochromaticImage", b"(Landroidx/wear/watchface/complications/data/MonochromaticImage;)Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#setMonochromaticImage(androidx.wear.watchface.complications.data.MonochromaticImage)>
pub fn[T : IsMonochromaticImage] NoPermissionComplicationData_Builder::set_monochromatic_image(
  self : NoPermissionComplicationData_Builder,
  monochromatic_image : T?,
) -> NoPermissionComplicationData_Builder {
  let held0 = match monochromatic_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_monochromatic_image().as_jobject()
  }
  let value = m_no_permission_complication_data_builder__set_monochromatic_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NoPermissionComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_no_permission_complication_data_builder__set_small_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"setSmallImage", b"(Landroidx/wear/watchface/complications/data/SmallImage;)Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#setSmallImage(androidx.wear.watchface.complications.data.SmallImage)>
pub fn[T : IsSmallImage] NoPermissionComplicationData_Builder::set_small_image(
  self : NoPermissionComplicationData_Builder,
  small_image : T?,
) -> NoPermissionComplicationData_Builder {
  let held0 = match small_image {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_small_image().as_jobject()
  }
  let value = m_no_permission_complication_data_builder__set_small_image.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NoPermissionComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_no_permission_complication_data_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"setText", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#setText(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] NoPermissionComplicationData_Builder::set_text(
  self : NoPermissionComplicationData_Builder,
  text : T?,
) -> NoPermissionComplicationData_Builder {
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_no_permission_complication_data_builder__set_text.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NoPermissionComplicationData_Builder::from_jobject(obj)
  }
}

///|
let m_no_permission_complication_data_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder",
  b"setTitle", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/NoPermissionComplicationData$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoPermissionComplicationData.Builder#setTitle(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] NoPermissionComplicationData_Builder::set_title(
  self : NoPermissionComplicationData_Builder,
  title : T?,
) -> NoPermissionComplicationData_Builder {
  let held0 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  let value = m_no_permission_complication_data_builder__set_title.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NoPermissionComplicationData_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NoPermissionComplicationData_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoPermissionComplicationData_Builder::cast(
  obj : T,
) -> NoPermissionComplicationData_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] NoPermissionComplicationData_Builder::set_data_source(
  self : NoPermissionComplicationData_Builder,
  data_source : T?,
) -> NoPermissionComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    NoPermissionComplicationData_Builder,
    NoPermissionComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_data_source(data_source)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn NoPermissionComplicationData_Builder::set_persistence_policy(
  self : NoPermissionComplicationData_Builder,
  persistence_policy : Int32,
) -> NoPermissionComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    NoPermissionComplicationData_Builder,
    NoPermissionComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_persistence_policy(persistence_policy)
}

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn NoPermissionComplicationData_Builder::set_display_policy(
  self : NoPermissionComplicationData_Builder,
  display_policy : Int32,
) -> NoPermissionComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    NoPermissionComplicationData_Builder,
    NoPermissionComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_display_policy(display_policy)
}

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[T : IsNoPermissionComplicationData] NoPermissionComplicationData_Builder::set_dynamic_value_invalidation_fallback(
  self : NoPermissionComplicationData_Builder,
  fallback : T?,
) -> NoPermissionComplicationData_Builder {
  let super_ : ComplicationData_BaseBuilder[
    NoPermissionComplicationData_Builder,
    NoPermissionComplicationData,
  ] = ComplicationData_BaseBuilder::from_jobject(self.0)
  super_.set_dynamic_value_invalidation_fallback(
    fallback.map(x => x.as_no_permission_complication_data()),
  )
}
