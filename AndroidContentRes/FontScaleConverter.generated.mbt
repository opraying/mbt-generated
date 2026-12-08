///|
/// A converter for non-linear font scaling.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/FontScaleConverter>
/// java: android.content.res.FontScaleConverter
pub struct FontScaleConverter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontScaleConverter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontScaleConverter with fn from_jobject(obj) {
  FontScaleConverter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontScaleConverter with fn static_class_name() {
  Some(b"android/content/res/FontScaleConverter")
}

///|
pub impl Eq for FontScaleConverter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontScaleConverter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontScaleConverter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontScaleConverter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontScaleConverter with Eq::{equal, not_equal}

///|
pub extend FontScaleConverter with Hash::{hash_combine, hash}

///|
pub extend FontScaleConverter with Show::{output, to_string}

///|
pub impl @debug.Debug for FontScaleConverter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontScaleConverter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontScaleConverter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontScaleConverter {
  fn as_font_scale_converter(Self) -> FontScaleConverter
}

///|
pub impl IsFontScaleConverter for FontScaleConverter with fn as_font_scale_converter(
  self,
) {
  self
}

///|
pub extend FontScaleConverter with IsFontScaleConverter::{
  as_font_scale_converter,
}

///|
pub impl @JavaLang.IsObject for FontScaleConverter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontScaleConverter with @JavaLang.IsObject::{as_object}

///|
let m_font_scale_converter__convert_dp_to_sp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/FontScaleConverter", b"convertDpToSp", b"(F)F", false,
)

///|
/// Converts a dimension in "dp" back to "sp".
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/FontScaleConverter#convertDpToSp(float)>
pub fn FontScaleConverter::convert_dp_to_sp(
  self : FontScaleConverter,
  dp : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_font_scale_converter__convert_dp_to_sp.borrow_args(1)
  args.set_f32(0, dp)
  let value = m_font_scale_converter__convert_dp_to_sp.invoke_f32(self.0, args)
  m_font_scale_converter__convert_dp_to_sp.release_args()
  value
}

///|
pub fn FontScaleConverter::convert_dp_to_sp_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_font_scale_converter__convert_sp_to_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/FontScaleConverter", b"convertSpToDp", b"(F)F", false,
)

///|
/// Converts a dimension in "sp" to "dp".
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/FontScaleConverter#convertSpToDp(float)>
pub fn FontScaleConverter::convert_sp_to_dp(
  self : FontScaleConverter,
  sp : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_font_scale_converter__convert_sp_to_dp.borrow_args(1)
  args.set_f32(0, sp)
  let value = m_font_scale_converter__convert_sp_to_dp.invoke_f32(self.0, args)
  m_font_scale_converter__convert_sp_to_dp.release_args()
  value
}

///|
pub fn FontScaleConverter::convert_sp_to_dp_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_font_scale_converter__for_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/FontScaleConverter", b"forScale", b"(F)Landroid/content/res/FontScaleConverter;",
  true,
)

///|
/// Finds a matching FontScaleConverter for the given fontScale factor.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/FontScaleConverter#forScale(float)>
pub fn FontScaleConverter::for_scale(
  font_scale : Float,
) -> FontScaleConverter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_font_scale_converter__for_scale.borrow_args(1)
  args.set_f32(0, font_scale)
  let value = m_font_scale_converter__for_scale.invoke_static_obj(args)
  m_font_scale_converter__for_scale.release_args()
  match value {
    None => None
    Some(obj) => Some(FontScaleConverter::from_jobject(obj))
  }
}

///|
pub fn FontScaleConverter::for_scale_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_font_scale_converter__is_non_linear_font_scaling_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/FontScaleConverter", b"isNonLinearFontScalingActive", b"(F)Z",
  true,
)

///|
/// Returns true if non-linear font scaling curves would be in effect for the given scale, false if the scaling would follow a linear curve or for no scaling.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/FontScaleConverter#isNonLinearFontScalingActive(float)>
pub fn FontScaleConverter::is_non_linear_font_scaling_active(
  font_scale : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_font_scale_converter__is_non_linear_font_scaling_active.borrow_args(
    1,
  )
  args.set_f32(0, font_scale)
  let value = m_font_scale_converter__is_non_linear_font_scaling_active.invoke_static_bool(
    args,
  )
  m_font_scale_converter__is_non_linear_font_scaling_active.release_args()
  value
}

///|
pub fn FontScaleConverter::is_non_linear_font_scaling_active_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] FontScaleConverter::cast(
  obj : T,
) -> FontScaleConverter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.res.FontScaleConverter`.
pub fn FontScaleConverter::implement(
  convert_sp_to_dp? : (Float) -> Float raise?,
  convert_dp_to_sp? : (Float) -> Float raise?,
) -> FontScaleConverter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/res/FontScaleConverter"],
    (__sig, __args) => {
      if __sig == "convertSpToDp(F)F" && __args.length() >= 1 {
        match convert_sp_to_dp {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            Some(@JniRuntime.box_float(__cb(__a0)))
          }
        }
      } else if __sig == "convertDpToSp(F)F" && __args.length() >= 1 {
        match convert_dp_to_sp {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            Some(@JniRuntime.box_float(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  FontScaleConverter::from_jobject(__proxy)
}
