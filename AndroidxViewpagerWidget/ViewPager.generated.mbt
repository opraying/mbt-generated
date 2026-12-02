/// java: androidx.viewpager.widget.ViewPager
/// shell: name only
pub struct ViewPager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewPager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewPager with from_jobject(obj) {
  ViewPager(obj)
}

pub impl @JniRuntime.JavaObject for ViewPager with static_class_name() {
  Some(b"androidx/viewpager/widget/ViewPager")
}

pub impl Eq for ViewPager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewPager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewPager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewPager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewPager with Eq::{equal, not_equal}

pub extend ViewPager with Hash::{hash_combine, hash}

pub extend ViewPager with Show::{output, to_string}

pub impl @debug.Debug for ViewPager with to_repr(self) {
  @debug.Repr::opaque_("ViewPager", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewPager with @debug.Debug::{to_repr}

pub(open) trait IsViewPager {
  as_view_pager(Self) -> ViewPager
}

pub impl IsViewPager for ViewPager with as_view_pager(self) {
  self
}

pub extend ViewPager with IsViewPager::{as_view_pager}

