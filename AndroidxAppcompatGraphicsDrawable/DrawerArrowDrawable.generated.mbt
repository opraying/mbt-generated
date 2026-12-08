///|
/// java: androidx.appcompat.graphics.drawable.DrawerArrowDrawable
/// shell: name only
pub struct DrawerArrowDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawerArrowDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawerArrowDrawable with fn from_jobject(
  obj,
) {
  DrawerArrowDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawerArrowDrawable with fn static_class_name() {
  Some(b"androidx/appcompat/graphics/drawable/DrawerArrowDrawable")
}

///|
pub impl Eq for DrawerArrowDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawerArrowDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawerArrowDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawerArrowDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawerArrowDrawable with Eq::{equal, not_equal}

///|
pub extend DrawerArrowDrawable with Hash::{hash_combine, hash}

///|
pub extend DrawerArrowDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawerArrowDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawerArrowDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawerArrowDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawerArrowDrawable {
  fn as_drawer_arrow_drawable(Self) -> DrawerArrowDrawable
}

///|
pub impl IsDrawerArrowDrawable for DrawerArrowDrawable with fn as_drawer_arrow_drawable(
  self,
) {
  self
}

///|
pub extend DrawerArrowDrawable with IsDrawerArrowDrawable::{
  as_drawer_arrow_drawable,
}
