///|
/// A DrawFilter subclass can be installed in a Canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/DrawFilter>
/// java: android.graphics.DrawFilter
pub struct DrawFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawFilter with fn from_jobject(obj) {
  DrawFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawFilter with fn static_class_name() {
  Some(b"android/graphics/DrawFilter")
}

///|
pub impl Eq for DrawFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawFilter with Eq::{equal, not_equal}

///|
pub extend DrawFilter with Hash::{hash_combine, hash}

///|
pub extend DrawFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawFilter with fn to_repr(self) {
  @debug.Repr::opaque_("DrawFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DrawFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawFilter {
  fn as_draw_filter(Self) -> DrawFilter
}

///|
pub impl IsDrawFilter for DrawFilter with fn as_draw_filter(self) {
  self
}

///|
pub extend DrawFilter with IsDrawFilter::{as_draw_filter}

///|
pub impl @JavaLang.IsObject for DrawFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawFilter with @JavaLang.IsObject::{as_object}

///|
let m_draw_filter__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/DrawFilter", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/DrawFilter#finalize()>
pub fn DrawFilter::finalize(
  self : DrawFilter,
) -> Unit raise @JniRuntime.JniError {
  m_draw_filter__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_draw_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/DrawFilter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/DrawFilter#DrawFilter()>
pub fn DrawFilter::new() -> DrawFilter {
  let made = m_draw_filter__new.invoke_new_0()
  match made {
    Some(obj) => DrawFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DrawFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawFilter::cast(obj : T) -> DrawFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
