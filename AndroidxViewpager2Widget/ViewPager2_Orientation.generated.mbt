///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.Orientation>
/// java: androidx.viewpager2.widget.ViewPager2$Orientation
pub struct ViewPager2_Orientation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager2_Orientation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_Orientation with fn from_jobject(
  obj,
) {
  ViewPager2_Orientation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_Orientation with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/ViewPager2$Orientation")
}

///|
pub impl Eq for ViewPager2_Orientation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager2_Orientation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager2_Orientation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager2_Orientation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager2_Orientation with Eq::{equal, not_equal}

///|
pub extend ViewPager2_Orientation with Hash::{hash_combine, hash}

///|
pub extend ViewPager2_Orientation with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager2_Orientation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager2_Orientation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager2_Orientation with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager2_Orientation {
  fn as_view_pager2_orientation(Self) -> ViewPager2_Orientation
}

///|
pub impl IsViewPager2_Orientation for ViewPager2_Orientation with fn as_view_pager2_orientation(
  self,
) {
  self
}

///|
pub extend ViewPager2_Orientation with IsViewPager2_Orientation::{
  as_view_pager2_orientation,
}

///|
pub impl @JavaLang.IsObject for ViewPager2_Orientation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPager2_Orientation with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewPager2_Orientation with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewPager2_Orientation with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPager2_Orientation::cast(
  obj : T,
) -> ViewPager2_Orientation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.widget.ViewPager2$Orientation.annotationType`.
pub fn ViewPager2_Orientation::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewPager2_Orientation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/viewpager2/widget/ViewPager2$Orientation"],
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
  ViewPager2_Orientation::from_jobject(__proxy)
}
