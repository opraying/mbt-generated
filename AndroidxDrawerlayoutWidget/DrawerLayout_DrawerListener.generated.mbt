///|
/// java: androidx.drawerlayout.widget.DrawerLayout$DrawerListener
/// shell: name only
pub struct DrawerLayout_DrawerListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_DrawerListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_DrawerListener with fn from_jobject(
  obj,
) {
  DrawerLayout_DrawerListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_DrawerListener with fn static_class_name() {
  Some(b"androidx/drawerlayout/widget/DrawerLayout$DrawerListener")
}

///|
pub impl Eq for DrawerLayout_DrawerListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawerLayout_DrawerListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawerLayout_DrawerListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawerLayout_DrawerListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawerLayout_DrawerListener with Eq::{equal, not_equal}

///|
pub extend DrawerLayout_DrawerListener with Hash::{hash_combine, hash}

///|
pub extend DrawerLayout_DrawerListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawerLayout_DrawerListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawerLayout_DrawerListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawerLayout_DrawerListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawerLayout_DrawerListener {
  fn as_drawer_layout_drawer_listener(Self) -> DrawerLayout_DrawerListener
}

///|
pub impl IsDrawerLayout_DrawerListener for DrawerLayout_DrawerListener with fn as_drawer_layout_drawer_listener(
  self,
) {
  self
}

///|
pub extend DrawerLayout_DrawerListener with IsDrawerLayout_DrawerListener::{
  as_drawer_layout_drawer_listener,
}
