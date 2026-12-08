///|
/// Wrapper class that can be used as a unique identifier for a session.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken>
/// java: androidx.browser.customtabs.CustomTabsSessionToken
pub struct CustomTabsSessionToken(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsSessionToken with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSessionToken with fn from_jobject(
  obj,
) {
  CustomTabsSessionToken(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSessionToken with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsSessionToken")
}

///|
pub impl Eq for CustomTabsSessionToken with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsSessionToken with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsSessionToken with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsSessionToken with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsSessionToken with Eq::{equal, not_equal}

///|
pub extend CustomTabsSessionToken with Hash::{hash_combine, hash}

///|
pub extend CustomTabsSessionToken with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsSessionToken with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsSessionToken",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsSessionToken with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsSessionToken {
  fn as_custom_tabs_session_token(Self) -> CustomTabsSessionToken
}

///|
pub impl IsCustomTabsSessionToken for CustomTabsSessionToken with fn as_custom_tabs_session_token(
  self,
) {
  self
}

///|
pub extend CustomTabsSessionToken with IsCustomTabsSessionToken::{
  as_custom_tabs_session_token,
}

///|
pub impl @JavaLang.IsObject for CustomTabsSessionToken with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsSessionToken with @JavaLang.IsObject::{as_object}

///|
let m_custom_tabs_session_token__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"getCallback", b"()Landroidx/browser/customtabs/CustomTabsCallback;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#getCallback()>
pub fn CustomTabsSessionToken::callback(
  self : CustomTabsSessionToken,
) -> CustomTabsCallback? {
  let value = m_custom_tabs_session_token__callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CustomTabsCallback::from_jobject(obj))
  }
}

///|
let m_custom_tabs_session_token__create_mock_session_token_for_testing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"createMockSessionTokenForTesting",
  b"()Landroidx/browser/customtabs/CustomTabsSessionToken;", true,
)

///|
/// Provides browsers a way to generate a mock `CustomTabsSessionToken` for testing purposes.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#createMockSessionTokenForTesting()>
pub fn CustomTabsSessionToken::create_mock_session_token_for_testing() -> CustomTabsSessionToken {
  let value = m_custom_tabs_session_token__create_mock_session_token_for_testing.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsSessionToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsSessionToken::from_jobject(obj)
  }
}

///|
let m_custom_tabs_session_token__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CustomTabsSessionToken::equals(
  self : CustomTabsSessionToken,
  o : T,
) -> Bool {
  let value = m_custom_tabs_session_token__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_session_token__get_session_token_from_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"getSessionTokenFromIntent",
  b"(Landroid/content/Intent;)Landroidx/browser/customtabs/CustomTabsSessionToken;",
  true,
)

///|
/// Obtain a `CustomTabsSessionToken` from an intent.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#getSessionTokenFromIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsSessionToken::get_session_token_from_intent(
  intent : T,
) -> CustomTabsSessionToken? {
  let value = m_custom_tabs_session_token__get_session_token_from_intent.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CustomTabsSessionToken::from_jobject(obj))
  }
}

///|
let m_custom_tabs_session_token__has_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"hasCallback", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#hasCallback()>
pub fn CustomTabsSessionToken::has_callback(
  self : CustomTabsSessionToken,
) -> Bool {
  let value = m_custom_tabs_session_token__has_callback.invoke_bool_0(self.0)
  value
}

///|
let m_custom_tabs_session_token__has_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"hasId", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#hasId()>
pub fn CustomTabsSessionToken::has_id(self : CustomTabsSessionToken) -> Bool {
  let value = m_custom_tabs_session_token__has_id.invoke_bool_0(self.0)
  value
}

///|
let m_custom_tabs_session_token__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#hashCode()>
pub fn CustomTabsSessionToken::hash_code(
  self : CustomTabsSessionToken,
) -> Int32 {
  let value = m_custom_tabs_session_token__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_custom_tabs_session_token__is_associated_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSessionToken", b"isAssociatedWith", b"(Landroidx/browser/customtabs/CustomTabsSession;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSessionToken#isAssociatedWith(androidx.browser.customtabs.CustomTabsSession)>
pub fn[T : IsCustomTabsSession] CustomTabsSessionToken::is_associated_with(
  self : CustomTabsSessionToken,
  session : T,
) -> Bool {
  let value = m_custom_tabs_session_token__is_associated_with.invoke_bool_obj(
    self.0,
    session.as_custom_tabs_session().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsSessionToken::cast(
  obj : T,
) -> CustomTabsSessionToken? {
  @JniRuntime.cast(obj.as_jobject())
}
