///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun>
/// java: android.icu.text.BidiRun
pub struct BidiRun(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BidiRun with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BidiRun with fn from_jobject(obj) {
  BidiRun(obj)
}

///|
pub impl @JniRuntime.JavaObject for BidiRun with fn static_class_name() {
  Some(b"android/icu/text/BidiRun")
}

///|
pub impl Eq for BidiRun with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BidiRun with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BidiRun with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BidiRun with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BidiRun with Eq::{equal, not_equal}

///|
pub extend BidiRun with Hash::{hash_combine, hash}

///|
pub extend BidiRun with Show::{output, to_string}

///|
pub impl @debug.Debug for BidiRun with fn to_repr(self) {
  @debug.Repr::opaque_("BidiRun", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BidiRun with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidiRun {
  fn as_bidi_run(Self) -> BidiRun
}

///|
pub impl IsBidiRun for BidiRun with fn as_bidi_run(self) {
  self
}

///|
pub extend BidiRun with IsBidiRun::{as_bidi_run}

///|
pub impl @JavaLang.IsObject for BidiRun with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BidiRun with @JavaLang.IsObject::{as_object}

///|
let m_bidi_run__direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"getDirection", b"()B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#getDirection()>
pub fn BidiRun::direction(self : BidiRun) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__direction.invoke_byte_0(self.0)
  value
}

///|
pub fn BidiRun::direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__embedding_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"getEmbeddingLevel", b"()B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#getEmbeddingLevel()>
pub fn BidiRun::embedding_level(
  self : BidiRun,
) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__embedding_level.invoke_byte_0(self.0)
  value
}

///|
pub fn BidiRun::embedding_level_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__is_even_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"isEvenRun", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#isEvenRun()>
pub fn BidiRun::is_even_run(self : BidiRun) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__is_even_run.invoke_bool_0(self.0)
  value
}

///|
pub fn BidiRun::is_even_run_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__is_odd_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"isOddRun", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#isOddRun()>
pub fn BidiRun::is_odd_run(self : BidiRun) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__is_odd_run.invoke_bool_0(self.0)
  value
}

///|
pub fn BidiRun::is_odd_run_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"getLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#getLength()>
pub fn BidiRun::length(self : BidiRun) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__length.invoke_i32_0(self.0)
  value
}

///|
pub fn BidiRun::length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"getLimit", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#getLimit()>
pub fn BidiRun::limit(self : BidiRun) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__limit.invoke_i32_0(self.0)
  value
}

///|
pub fn BidiRun::limit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"getStart", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#getStart()>
pub fn BidiRun::start(self : BidiRun) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__start.invoke_i32_0(self.0)
  value
}

///|
pub fn BidiRun::start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi_run__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BidiRun", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BidiRun#toString()>
pub fn BidiRun::to_string_(
  self : BidiRun,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi_run__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn BidiRun::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] BidiRun::cast(obj : T) -> BidiRun? {
  @JniRuntime.cast(obj.as_jobject())
}
