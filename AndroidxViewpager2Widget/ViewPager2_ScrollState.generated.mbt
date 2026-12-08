///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.ScrollState>
/// java: androidx.viewpager2.widget.ViewPager2$ScrollState
pub struct ViewPager2_ScrollState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager2_ScrollState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_ScrollState with fn from_jobject(
  obj,
) {
  ViewPager2_ScrollState(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_ScrollState with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/ViewPager2$ScrollState")
}

///|
pub impl Eq for ViewPager2_ScrollState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager2_ScrollState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager2_ScrollState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager2_ScrollState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager2_ScrollState with Eq::{equal, not_equal}

///|
pub extend ViewPager2_ScrollState with Hash::{hash_combine, hash}

///|
pub extend ViewPager2_ScrollState with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager2_ScrollState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager2_ScrollState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager2_ScrollState with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager2_ScrollState {
  fn as_view_pager2_scroll_state(Self) -> ViewPager2_ScrollState
}

///|
pub impl IsViewPager2_ScrollState for ViewPager2_ScrollState with fn as_view_pager2_scroll_state(
  self,
) {
  self
}

///|
pub extend ViewPager2_ScrollState with IsViewPager2_ScrollState::{
  as_view_pager2_scroll_state,
}

///|
pub impl @JavaLang.IsObject for ViewPager2_ScrollState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPager2_ScrollState with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewPager2_ScrollState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewPager2_ScrollState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPager2_ScrollState::cast(
  obj : T,
) -> ViewPager2_ScrollState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.widget.ViewPager2$ScrollState.annotationType`.
pub fn ViewPager2_ScrollState::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewPager2_ScrollState raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/viewpager2/widget/ViewPager2$ScrollState"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ViewPager2_ScrollState::from_jobject(__proxy)
}
