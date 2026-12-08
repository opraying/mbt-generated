///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/SystemFonts>
/// java: android.graphics.fonts.SystemFonts
pub struct SystemFonts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SystemFonts with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SystemFonts with fn from_jobject(obj) {
  SystemFonts(obj)
}

///|
pub impl @JniRuntime.JavaObject for SystemFonts with fn static_class_name() {
  Some(b"android/graphics/fonts/SystemFonts")
}

///|
pub impl Eq for SystemFonts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SystemFonts with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SystemFonts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SystemFonts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SystemFonts with Eq::{equal, not_equal}

///|
pub extend SystemFonts with Hash::{hash_combine, hash}

///|
pub extend SystemFonts with Show::{output, to_string}

///|
pub impl @debug.Debug for SystemFonts with fn to_repr(self) {
  @debug.Repr::opaque_("SystemFonts", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SystemFonts with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystemFonts {
  fn as_system_fonts(Self) -> SystemFonts
}

///|
pub impl IsSystemFonts for SystemFonts with fn as_system_fonts(self) {
  self
}

///|
pub extend SystemFonts with IsSystemFonts::{as_system_fonts}

///|
pub impl @JavaLang.IsObject for SystemFonts with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemFonts with @JavaLang.IsObject::{as_object}

///|
let m_system_fonts__available_fonts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/SystemFonts", b"getAvailableFonts", b"()Ljava/util/Set;",
  true,
)

///|
/// signature: ()Ljava/util/Set<Landroid/graphics/fonts/Font;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/SystemFonts#getAvailableFonts()>
pub fn SystemFonts::available_fonts() -> @JavaUtil.Set[Font] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_system_fonts__available_fonts.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn SystemFonts::available_fonts_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemFonts::cast(obj : T) -> SystemFonts? {
  @JniRuntime.cast(obj.as_jobject())
}
