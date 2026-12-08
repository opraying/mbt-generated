///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OffscreenPageLimit>
/// java: androidx.viewpager2.widget.ViewPager2$OffscreenPageLimit
pub struct ViewPager2_OffscreenPageLimit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OffscreenPageLimit with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OffscreenPageLimit with fn from_jobject(
  obj,
) {
  ViewPager2_OffscreenPageLimit(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OffscreenPageLimit with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/ViewPager2$OffscreenPageLimit")
}

///|
pub impl Eq for ViewPager2_OffscreenPageLimit with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager2_OffscreenPageLimit with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager2_OffscreenPageLimit with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager2_OffscreenPageLimit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager2_OffscreenPageLimit with Eq::{equal, not_equal}

///|
pub extend ViewPager2_OffscreenPageLimit with Hash::{hash_combine, hash}

///|
pub extend ViewPager2_OffscreenPageLimit with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager2_OffscreenPageLimit with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager2_OffscreenPageLimit",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager2_OffscreenPageLimit with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager2_OffscreenPageLimit {
  fn as_view_pager2_offscreen_page_limit(Self) -> ViewPager2_OffscreenPageLimit
}

///|
pub impl IsViewPager2_OffscreenPageLimit for ViewPager2_OffscreenPageLimit with fn as_view_pager2_offscreen_page_limit(
  self,
) {
  self
}

///|
pub extend ViewPager2_OffscreenPageLimit with IsViewPager2_OffscreenPageLimit::{
  as_view_pager2_offscreen_page_limit,
}

///|
pub impl @JavaLang.IsObject for ViewPager2_OffscreenPageLimit with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPager2_OffscreenPageLimit with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewPager2_OffscreenPageLimit with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewPager2_OffscreenPageLimit with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPager2_OffscreenPageLimit::cast(
  obj : T,
) -> ViewPager2_OffscreenPageLimit? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.widget.ViewPager2$OffscreenPageLimit.annotationType`.
pub fn ViewPager2_OffscreenPageLimit::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewPager2_OffscreenPageLimit raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/viewpager2/widget/ViewPager2$OffscreenPageLimit"],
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
  ViewPager2_OffscreenPageLimit::from_jobject(__proxy)
}
