///|
/// java: androidx.viewpager.widget.PagerAdapter
/// shell: name only
pub struct PagerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PagerAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PagerAdapter with fn from_jobject(obj) {
  PagerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PagerAdapter with fn static_class_name() {
  Some(b"androidx/viewpager/widget/PagerAdapter")
}

///|
pub impl Eq for PagerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PagerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PagerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PagerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PagerAdapter with Eq::{equal, not_equal}

///|
pub extend PagerAdapter with Hash::{hash_combine, hash}

///|
pub extend PagerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for PagerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_("PagerAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PagerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPagerAdapter {
  fn as_pager_adapter(Self) -> PagerAdapter
}

///|
pub impl IsPagerAdapter for PagerAdapter with fn as_pager_adapter(self) {
  self
}

///|
pub extend PagerAdapter with IsPagerAdapter::{as_pager_adapter}
