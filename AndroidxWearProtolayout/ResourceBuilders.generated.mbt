///|
/// Builders for the resources for a layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders>
/// java: androidx.wear.protolayout.ResourceBuilders
pub struct ResourceBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders with fn from_jobject(obj) {
  ResourceBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ResourceBuilders")
}

///|
pub impl Eq for ResourceBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders {
  fn as_resource_builders(Self) -> ResourceBuilders
}

///|
pub impl IsResourceBuilders for ResourceBuilders with fn as_resource_builders(
  self,
) {
  self
}

///|
pub extend ResourceBuilders with IsResourceBuilders::{as_resource_builders}

///|
pub impl @JavaLang.IsObject for ResourceBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders#ANIMATED_IMAGE_FORMAT_AVD>
pub const ResourceBuilders_ANIMATED_IMAGE_FORMAT_AVD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders#ANIMATED_IMAGE_FORMAT_UNDEFINED>
pub const ResourceBuilders_ANIMATED_IMAGE_FORMAT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders#IMAGE_FORMAT_ARGB_8888>
pub const ResourceBuilders_IMAGE_FORMAT_ARGB_8888 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders#IMAGE_FORMAT_RGB_565>
pub const ResourceBuilders_IMAGE_FORMAT_RGB_565 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders#IMAGE_FORMAT_UNDEFINED>
pub const ResourceBuilders_IMAGE_FORMAT_UNDEFINED : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders::cast(
  obj : T,
) -> ResourceBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
