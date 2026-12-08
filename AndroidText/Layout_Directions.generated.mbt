///|
/// Stores information about bidirectional (left-to-right or right-to-left) text within the layout of a line.
/// Docs: <https://developer.android.com/reference/android/text/Layout.Directions>
/// java: android.text.Layout$Directions
pub struct Layout_Directions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Layout_Directions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Layout_Directions with fn from_jobject(obj) {
  Layout_Directions(obj)
}

///|
pub impl @JniRuntime.JavaObject for Layout_Directions with fn static_class_name() {
  Some(b"android/text/Layout$Directions")
}

///|
pub impl Eq for Layout_Directions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Layout_Directions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Layout_Directions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Layout_Directions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Layout_Directions with Eq::{equal, not_equal}

///|
pub extend Layout_Directions with Hash::{hash_combine, hash}

///|
pub extend Layout_Directions with Show::{output, to_string}

///|
pub impl @debug.Debug for Layout_Directions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Layout_Directions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Layout_Directions with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayout_Directions {
  fn as_layout_directions(Self) -> Layout_Directions
}

///|
pub impl IsLayout_Directions for Layout_Directions with fn as_layout_directions(
  self,
) {
  self
}

///|
pub extend Layout_Directions with IsLayout_Directions::{as_layout_directions}

///|
pub impl @JavaLang.IsObject for Layout_Directions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Layout_Directions with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Layout_Directions::cast(
  obj : T,
) -> Layout_Directions? {
  @JniRuntime.cast(obj.as_jobject())
}
