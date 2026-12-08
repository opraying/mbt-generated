///|
/// Compatibility version of `SafeBrowsingResponse`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SafeBrowsingResponseCompat>
/// java: androidx.webkit.SafeBrowsingResponseCompat
pub struct SafeBrowsingResponseCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponseCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponseCompat with fn from_jobject(
  obj,
) {
  SafeBrowsingResponseCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SafeBrowsingResponseCompat with fn static_class_name() {
  Some(b"androidx/webkit/SafeBrowsingResponseCompat")
}

///|
pub impl Eq for SafeBrowsingResponseCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SafeBrowsingResponseCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SafeBrowsingResponseCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SafeBrowsingResponseCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SafeBrowsingResponseCompat with Eq::{equal, not_equal}

///|
pub extend SafeBrowsingResponseCompat with Hash::{hash_combine, hash}

///|
pub extend SafeBrowsingResponseCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SafeBrowsingResponseCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SafeBrowsingResponseCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SafeBrowsingResponseCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSafeBrowsingResponseCompat {
  fn as_safe_browsing_response_compat(Self) -> SafeBrowsingResponseCompat
}

///|
pub impl IsSafeBrowsingResponseCompat for SafeBrowsingResponseCompat with fn as_safe_browsing_response_compat(
  self,
) {
  self
}

///|
pub extend SafeBrowsingResponseCompat with IsSafeBrowsingResponseCompat::{
  as_safe_browsing_response_compat,
}

///|
pub impl @JavaLang.IsObject for SafeBrowsingResponseCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SafeBrowsingResponseCompat with @JavaLang.IsObject::{as_object}

///|
let m_safe_browsing_response_compat__back_to_safety : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SafeBrowsingResponseCompat", b"backToSafety", b"(Z)V", false,
)

///|
/// Act as if the user clicked the "back to safety" button.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SafeBrowsingResponseCompat#backToSafety(boolean)>
pub fn SafeBrowsingResponseCompat::back_to_safety(
  self : SafeBrowsingResponseCompat,
  report : Bool,
) -> Unit {
  m_safe_browsing_response_compat__back_to_safety.invoke_void_bool(
    self.0,
    report,
  )
}

///|
let m_safe_browsing_response_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SafeBrowsingResponseCompat", b"<init>", b"()V", false,
)

///|
/// This class cannot be created by applications.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SafeBrowsingResponseCompat#SafeBrowsingResponseCompat()>
pub fn SafeBrowsingResponseCompat::new() -> SafeBrowsingResponseCompat {
  let made = m_safe_browsing_response_compat__new.invoke_new_0()
  match made {
    Some(obj) => SafeBrowsingResponseCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SafeBrowsingResponseCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_safe_browsing_response_compat__proceed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SafeBrowsingResponseCompat", b"proceed", b"(Z)V", false,
)

///|
/// Act as if the user clicked the "visit this unsafe site" button.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SafeBrowsingResponseCompat#proceed(boolean)>
pub fn SafeBrowsingResponseCompat::proceed(
  self : SafeBrowsingResponseCompat,
  report : Bool,
) -> Unit {
  m_safe_browsing_response_compat__proceed.invoke_void_bool(self.0, report)
}

///|
let m_safe_browsing_response_compat__show_interstitial : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SafeBrowsingResponseCompat", b"showInterstitial", b"(Z)V", false,
)

///|
/// Display the default interstitial.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SafeBrowsingResponseCompat#showInterstitial(boolean)>
pub fn SafeBrowsingResponseCompat::show_interstitial(
  self : SafeBrowsingResponseCompat,
  allow_reporting : Bool,
) -> Unit {
  m_safe_browsing_response_compat__show_interstitial.invoke_void_bool(
    self.0,
    allow_reporting,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SafeBrowsingResponseCompat::cast(
  obj : T,
) -> SafeBrowsingResponseCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
