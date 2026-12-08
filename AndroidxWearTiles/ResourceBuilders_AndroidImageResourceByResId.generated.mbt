///|
/// An image resource which maps to an Android drawable by resource ID.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.AndroidImageResourceByResId>
/// java: androidx.wear.tiles.ResourceBuilders$AndroidImageResourceByResId
pub struct ResourceBuilders_AndroidImageResourceByResId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceBuilders_AndroidImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AndroidImageResourceByResId with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourceBuilders$AndroidImageResourceByResId")
}

///|
pub impl Eq for ResourceBuilders_AndroidImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AndroidImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AndroidImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceBuilders_AndroidImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AndroidImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceBuilders_AndroidImageResourceByResId {
  fn as_resource_builders_android_image_resource_by_res_id(Self) -> ResourceBuilders_AndroidImageResourceByResId
}

///|
pub impl IsResourceBuilders_AndroidImageResourceByResId for ResourceBuilders_AndroidImageResourceByResId with fn as_resource_builders_android_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with IsResourceBuilders_AndroidImageResourceByResId::{
  as_resource_builders_android_image_resource_by_res_id,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AndroidImageResourceByResId with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AndroidImageResourceByResId with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_builders_android_image_resource_by_res_id__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$AndroidImageResourceByResId", b"getResourceId",
  b"()I", false,
)

///|
/// Gets the Android resource ID of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.AndroidImageResourceByResId#getResourceId()>
pub fn ResourceBuilders_AndroidImageResourceByResId::resource_id(
  self : ResourceBuilders_AndroidImageResourceByResId,
) -> Int32 {
  let value = m_resource_builders_android_image_resource_by_res_id__resource_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AndroidImageResourceByResId::cast(
  obj : T,
) -> ResourceBuilders_AndroidImageResourceByResId? {
  @JniRuntime.cast(obj.as_jobject())
}
