///|
/// MaskFilter is the base class for object that perform transformations on an alpha-channel mask before drawing it.
/// Docs: <https://developer.android.com/reference/android/graphics/MaskFilter>
/// java: android.graphics.MaskFilter
pub struct MaskFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaskFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaskFilter with fn from_jobject(obj) {
  MaskFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaskFilter with fn static_class_name() {
  Some(b"android/graphics/MaskFilter")
}

///|
pub impl Eq for MaskFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaskFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaskFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaskFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaskFilter with Eq::{equal, not_equal}

///|
pub extend MaskFilter with Hash::{hash_combine, hash}

///|
pub extend MaskFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for MaskFilter with fn to_repr(self) {
  @debug.Repr::opaque_("MaskFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MaskFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaskFilter {
  fn as_mask_filter(Self) -> MaskFilter
}

///|
pub impl IsMaskFilter for MaskFilter with fn as_mask_filter(self) {
  self
}

///|
pub extend MaskFilter with IsMaskFilter::{as_mask_filter}

///|
pub impl @JavaLang.IsObject for MaskFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaskFilter with @JavaLang.IsObject::{as_object}

///|
let m_mask_filter__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MaskFilter", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MaskFilter#finalize()>
pub fn MaskFilter::finalize(
  self : MaskFilter,
) -> Unit raise @JniRuntime.JniError {
  m_mask_filter__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_mask_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MaskFilter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MaskFilter#MaskFilter()>
pub fn MaskFilter::new() -> MaskFilter {
  let made = m_mask_filter__new.invoke_new_0()
  match made {
    Some(obj) => MaskFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaskFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MaskFilter::cast(obj : T) -> MaskFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
