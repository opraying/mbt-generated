///|
/// java: androidx.drawerlayout.widget.DrawerLayout$LayoutParams
/// shell: name only
pub struct DrawerLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_LayoutParams with fn from_jobject(
  obj,
) {
  DrawerLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/drawerlayout/widget/DrawerLayout$LayoutParams")
}

///|
pub impl Eq for DrawerLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawerLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawerLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawerLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawerLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend DrawerLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend DrawerLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawerLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawerLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawerLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawerLayout_LayoutParams {
  fn as_drawer_layout_layout_params(Self) -> DrawerLayout_LayoutParams
}

///|
pub impl IsDrawerLayout_LayoutParams for DrawerLayout_LayoutParams with fn as_drawer_layout_layout_params(
  self,
) {
  self
}

///|
pub extend DrawerLayout_LayoutParams with IsDrawerLayout_LayoutParams::{
  as_drawer_layout_layout_params,
}
