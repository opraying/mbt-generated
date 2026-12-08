///|
/// java: androidx.drawerlayout.widget.DrawerLayout
/// shell: name only
pub struct DrawerLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawerLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout with fn from_jobject(obj) {
  DrawerLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout with fn static_class_name() {
  Some(b"androidx/drawerlayout/widget/DrawerLayout")
}

///|
pub impl Eq for DrawerLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawerLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawerLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawerLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawerLayout with Eq::{equal, not_equal}

///|
pub extend DrawerLayout with Hash::{hash_combine, hash}

///|
pub extend DrawerLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawerLayout with fn to_repr(self) {
  @debug.Repr::opaque_("DrawerLayout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DrawerLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawerLayout {
  fn as_drawer_layout(Self) -> DrawerLayout
}

///|
pub impl IsDrawerLayout for DrawerLayout with fn as_drawer_layout(self) {
  self
}

///|
pub extend DrawerLayout with IsDrawerLayout::{as_drawer_layout}
