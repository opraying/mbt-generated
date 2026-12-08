///|
/// A color filter that can be used to tint the source pixels using a single color and a specific `BlendMode`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter>
/// java: android.graphics.BlendModeColorFilter
pub struct BlendModeColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilter with fn from_jobject(
  obj,
) {
  BlendModeColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilter with fn static_class_name() {
  Some(b"android/graphics/BlendModeColorFilter")
}

///|
pub impl Eq for BlendModeColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlendModeColorFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlendModeColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlendModeColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlendModeColorFilter with Eq::{equal, not_equal}

///|
pub extend BlendModeColorFilter with Hash::{hash_combine, hash}

///|
pub extend BlendModeColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for BlendModeColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlendModeColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlendModeColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlendModeColorFilter {
  fn as_blend_mode_color_filter(Self) -> BlendModeColorFilter
}

///|
pub impl IsBlendModeColorFilter for BlendModeColorFilter with fn as_blend_mode_color_filter(
  self,
) {
  self
}

///|
pub extend BlendModeColorFilter with IsBlendModeColorFilter::{
  as_blend_mode_color_filter,
}

///|
pub impl IsColorFilter for BlendModeColorFilter with fn as_color_filter(self) {
  ColorFilter::from_jobject(self.0)
}

///|
pub extend BlendModeColorFilter with IsColorFilter::{as_color_filter}

///|
pub impl @JavaLang.IsObject for BlendModeColorFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlendModeColorFilter with @JavaLang.IsObject::{as_object}

///|
let m_blend_mode_color_filter__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendModeColorFilter", b"getColor", b"()I", false,
)

///|
/// Returns the ARGB color used to tint the source pixels when this filter is applied.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter#getColor()>
pub fn BlendModeColorFilter::color(
  self : BlendModeColorFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_blend_mode_color_filter__color.invoke_i32_0(self.0)
  value
}

///|
pub fn BlendModeColorFilter::color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode_color_filter__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendModeColorFilter", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BlendModeColorFilter::equals(
  self : BlendModeColorFilter,
  object : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_blend_mode_color_filter__equals.invoke_bool_obj(
    self.0,
    object.as_object().as_jobject(),
  )
  value
}

///|
pub fn BlendModeColorFilter::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode_color_filter__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendModeColorFilter", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter#hashCode()>
pub fn BlendModeColorFilter::hash_code(
  self : BlendModeColorFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_blend_mode_color_filter__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BlendModeColorFilter::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode_color_filter__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendModeColorFilter", b"getMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Returns the Porter-Duff mode used to composite this color filter's color with the source pixel when this filter is applied.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter#getMode()>
pub fn BlendModeColorFilter::mode(
  self : BlendModeColorFilter,
) -> BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_blend_mode_color_filter__mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BlendMode::from_jobject(obj))
  }
}

///|
pub fn BlendModeColorFilter::mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode_color_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendModeColorFilter", b"<init>", b"(ILandroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendModeColorFilter#BlendModeColorFilter(int,%20android.graphics.BlendMode)>
pub fn[T : IsBlendMode] BlendModeColorFilter::new(
  color : Int32,
  mode : T,
) -> BlendModeColorFilter raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_blend_mode_color_filter__new.borrow_args(2)
  args.set_i32(0, color)
  let held1 = mode.as_blend_mode().as_jobject()
  args.set_obj(1, held1)
  let made = m_blend_mode_color_filter__new.invoke_new(args)
  m_blend_mode_color_filter__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BlendModeColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BlendModeColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BlendModeColorFilter::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] BlendModeColorFilter::cast(
  obj : T,
) -> BlendModeColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
