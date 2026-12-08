///|
/// A builder for creating `Params`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder>
/// java: android.text.PrecomputedText$Params$Builder
pub struct PrecomputedText_Params_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params_Builder with fn from_jobject(
  obj,
) {
  PrecomputedText_Params_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText_Params_Builder with fn static_class_name() {
  Some(b"android/text/PrecomputedText$Params$Builder")
}

///|
pub impl Eq for PrecomputedText_Params_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrecomputedText_Params_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrecomputedText_Params_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrecomputedText_Params_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrecomputedText_Params_Builder with Eq::{equal, not_equal}

///|
pub extend PrecomputedText_Params_Builder with Hash::{hash_combine, hash}

///|
pub extend PrecomputedText_Params_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PrecomputedText_Params_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrecomputedText_Params_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrecomputedText_Params_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecomputedText_Params_Builder {
  fn as_precomputed_text_params_builder(Self) -> PrecomputedText_Params_Builder
}

///|
pub impl IsPrecomputedText_Params_Builder for PrecomputedText_Params_Builder with fn as_precomputed_text_params_builder(
  self,
) {
  self
}

///|
pub extend PrecomputedText_Params_Builder with IsPrecomputedText_Params_Builder::{
  as_precomputed_text_params_builder,
}

///|
pub impl @JavaLang.IsObject for PrecomputedText_Params_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrecomputedText_Params_Builder with @JavaLang.IsObject::{as_object}

///|
let m_precomputed_text_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"build", b"()Landroid/text/PrecomputedText$Params;",
  false,
)

///|
/// Build the `Params`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#build()>
pub fn PrecomputedText_Params_Builder::build(
  self : PrecomputedText_Params_Builder,
) -> PrecomputedText_Params raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params_Builder::build_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"<init>", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Builder constructor.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#Builder(android.text.TextPaint)>
pub fn[T : IsTextPaint] PrecomputedText_Params_Builder::new(
  paint : T,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_precomputed_text_params_builder__new.invoke_new_obj(
    paint.as_text_paint().as_jobject(),
  )
  match made {
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PrecomputedText_Params_Builder::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params_builder__new_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"<init>", b"(Landroid/text/PrecomputedText$Params;)V",
  false,
)

///|
/// Builder constructor from existing params.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#Builder(android.text.PrecomputedText.Params)>
pub fn[T : IsPrecomputedText_Params] PrecomputedText_Params_Builder::new_params(
  params : T,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_precomputed_text_params_builder__new_params.invoke_new_obj(
    params.as_precomputed_text_params().as_jobject(),
  )
  match made {
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PrecomputedText_Params_Builder::new_params_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_precomputed_text_params_builder__set_break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"setBreakStrategy", b"(I)Landroid/text/PrecomputedText$Params$Builder;",
  false,
)

///|
/// Set the line break strategy.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#setBreakStrategy(int)>
pub fn PrecomputedText_Params_Builder::set_break_strategy(
  self : PrecomputedText_Params_Builder,
  strategy : Int32,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params_builder__set_break_strategy.invoke_obj_i32(
    self.0,
    strategy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params_Builder::set_break_strategy_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params_builder__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"setHyphenationFrequency", b"(I)Landroid/text/PrecomputedText$Params$Builder;",
  false,
)

///|
/// Set the hyphenation frequency.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#setHyphenationFrequency(int)>
pub fn PrecomputedText_Params_Builder::set_hyphenation_frequency(
  self : PrecomputedText_Params_Builder,
  frequency : Int32,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params_builder__set_hyphenation_frequency.invoke_obj_i32(
    self.0,
    frequency,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params_Builder::set_hyphenation_frequency_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text_params_builder__set_line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"setLineBreakConfig", b"(Landroid/graphics/text/LineBreakConfig;)Landroid/text/PrecomputedText$Params$Builder;",
  false,
)

///|
/// Set the line break config for the text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#setLineBreakConfig(android.graphics.text.LineBreakConfig)>
pub fn[T : @AndroidGraphicsText.IsLineBreakConfig] PrecomputedText_Params_Builder::set_line_break_config(
  self : PrecomputedText_Params_Builder,
  line_break_config : T,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_precomputed_text_params_builder__set_line_break_config.invoke_obj_obj(
    self.0,
    line_break_config.as_line_break_config().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params_Builder::set_line_break_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_precomputed_text_params_builder__set_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText$Params$Builder", b"setTextDirection", b"(Landroid/text/TextDirectionHeuristic;)Landroid/text/PrecomputedText$Params$Builder;",
  false,
)

///|
/// Set the text direction heuristic.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText.Params.Builder#setTextDirection(android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] PrecomputedText_Params_Builder::set_text_direction(
  self : PrecomputedText_Params_Builder,
  text_dir : T,
) -> PrecomputedText_Params_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text_params_builder__set_text_direction.invoke_obj_obj(
    self.0,
    text_dir.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params_Builder::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText_Params_Builder::set_text_direction_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] PrecomputedText_Params_Builder::cast(
  obj : T,
) -> PrecomputedText_Params_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
