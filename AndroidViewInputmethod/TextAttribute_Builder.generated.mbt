///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute.Builder>
/// java: android.view.inputmethod.TextAttribute$Builder
pub struct TextAttribute_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextAttribute_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextAttribute_Builder with fn from_jobject(
  obj,
) {
  TextAttribute_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextAttribute_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/TextAttribute$Builder")
}

///|
pub impl Eq for TextAttribute_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextAttribute_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextAttribute_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextAttribute_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextAttribute_Builder with Eq::{equal, not_equal}

///|
pub extend TextAttribute_Builder with Hash::{hash_combine, hash}

///|
pub extend TextAttribute_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TextAttribute_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextAttribute_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextAttribute_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextAttribute_Builder {
  fn as_text_attribute_builder(Self) -> TextAttribute_Builder
}

///|
pub impl IsTextAttribute_Builder for TextAttribute_Builder with fn as_text_attribute_builder(
  self,
) {
  self
}

///|
pub extend TextAttribute_Builder with IsTextAttribute_Builder::{
  as_text_attribute_builder,
}

///|
pub impl @JavaLang.IsObject for TextAttribute_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextAttribute_Builder with @JavaLang.IsObject::{as_object}

///|
let m_text_attribute_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute$Builder", b"build", b"()Landroid/view/inputmethod/TextAttribute;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute.Builder#build()>
pub fn TextAttribute_Builder::build(
  self : TextAttribute_Builder,
) -> TextAttribute raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAttribute::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAttribute::from_jobject(obj)
  }
}

///|
pub fn TextAttribute_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute.Builder#Builder()>
pub fn TextAttribute_Builder::new() -> TextAttribute_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_text_attribute_builder__new.invoke_new_0()
  match made {
    Some(obj) => TextAttribute_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAttribute_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextAttribute_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute$Builder", b"setExtras", b"(Landroid/os/PersistableBundle;)Landroid/view/inputmethod/TextAttribute$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute.Builder#setExtras(android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] TextAttribute_Builder::set_extras(
  self : TextAttribute_Builder,
  extras : T,
) -> TextAttribute_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_persistable_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAttribute_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAttribute_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAttribute_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute_builder__set_text_conversion_suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute$Builder", b"setTextConversionSuggestions",
  b"(Ljava/util/List;)Landroid/view/inputmethod/TextAttribute$Builder;", false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/view/inputmethod/TextAttribute$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute.Builder#setTextConversionSuggestions(java.util.List)>
pub fn[T : @JavaUtil.IsList] TextAttribute_Builder::set_text_conversion_suggestions(
  self : TextAttribute_Builder,
  text_conversion_suggestions : T,
) -> TextAttribute_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute_builder__set_text_conversion_suggestions.invoke_obj_obj(
    self.0,
    text_conversion_suggestions.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAttribute_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAttribute_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAttribute_Builder::set_text_conversion_suggestions_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextAttribute_Builder::cast(
  obj : T,
) -> TextAttribute_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
