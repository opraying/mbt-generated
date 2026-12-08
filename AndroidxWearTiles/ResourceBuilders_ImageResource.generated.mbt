///|
/// An image resource, which can be used by layouts.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource>
/// java: androidx.wear.tiles.ResourceBuilders$ImageResource
pub struct ResourceBuilders_ImageResource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource with fn from_jobject(
  obj,
) {
  ResourceBuilders_ImageResource(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageResource with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourceBuilders$ImageResource")
}

///|
pub impl Eq for ResourceBuilders_ImageResource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_ImageResource with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_ImageResource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_ImageResource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_ImageResource with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_ImageResource with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_ImageResource with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_ImageResource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBuilders_ImageResource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_ImageResource with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_ImageResource {
  fn as_resource_builders_image_resource(Self) -> ResourceBuilders_ImageResource
}

///|
pub impl IsResourceBuilders_ImageResource for ResourceBuilders_ImageResource with fn as_resource_builders_image_resource(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_ImageResource with IsResourceBuilders_ImageResource::{
  as_resource_builders_image_resource,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_ImageResource with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_ImageResource with @JavaLang.IsObject::{as_object}

///|
let m_resource_builders_image_resource__android_resource_by_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource", b"getAndroidResourceByResId",
  b"()Landroidx/wear/tiles/ResourceBuilders$AndroidImageResourceByResId;", false,
)

///|
/// Gets an image resource that maps to an Android drawable by resource ID.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource#getAndroidResourceByResId()>
pub fn ResourceBuilders_ImageResource::android_resource_by_res_id(
  self : ResourceBuilders_ImageResource,
) -> ResourceBuilders_AndroidImageResourceByResId? {
  let value = m_resource_builders_image_resource__android_resource_by_res_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(ResourceBuilders_AndroidImageResourceByResId::from_jobject(obj))
  }
}

///|
let m_resource_builders_image_resource__inline_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourceBuilders$ImageResource", b"getInlineResource", b"()Landroidx/wear/tiles/ResourceBuilders$InlineImageResource;",
  false,
)

///|
/// Gets an image resource that contains the image data inline.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourceBuilders.ImageResource#getInlineResource()>
pub fn ResourceBuilders_ImageResource::inline_resource(
  self : ResourceBuilders_ImageResource,
) -> ResourceBuilders_InlineImageResource? {
  let value = m_resource_builders_image_resource__inline_resource.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ResourceBuilders_InlineImageResource::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_ImageResource::cast(
  obj : T,
) -> ResourceBuilders_ImageResource? {
  @JniRuntime.cast(obj.as_jobject())
}
