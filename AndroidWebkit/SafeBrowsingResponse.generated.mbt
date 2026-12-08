///|
/// Used to indicate an action to take when hitting a malicious URL.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/SafeBrowsingResponse>
/// java: android.webkit.SafeBrowsingResponse
pub struct SafeBrowsingResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponse with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponse with fn from_jobject(
  obj,
) {
  SafeBrowsingResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponse with fn static_class_name() {
  Some(b"android/webkit/SafeBrowsingResponse")
}

///|
pub impl Eq for SafeBrowsingResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SafeBrowsingResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SafeBrowsingResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SafeBrowsingResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SafeBrowsingResponse with Eq::{equal, not_equal}

///|
pub extend SafeBrowsingResponse with Hash::{hash_combine, hash}

///|
pub extend SafeBrowsingResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for SafeBrowsingResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SafeBrowsingResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SafeBrowsingResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsSafeBrowsingResponse {
  fn as_safe_browsing_response(Self) -> SafeBrowsingResponse
}

///|
pub impl IsSafeBrowsingResponse for SafeBrowsingResponse with fn as_safe_browsing_response(
  self,
) {
  self
}

///|
pub extend SafeBrowsingResponse with IsSafeBrowsingResponse::{
  as_safe_browsing_response,
}

///|
pub impl @JavaLang.IsObject for SafeBrowsingResponse with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SafeBrowsingResponse with @JavaLang.IsObject::{as_object}

///|
let m_safe_browsing_response__back_to_safety : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/SafeBrowsingResponse", b"backToSafety", b"(Z)V", false,
)

///|
/// Act as if the user clicked the "back to safety" button.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/SafeBrowsingResponse#backToSafety(boolean)>
pub fn SafeBrowsingResponse::back_to_safety(
  self : SafeBrowsingResponse,
  report : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_safe_browsing_response__back_to_safety.invoke_void_bool(self.0, report)
}

///|
pub fn SafeBrowsingResponse::back_to_safety_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_safe_browsing_response__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/SafeBrowsingResponse", b"<init>", b"()V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/SafeBrowsingResponse#SafeBrowsingResponse()>
pub fn SafeBrowsingResponse::new() -> SafeBrowsingResponse raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_safe_browsing_response__new.invoke_new_0()
  match made {
    Some(obj) => SafeBrowsingResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SafeBrowsingResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SafeBrowsingResponse::new_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_safe_browsing_response__proceed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/SafeBrowsingResponse", b"proceed", b"(Z)V", false,
)

///|
/// Act as if the user clicked the "visit this unsafe site" button.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/SafeBrowsingResponse#proceed(boolean)>
pub fn SafeBrowsingResponse::proceed(
  self : SafeBrowsingResponse,
  report : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_safe_browsing_response__proceed.invoke_void_bool(self.0, report)
}

///|
pub fn SafeBrowsingResponse::proceed_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_safe_browsing_response__show_interstitial : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/SafeBrowsingResponse", b"showInterstitial", b"(Z)V", false,
)

///|
/// Display the default interstitial.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/SafeBrowsingResponse#showInterstitial(boolean)>
pub fn SafeBrowsingResponse::show_interstitial(
  self : SafeBrowsingResponse,
  allow_reporting : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_safe_browsing_response__show_interstitial.invoke_void_bool(
    self.0,
    allow_reporting,
  )
}

///|
pub fn SafeBrowsingResponse::show_interstitial_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] SafeBrowsingResponse::cast(
  obj : T,
) -> SafeBrowsingResponse? {
  @JniRuntime.cast(obj.as_jobject())
}
