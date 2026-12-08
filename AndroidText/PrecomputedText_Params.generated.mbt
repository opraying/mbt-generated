///|
/// The information required for building `PrecomputedText`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params>
/// java: android.text.PrecomputedText$Params
pub struct PrecomputedText_Params(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params with fn from_jobject(
  obj,
) {
  PrecomputedText_Params(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params with fn static_class_name() {
  Some(b"android/text/PrecomputedText$Params")
}

///|
pub impl Eq for PrecomputedText_Params with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrecomputedText_Params with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrecomputedText_Params with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrecomputedText_Params with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrecomputedText_Params with Eq::{equal, not_equal}

///|
pub extend PrecomputedText_Params with Hash::{hash_combine, hash}

///|
pub extend PrecomputedText_Params with Show::{output, to_string}

///|
pub impl @debug.Debug for PrecomputedText_Params with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrecomputedText_Params",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrecomputedText_Params with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecomputedText_Params {
  fn as_precomputed_text_params(Self) -> PrecomputedText_Params
}

///|
pub impl IsPrecomputedText_Params for PrecomputedText_Params with fn as_precomputed_text_params(
  self,
) {
  self
}

///|
pub extend PrecomputedText_Params with IsPrecomputedText_Params::{
  as_precomputed_text_params,
}

///|
pub impl @JavaLang.IsObject for PrecomputedText_Params with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrecomputedText_Params with @JavaLang.IsObject::{as_object}

///|
let m_precomputed_text_params__break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"getBreakStrategy", b"()I", false,
)

///|
/// Returns the break strategy for this text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#getBreakStrategy()>
pub fn PrecomputedText_Params::break_strategy(
  self : PrecomputedText_Params,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__break_strategy.invoke_i32_0(self.0)
  value
}

///|
pub fn PrecomputedText_Params::break_strategy_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Check if the same text layout.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrecomputedText_Params::equals(
  self : PrecomputedText_Params,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_precomputed_text_params__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn PrecomputedText_Params::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#hashCode()>
pub fn PrecomputedText_Params::hash_code(
  self : PrecomputedText_Params,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn PrecomputedText_Params::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"getHyphenationFrequency", b"()I", false,
)

///|
/// Returns the hyphenation frequency for this text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#getHyphenationFrequency()>
pub fn PrecomputedText_Params::hyphenation_frequency(
  self : PrecomputedText_Params,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__hyphenation_frequency.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PrecomputedText_Params::hyphenation_frequency_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"getLineBreakConfig", b"()Landroid/graphics/text/LineBreakConfig;",
  false,
)

///|
/// Returns the `LineBreakConfig` for this text.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#getLineBreakConfig()>
pub fn PrecomputedText_Params::line_break_config(
  self : PrecomputedText_Params,
) -> @AndroidGraphicsText.LineBreakConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_precomputed_text_params__line_break_config.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsText.LineBreakConfig::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidGraphicsText.LineBreakConfig::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params::line_break_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_precomputed_text_params__text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"getTextDirection", b"()Landroid/text/TextDirectionHeuristic;",
  false,
)

///|
/// Returns the `TextDirectionHeuristic` for this text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#getTextDirection()>
pub fn PrecomputedText_Params::text_direction(
  self : PrecomputedText_Params,
) -> TextDirectionHeuristic raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__text_direction.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextDirectionHeuristic::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextDirectionHeuristic::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params::text_direction_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__text_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"getTextPaint", b"()Landroid/text/TextPaint;",
  false,
)

///|
/// Returns the `TextPaint` for this text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#getTextPaint()>
pub fn PrecomputedText_Params::text_paint(
  self : PrecomputedText_Params,
) -> TextPaint raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__text_paint.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextPaint::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextPaint::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params::text_paint_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params#toString()>
pub fn PrecomputedText_Params::to_string_(
  self : PrecomputedText_Params,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn PrecomputedText_Params::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] PrecomputedText_Params::cast(
  obj : T,
) -> PrecomputedText_Params? {
  @JniRuntime.cast(obj.as_jobject())
}
