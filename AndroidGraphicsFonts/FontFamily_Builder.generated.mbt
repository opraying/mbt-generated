///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily.Builder>
/// java: android.graphics.fonts.FontFamily$Builder
pub struct FontFamily_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontFamily_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontFamily_Builder with fn from_jobject(obj) {
  FontFamily_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontFamily_Builder with fn static_class_name() {
  Some(b"android/graphics/fonts/FontFamily$Builder")
}

///|
pub impl Eq for FontFamily_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontFamily_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontFamily_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontFamily_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontFamily_Builder with Eq::{equal, not_equal}

///|
pub extend FontFamily_Builder with Hash::{hash_combine, hash}

///|
pub extend FontFamily_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for FontFamily_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontFamily_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontFamily_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontFamily_Builder {
  fn as_font_family_builder(Self) -> FontFamily_Builder
}

///|
pub impl IsFontFamily_Builder for FontFamily_Builder with fn as_font_family_builder(
  self,
) {
  self
}

///|
pub extend FontFamily_Builder with IsFontFamily_Builder::{
  as_font_family_builder,
}

///|
pub impl @JavaLang.IsObject for FontFamily_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontFamily_Builder with @JavaLang.IsObject::{as_object}

///|
let m_font_family_builder__add_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily$Builder", b"addFont", b"(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/FontFamily$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily.Builder#addFont(android.graphics.fonts.Font)>
pub fn[T : IsFont] FontFamily_Builder::add_font(
  self : FontFamily_Builder,
  font : T,
) -> FontFamily_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_family_builder__add_font.invoke_obj_obj(
    self.0,
    font.as_font().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FontFamily_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FontFamily_Builder::from_jobject(obj)
  }
}

///|
pub fn FontFamily_Builder::add_font_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_family_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily$Builder", b"build", b"()Landroid/graphics/fonts/FontFamily;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily.Builder#build()>
pub fn FontFamily_Builder::build(
  self : FontFamily_Builder,
) -> FontFamily raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_family_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FontFamily::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FontFamily::from_jobject(obj)
  }
}

///|
pub fn FontFamily_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_family_builder__build_variable_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily$Builder", b"buildVariableFamily", b"()Landroid/graphics/fonts/FontFamily;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily.Builder#buildVariableFamily()>
pub fn FontFamily_Builder::build_variable_family(
  self : FontFamily_Builder,
) -> FontFamily? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_font_family_builder__build_variable_family.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FontFamily::from_jobject(obj))
  }
}

///|
pub fn FontFamily_Builder::build_variable_family_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_font_family_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily$Builder", b"<init>", b"(Landroid/graphics/fonts/Font;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily.Builder#Builder(android.graphics.fonts.Font)>
pub fn[T : IsFont] FontFamily_Builder::new(
  font : T,
) -> FontFamily_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_font_family_builder__new.invoke_new_obj(
    font.as_font().as_jobject(),
  )
  match made {
    Some(obj) => FontFamily_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontFamily_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FontFamily_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] FontFamily_Builder::cast(
  obj : T,
) -> FontFamily_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
