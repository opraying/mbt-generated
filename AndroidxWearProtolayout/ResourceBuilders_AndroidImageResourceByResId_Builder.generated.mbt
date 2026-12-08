///|
/// Builder for `AndroidImageResourceByResId`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidImageResourceByResId.Builder>
/// java: androidx.wear.protolayout.ResourceBuilders$AndroidImageResourceByResId$Builder
pub struct ResourceBuilders_AndroidImageResourceByResId_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId_Builder with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidImageResourceByResId_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId$Builder",
  )
}

///|
pub impl Eq for ResourceBuilders_AndroidImageResourceByResId_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidImageResourceByResId_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidImageResourceByResId_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidImageResourceByResId_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidImageResourceByResId_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidImageResourceByResId_Builder {
  fn as_resource_builders_android_image_resource_by_res_id_builder(Self) -> ResourceBuilders_AndroidImageResourceByResId_Builder
}

///|
pub impl IsResourceBuilders_AndroidImageResourceByResId_Builder for ResourceBuilders_AndroidImageResourceByResId_Builder with fn as_resource_builders_android_image_resource_by_res_id_builder(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with IsResourceBuilders_AndroidImageResourceByResId_Builder::{
  as_resource_builders_android_image_resource_by_res_id_builder,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidImageResourceByResId_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_image_resource_by_res_id_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId$Builder",
  b"build", b"()Landroidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidImageResourceByResId.Builder#build()>
pub fn ResourceBuilders_AndroidImageResourceByResId_Builder::build(
  self : ResourceBuilders_AndroidImageResourceByResId_Builder,
) -> ResourceBuilders_AndroidImageResourceByResId {
  let value = m_resource_builders_android_image_resource_by_res_id_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidImageResourceByResId::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ResourceBuilders_AndroidImageResourceByResId::from_jobject(obj)
  }
}

///|
let m_resource_builders_android_image_resource_by_res_id_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidImageResourceByResId.Builder#Builder()>
pub fn ResourceBuilders_AndroidImageResourceByResId_Builder::new() -> ResourceBuilders_AndroidImageResourceByResId_Builder {
  let made = m_resource_builders_android_image_resource_by_res_id_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      ResourceBuilders_AndroidImageResourceByResId_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_resource_builders_android_image_resource_by_res_id_builder__set_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId$Builder",
  b"setResourceId", b"(I)Landroidx/wear/protolayout/ResourceBuilders$AndroidImageResourceByResId$Builder;",
  false,
)

///|
/// Sets the Android resource ID of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AndroidImageResourceByResId.Builder#setResourceId(int)>
pub fn ResourceBuilders_AndroidImageResourceByResId_Builder::set_resource_id(
  self : ResourceBuilders_AndroidImageResourceByResId_Builder,
  resource_id : Int32,
) -> ResourceBuilders_AndroidImageResourceByResId_Builder {
  let value = m_resource_builders_android_image_resource_by_res_id_builder__set_resource_id.invoke_obj_i32(
    self.0,
    resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ResourceBuilders_AndroidImageResourceByResId_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ResourceBuilders_AndroidImageResourceByResId_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidImageResourceByResId_Builder::cast(
  obj : T,
) -> ResourceBuilders_AndroidImageResourceByResId_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
