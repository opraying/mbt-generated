///|
/// Builder for `AndroidSeekableAnimatedImageResourceByResId`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder>
/// java: androidx.wear.protolayout.ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder
pub struct ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  )
}

///|
pub impl Eq for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder {
  fn as_resource_builders_android_seekable_animated_image_resource_by_res_id_builder(
    Self,
  ) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder
}

///|
pub impl IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn as_resource_builders_android_seekable_animated_image_resource_by_res_id_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with IsResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::{
  as_resource_builders_android_seekable_animated_image_resource_by_res_id_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  b"build", b"()Landroidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder#build()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::build(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder#Builder()>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::new() -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder {
  let made = m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_animated_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  b"setAnimatedImageFormat", b"(I)Landroidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the format for the animated image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder#setAnimatedImageFormat(int)>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::set_animated_image_format(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder,
  animated_image_format : Int32,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_animated_image_format.invoke_obj_i32(
    self.0,
    animated_image_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  b"setProgress", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets a `androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat`, normally transformed from certain states with the data binding pipeline to control the progress of the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder#setProgress(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat] ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::set_progress(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder,
  progress : T,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_progress.invoke_obj_obj(
    self.0,
    progress.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder",
  b"setResourceId", b"(I)Landroidx/wear/protolayout/ResourceBuilders$AndroidSeekableAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the Android resource ID, e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidSeekableAnimatedImageResourceByResId.Builder#setResourceId(int)>
pub fn ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::set_resource_id(
  self : ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder,
  resource_id : Int32,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_seekable_animated_image_resource_by_res_id_builder__set_resource_id.invoke_obj_i32(
    self.0,
    resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder::cast(
  obj : T,
) -> ResourceBuilders_AndroidSeekableAnimatedImageResourceByResId_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
