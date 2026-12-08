///|
/// Builder for `AndroidAnimatedImageResourceByResId`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder>
/// java: androidx.wear.protolayout.ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder
pub struct ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  )
}

///|
pub impl Eq for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidAnimatedImageResourceByResId_Builder {
  fn as_resource_builders_android_animated_image_resource_by_res_id_builder(
    Self,
  ) -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder
}

///|
pub impl IsResourceBuilders_AndroidAnimatedImageResourceByResId_Builder for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn as_resource_builders_android_animated_image_resource_by_res_id_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with IsResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::{
  as_resource_builders_android_animated_image_resource_by_res_id_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  b"build", b"()Landroidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder#build()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::build(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId {
  let value = m_resource_builders_android_animated_image_resource_by_res_id_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId::from_jobject(obj)
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder#Builder()>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::new() -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder {
  let made = m_resource_builders_android_animated_image_resource_by_res_id_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id_builder__set_animated_image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  b"setAnimatedImageFormat", b"(I)Landroidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the format for the animated image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder#setAnimatedImageFormat(int)>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::set_animated_image_format(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder,
  animated_image_format : Int32,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_animated_image_resource_by_res_id_builder__set_animated_image_format.invoke_obj_i32(
    self.0,
    animated_image_format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id_builder__set_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  b"setResourceId", b"(I)Landroidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the Android resource ID, e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder#setResourceId(int)>
pub fn ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::set_resource_id(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder,
  resource_id : Int32,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_animated_image_resource_by_res_id_builder__set_resource_id.invoke_obj_i32(
    self.0,
    resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_resource_builders_android_animated_image_resource_by_res_id_builder__set_start_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder",
  b"setStartTrigger", b"(Landroidx/wear/protolayout/TriggerBuilders$Trigger;)Landroidx/wear/protolayout/ResourceBuilders$AndroidAnimatedImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the trigger to start the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidAnimatedImageResourceByResId.Builder#setStartTrigger(androidx.wear.protolayout.TriggerBuilders.Trigger)>
pub fn[T : IsTriggerBuilders_Trigger] ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::set_start_trigger(
  self : ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder,
  start_trigger : T,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder {
  let value = m_resource_builders_android_animated_image_resource_by_res_id_builder__set_start_trigger.invoke_obj_obj(
    self.0,
    start_trigger.as_trigger_builders_trigger().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder::cast(
  obj : T,
) -> ResourceBuilders_AndroidAnimatedImageResourceByResId_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
