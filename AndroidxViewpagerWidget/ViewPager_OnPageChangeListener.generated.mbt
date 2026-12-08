///|
/// java: androidx.viewpager.widget.ViewPager$OnPageChangeListener
/// shell: name only
pub struct ViewPager_OnPageChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager_OnPageChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager_OnPageChangeListener with fn from_jobject(
  obj,
) {
  ViewPager_OnPageChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager_OnPageChangeListener with fn static_class_name() {
  Some(b"androidx/viewpager/widget/ViewPager$OnPageChangeListener")
}

///|
pub impl Eq for ViewPager_OnPageChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager_OnPageChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager_OnPageChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager_OnPageChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager_OnPageChangeListener with Eq::{equal, not_equal}

///|
pub extend ViewPager_OnPageChangeListener with Hash::{hash_combine, hash}

///|
pub extend ViewPager_OnPageChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager_OnPageChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager_OnPageChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager_OnPageChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager_OnPageChangeListener {
  fn as_view_pager_on_page_change_listener(Self) -> ViewPager_OnPageChangeListener
}

///|
pub impl IsViewPager_OnPageChangeListener for ViewPager_OnPageChangeListener with fn as_view_pager_on_page_change_listener(
  self,
) {
  self
}

///|
pub extend ViewPager_OnPageChangeListener with IsViewPager_OnPageChangeListener::{
  as_view_pager_on_page_change_listener,
}
