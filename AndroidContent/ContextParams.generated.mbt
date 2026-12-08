///|
/// This class represents rules around how a context being created via `Context#createContext` should behave.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams>
/// java: android.content.ContextParams
pub struct ContextParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextParams with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextParams with fn from_jobject(obj) {
  ContextParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextParams with fn static_class_name() {
  Some(b"android/content/ContextParams")
}

///|
pub impl Eq for ContextParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextParams with Eq::{equal, not_equal}

///|
pub extend ContextParams with Hash::{hash_combine, hash}

///|
pub extend ContextParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContextParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextParams {
  fn as_context_params(Self) -> ContextParams
}

///|
pub impl IsContextParams for ContextParams with fn as_context_params(self) {
  self
}

///|
pub extend ContextParams with IsContextParams::{as_context_params}

///|
pub impl @JavaLang.IsObject for ContextParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextParams with @JavaLang.IsObject::{as_object}

///|
let m_context_params__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams", b"getAttributionTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams#getAttributionTag()>
pub fn ContextParams::attribution_tag(
  self : ContextParams,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_params__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn ContextParams::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params__next_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams", b"getNextAttributionSource", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams#getNextAttributionSource()>
pub fn ContextParams::next_attribution_source(
  self : ContextParams,
) -> AttributionSource? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_params__next_attribution_source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AttributionSource::from_jobject(obj))
  }
}

///|
pub fn ContextParams::next_attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params__should_register_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams", b"shouldRegisterAttributionSource", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams#shouldRegisterAttributionSource()>
pub fn ContextParams::should_register_attribution_source(
  self : ContextParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_context_params__should_register_attribution_source.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ContextParams::should_register_attribution_source_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextParams::cast(
  obj : T,
) -> ContextParams? {
  @JniRuntime.cast(obj.as_jobject())
}
