///|
/// Docs: <https://developer.android.com/reference/android/graphics/EmbossMaskFilter>
/// java: android.graphics.EmbossMaskFilter
pub struct EmbossMaskFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EmbossMaskFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EmbossMaskFilter with fn from_jobject(obj) {
  EmbossMaskFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for EmbossMaskFilter with fn static_class_name() {
  Some(b"android/graphics/EmbossMaskFilter")
}

///|
pub impl Eq for EmbossMaskFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EmbossMaskFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EmbossMaskFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EmbossMaskFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EmbossMaskFilter with Eq::{equal, not_equal}

///|
pub extend EmbossMaskFilter with Hash::{hash_combine, hash}

///|
pub extend EmbossMaskFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for EmbossMaskFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EmbossMaskFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EmbossMaskFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsEmbossMaskFilter {
  fn as_emboss_mask_filter(Self) -> EmbossMaskFilter
}

///|
pub impl IsEmbossMaskFilter for EmbossMaskFilter with fn as_emboss_mask_filter(
  self,
) {
  self
}

///|
pub extend EmbossMaskFilter with IsEmbossMaskFilter::{as_emboss_mask_filter}

///|
pub impl IsMaskFilter for EmbossMaskFilter with fn as_mask_filter(self) {
  MaskFilter::from_jobject(self.0)
}

///|
pub extend EmbossMaskFilter with IsMaskFilter::{as_mask_filter}

///|
pub impl @JavaLang.IsObject for EmbossMaskFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EmbossMaskFilter with @JavaLang.IsObject::{as_object}

///|
let m_emboss_mask_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/EmbossMaskFilter", b"<init>", b"([FFFF)V", false,
)

///|
/// Create an emboss maskfilter
/// Docs: <https://developer.android.com/reference/android/graphics/EmbossMaskFilter#EmbossMaskFilter(float[],%20float,%20float,%20float)>
pub fn EmbossMaskFilter::new(
  direction : @JniRuntime.JFloatArray,
  ambient : Float,
  specular : Float,
  blur_radius : Float,
) -> EmbossMaskFilter {
  let args = m_emboss_mask_filter__new.borrow_args(4)
  let held0 = direction.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, ambient)
  args.set_f32(2, specular)
  args.set_f32(3, blur_radius)
  let made = m_emboss_mask_filter__new.invoke_new(args)
  m_emboss_mask_filter__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => EmbossMaskFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EmbossMaskFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EmbossMaskFilter::cast(
  obj : T,
) -> EmbossMaskFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MaskFilter#finalize()>
pub fn EmbossMaskFilter::finalize(
  self : EmbossMaskFilter,
) -> Unit raise @JniRuntime.JniError {
  self.as_mask_filter().finalize()
}
