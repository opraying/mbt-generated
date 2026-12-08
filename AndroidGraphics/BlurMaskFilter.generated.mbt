///|
/// This takes a mask, and blurs its edge by the specified radius.
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter>
/// java: android.graphics.BlurMaskFilter
pub struct BlurMaskFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter with fn from_jobject(obj) {
  BlurMaskFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter with fn static_class_name() {
  Some(b"android/graphics/BlurMaskFilter")
}

///|
pub impl Eq for BlurMaskFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlurMaskFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlurMaskFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlurMaskFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlurMaskFilter with Eq::{equal, not_equal}

///|
pub extend BlurMaskFilter with Hash::{hash_combine, hash}

///|
pub extend BlurMaskFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for BlurMaskFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlurMaskFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlurMaskFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlurMaskFilter {
  fn as_blur_mask_filter(Self) -> BlurMaskFilter
}

///|
pub impl IsBlurMaskFilter for BlurMaskFilter with fn as_blur_mask_filter(self) {
  self
}

///|
pub extend BlurMaskFilter with IsBlurMaskFilter::{as_blur_mask_filter}

///|
pub impl IsMaskFilter for BlurMaskFilter with fn as_mask_filter(self) {
  MaskFilter::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter with IsMaskFilter::{as_mask_filter}

///|
pub impl @JavaLang.IsObject for BlurMaskFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter with @JavaLang.IsObject::{as_object}

///|
let m_blur_mask_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlurMaskFilter", b"<init>", b"(FLandroid/graphics/BlurMaskFilter$Blur;)V",
  false,
)

///|
/// Create a blur maskfilter.
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter#BlurMaskFilter(float,%20android.graphics.BlurMaskFilter.Blur)>
pub fn[T : IsBlurMaskFilter_Blur] BlurMaskFilter::new(
  radius : Float,
  style : T,
) -> BlurMaskFilter {
  let args = m_blur_mask_filter__new.borrow_args(2)
  args.set_f32(0, radius)
  let held1 = style.as_blur_mask_filter_blur().as_jobject()
  args.set_obj(1, held1)
  let made = m_blur_mask_filter__new.invoke_new(args)
  m_blur_mask_filter__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BlurMaskFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BlurMaskFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BlurMaskFilter::cast(
  obj : T,
) -> BlurMaskFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MaskFilter#finalize()>
pub fn BlurMaskFilter::finalize(
  self : BlurMaskFilter,
) -> Unit raise @JniRuntime.JniError {
  self.as_mask_filter().finalize()
}
