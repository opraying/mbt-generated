///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable.ProgressDrawableSize>
/// java: androidx.swiperefreshlayout.widget.CircularProgressDrawable$ProgressDrawableSize
pub struct CircularProgressDrawable_ProgressDrawableSize(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable_ProgressDrawableSize with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable_ProgressDrawableSize with fn from_jobject(
  obj,
) {
  CircularProgressDrawable_ProgressDrawableSize(obj)
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable_ProgressDrawableSize with fn static_class_name() {
  Some(
    b"androidx/swiperefreshlayout/widget/CircularProgressDrawable$ProgressDrawableSize",
  )
}

///|
pub impl Eq for CircularProgressDrawable_ProgressDrawableSize with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CircularProgressDrawable_ProgressDrawableSize with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CircularProgressDrawable_ProgressDrawableSize with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with Eq::{
  equal,
  not_equal,
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CircularProgressDrawable_ProgressDrawableSize with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CircularProgressDrawable_ProgressDrawableSize",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCircularProgressDrawable_ProgressDrawableSize {
  fn as_circular_progress_drawable_progress_drawable_size(Self) -> CircularProgressDrawable_ProgressDrawableSize
}

///|
pub impl IsCircularProgressDrawable_ProgressDrawableSize for CircularProgressDrawable_ProgressDrawableSize with fn as_circular_progress_drawable_progress_drawable_size(
  self,
) {
  self
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with IsCircularProgressDrawable_ProgressDrawableSize::{
  as_circular_progress_drawable_progress_drawable_size,
}

///|
pub impl @JavaLang.IsObject for CircularProgressDrawable_ProgressDrawableSize with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CircularProgressDrawable_ProgressDrawableSize with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CircularProgressDrawable_ProgressDrawableSize with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CircularProgressDrawable_ProgressDrawableSize::cast(
  obj : T,
) -> CircularProgressDrawable_ProgressDrawableSize? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.swiperefreshlayout.widget.CircularProgressDrawable$ProgressDrawableSize.annotationType`.
pub fn CircularProgressDrawable_ProgressDrawableSize::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CircularProgressDrawable_ProgressDrawableSize raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/swiperefreshlayout/widget/CircularProgressDrawable$ProgressDrawableSize",
    ],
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
  CircularProgressDrawable_ProgressDrawableSize::from_jobject(__proxy)
}
