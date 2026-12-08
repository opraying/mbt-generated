///|
/// A color filter can be used with a `Paint` to modify the color of each pixel drawn with that paint.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorFilter>
/// java: android.graphics.ColorFilter
pub struct ColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorFilter with fn from_jobject(obj) {
  ColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorFilter with fn static_class_name() {
  Some(b"android/graphics/ColorFilter")
}

///|
pub impl Eq for ColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorFilter with Eq::{equal, not_equal}

///|
pub extend ColorFilter with Hash::{hash_combine, hash}

///|
pub extend ColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_("ColorFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorFilter {
  fn as_color_filter(Self) -> ColorFilter
}

///|
pub impl IsColorFilter for ColorFilter with fn as_color_filter(self) {
  self
}

///|
pub extend ColorFilter with IsColorFilter::{as_color_filter}

///|
pub impl @JavaLang.IsObject for ColorFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorFilter with @JavaLang.IsObject::{as_object}

///|
let m_color_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorFilter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorFilter#ColorFilter()>
pub fn ColorFilter::new() -> ColorFilter {
  let made = m_color_filter__new.invoke_new_0()
  match made {
    Some(obj) => ColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorFilter::cast(obj : T) -> ColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
