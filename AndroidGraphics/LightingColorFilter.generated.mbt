///|
/// A color filter that can be used to simulate simple lighting effects.
/// Docs: <https://developer.android.com/reference/android/graphics/LightingColorFilter>
/// java: android.graphics.LightingColorFilter
pub struct LightingColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LightingColorFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LightingColorFilter with fn from_jobject(
  obj,
) {
  LightingColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LightingColorFilter with fn static_class_name() {
  Some(b"android/graphics/LightingColorFilter")
}

///|
pub impl Eq for LightingColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LightingColorFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LightingColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LightingColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LightingColorFilter with Eq::{equal, not_equal}

///|
pub extend LightingColorFilter with Hash::{hash_combine, hash}

///|
pub extend LightingColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for LightingColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LightingColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LightingColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLightingColorFilter {
  fn as_lighting_color_filter(Self) -> LightingColorFilter
}

///|
pub impl IsLightingColorFilter for LightingColorFilter with fn as_lighting_color_filter(
  self,
) {
  self
}

///|
pub extend LightingColorFilter with IsLightingColorFilter::{
  as_lighting_color_filter,
}

///|
pub impl IsColorFilter for LightingColorFilter with fn as_color_filter(self) {
  ColorFilter::from_jobject(self.0)
}

///|
pub extend LightingColorFilter with IsColorFilter::{as_color_filter}

///|
pub impl @JavaLang.IsObject for LightingColorFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LightingColorFilter with @JavaLang.IsObject::{as_object}

///|
let m_lighting_color_filter__color_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LightingColorFilter", b"getColorAdd", b"()I", false,
)

///|
/// Returns the RGB color that will be added to the source color when the color filter is applied.
/// Docs: <https://developer.android.com/reference/android/graphics/LightingColorFilter#getColorAdd()>
pub fn LightingColorFilter::color_add(self : LightingColorFilter) -> Int32 {
  let value = m_lighting_color_filter__color_add.invoke_i32_0(self.0)
  value
}

///|
let m_lighting_color_filter__color_multiply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LightingColorFilter", b"getColorMultiply", b"()I", false,
)

///|
/// Returns the RGB color used to multiply the source color when the color filter is applied.
/// Docs: <https://developer.android.com/reference/android/graphics/LightingColorFilter#getColorMultiply()>
pub fn LightingColorFilter::color_multiply(self : LightingColorFilter) -> Int32 {
  let value = m_lighting_color_filter__color_multiply.invoke_i32_0(self.0)
  value
}

///|
let m_lighting_color_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/LightingColorFilter", b"<init>", b"(II)V", false,
)

///|
/// Create a colorfilter that multiplies the RGB channels by one color, and then adds a second color.
/// Docs: <https://developer.android.com/reference/android/graphics/LightingColorFilter#LightingColorFilter(int,%20int)>
pub fn LightingColorFilter::new(
  mul : Int32,
  add : Int32,
) -> LightingColorFilter {
  let args = m_lighting_color_filter__new.borrow_args(2)
  args.set_i32(0, mul)
  args.set_i32(1, add)
  let made = m_lighting_color_filter__new.invoke_new(args)
  m_lighting_color_filter__new.release_args()
  match made {
    Some(obj) => LightingColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LightingColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LightingColorFilter::cast(
  obj : T,
) -> LightingColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
