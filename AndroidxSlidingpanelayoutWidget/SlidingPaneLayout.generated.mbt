///|
/// java: androidx.slidingpanelayout.widget.SlidingPaneLayout
/// shell: name only
pub struct SlidingPaneLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SlidingPaneLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SlidingPaneLayout with fn from_jobject(obj) {
  SlidingPaneLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for SlidingPaneLayout with fn static_class_name() {
  Some(b"androidx/slidingpanelayout/widget/SlidingPaneLayout")
}

///|
pub impl Eq for SlidingPaneLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SlidingPaneLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SlidingPaneLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SlidingPaneLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SlidingPaneLayout with Eq::{equal, not_equal}

///|
pub extend SlidingPaneLayout with Hash::{hash_combine, hash}

///|
pub extend SlidingPaneLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for SlidingPaneLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SlidingPaneLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SlidingPaneLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsSlidingPaneLayout {
  fn as_sliding_pane_layout(Self) -> SlidingPaneLayout
}

///|
pub impl IsSlidingPaneLayout for SlidingPaneLayout with fn as_sliding_pane_layout(
  self,
) {
  self
}

///|
pub extend SlidingPaneLayout with IsSlidingPaneLayout::{as_sliding_pane_layout}
