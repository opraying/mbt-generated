///|
/// A builder class for creating new Typeface instance.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder>
/// java: android.graphics.Typeface$CustomFallbackBuilder
pub struct Typeface_CustomFallbackBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Typeface_CustomFallbackBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Typeface_CustomFallbackBuilder with fn from_jobject(
  obj,
) {
  Typeface_CustomFallbackBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Typeface_CustomFallbackBuilder with fn static_class_name() {
  Some(b"android/graphics/Typeface$CustomFallbackBuilder")
}

///|
pub impl Eq for Typeface_CustomFallbackBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Typeface_CustomFallbackBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Typeface_CustomFallbackBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Typeface_CustomFallbackBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Typeface_CustomFallbackBuilder with Eq::{equal, not_equal}

///|
pub extend Typeface_CustomFallbackBuilder with Hash::{hash_combine, hash}

///|
pub extend Typeface_CustomFallbackBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for Typeface_CustomFallbackBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Typeface_CustomFallbackBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Typeface_CustomFallbackBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeface_CustomFallbackBuilder {
  fn as_typeface_custom_fallback_builder(Self) -> Typeface_CustomFallbackBuilder
}

///|
pub impl IsTypeface_CustomFallbackBuilder for Typeface_CustomFallbackBuilder with fn as_typeface_custom_fallback_builder(
  self,
) {
  self
}

///|
pub extend Typeface_CustomFallbackBuilder with IsTypeface_CustomFallbackBuilder::{
  as_typeface_custom_fallback_builder,
}

///|
pub impl @JavaLang.IsObject for Typeface_CustomFallbackBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Typeface_CustomFallbackBuilder with @JavaLang.IsObject::{as_object}

///|
let m_typeface_custom_fallback_builder__add_custom_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"addCustomFallback", b"(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;",
  false,
)

///|
/// Append a font family to the end of the custom font fallback.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#addCustomFallback(android.graphics.fonts.FontFamily)>
pub fn Typeface_CustomFallbackBuilder::add_custom_fallback(
  self : Typeface_CustomFallbackBuilder,
  family : @JniRuntime.JObject,
) -> Typeface_CustomFallbackBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_typeface_custom_fallback_builder__add_custom_fallback.invoke_obj_obj(
    self.0,
    family.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_CustomFallbackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_CustomFallbackBuilder::from_jobject(obj)
  }
}

///|
pub fn Typeface_CustomFallbackBuilder::add_custom_fallback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typeface_custom_fallback_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"build", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Create the Typeface based on the configured values.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#build()>
pub fn Typeface_CustomFallbackBuilder::build(
  self : Typeface_CustomFallbackBuilder,
) -> Typeface raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_typeface_custom_fallback_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface::from_jobject(obj)
  }
}

///|
pub fn Typeface_CustomFallbackBuilder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typeface_custom_fallback_builder__max_custom_fallback_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"getMaxCustomFallbackCount",
  b"()I", true,
)

///|
/// Returns the maximum capacity of custom fallback families.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#getMaxCustomFallbackCount()>
pub fn Typeface_CustomFallbackBuilder::max_custom_fallback_count() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_typeface_custom_fallback_builder__max_custom_fallback_count.invoke_static_i32_0()
  value
}

///|
pub fn Typeface_CustomFallbackBuilder::max_custom_fallback_count_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typeface_custom_fallback_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"<init>", b"(Landroid/graphics/fonts/FontFamily;)V",
  false,
)

///|
/// Constructs a builder with a font family.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#CustomFallbackBuilder(android.graphics.fonts.FontFamily)>
pub fn Typeface_CustomFallbackBuilder::new(
  family : @JniRuntime.JObject,
) -> Typeface_CustomFallbackBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_typeface_custom_fallback_builder__new.invoke_new_obj(
    family.as_jobject(),
  )
  match made {
    Some(obj) => Typeface_CustomFallbackBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Typeface_CustomFallbackBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Typeface_CustomFallbackBuilder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typeface_custom_fallback_builder__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"setStyle", b"(Landroid/graphics/fonts/FontStyle;)Landroid/graphics/Typeface$CustomFallbackBuilder;",
  false,
)

///|
/// Sets a font style of the Typeface.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#setStyle(android.graphics.fonts.FontStyle)>
pub fn Typeface_CustomFallbackBuilder::set_style(
  self : Typeface_CustomFallbackBuilder,
  style : @JniRuntime.JObject,
) -> Typeface_CustomFallbackBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_typeface_custom_fallback_builder__set_style.invoke_obj_obj(
    self.0,
    style.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_CustomFallbackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_CustomFallbackBuilder::from_jobject(obj)
  }
}

///|
pub fn Typeface_CustomFallbackBuilder::set_style_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typeface_custom_fallback_builder__set_system_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$CustomFallbackBuilder", b"setSystemFallback", b"(Ljava/lang/String;)Landroid/graphics/Typeface$CustomFallbackBuilder;",
  false,
)

///|
/// Sets a system fallback by name.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.CustomFallbackBuilder#setSystemFallback(java.lang.String)>
pub fn Typeface_CustomFallbackBuilder::set_system_fallback(
  self : Typeface_CustomFallbackBuilder,
  family_name : String,
) -> Typeface_CustomFallbackBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_typeface_custom_fallback_builder__set_system_fallback.borrow_args(
    1,
  )
  args.set_string(0, family_name)
  let value = m_typeface_custom_fallback_builder__set_system_fallback.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_typeface_custom_fallback_builder__set_system_fallback.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_CustomFallbackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_CustomFallbackBuilder::from_jobject(obj)
  }
}

///|
pub fn Typeface_CustomFallbackBuilder::set_system_fallback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Typeface_CustomFallbackBuilder::cast(
  obj : T,
) -> Typeface_CustomFallbackBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
