///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token>
/// java: android.media.Session2Token
pub struct Session2Token(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Session2Token with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Session2Token with fn from_jobject(obj) {
  Session2Token(obj)
}

///|
pub impl @JniRuntime.JavaObject for Session2Token with fn static_class_name() {
  Some(b"android/media/Session2Token")
}

///|
pub impl Eq for Session2Token with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Session2Token with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Session2Token with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Session2Token with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Session2Token with Eq::{equal, not_equal}

///|
pub extend Session2Token with Hash::{hash_combine, hash}

///|
pub extend Session2Token with Show::{output, to_string}

///|
pub impl @debug.Debug for Session2Token with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Session2Token",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Session2Token with @debug.Debug::{to_repr}

///|
pub(open) trait IsSession2Token {
  fn as_session2token(Self) -> Session2Token
}

///|
pub impl IsSession2Token for Session2Token with fn as_session2token(self) {
  self
}

///|
pub extend Session2Token with IsSession2Token::{as_session2token}

///|
pub impl @AndroidOs.IsParcelable for Session2Token with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Session2Token with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Session2Token with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Session2Token with @JavaLang.IsObject::{as_object}

///|
let f_session2token__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/Session2Token", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/Session2Token;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#CREATOR>
pub fn Session2Token::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_session2token__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Session2Token::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#TYPE_SESSION>
pub const Session2Token_TYPE_SESSION : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#TYPE_SESSION_SERVICE>
pub const Session2Token_TYPE_SESSION_SERVICE : Int32 = 1

///|
let m_session2token__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#describeContents()>
pub fn Session2Token::describe_contents(
  self : Session2Token,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Token::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Session2Token::equals(
  self : Session2Token,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn Session2Token::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#getExtras()>
pub fn Session2Token::extras(
  self : Session2Token,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn Session2Token::extras_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"getType", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#getType()>
pub fn Session2Token::get_type(
  self : Session2Token,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Token::get_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#hashCode()>
pub fn Session2Token::hash_code(
  self : Session2Token,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Token::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"<init>", b"(Landroid/content/Context;Landroid/content/ComponentName;)V",
  false,
)

///|
/// Constructor for the token with type `#TYPE_SESSION_SERVICE`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#Session2Token(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] Session2Token::new(
  context : T0,
  service_component : T1,
) -> Session2Token raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_session2token__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service_component.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let made = m_session2token__new.invoke_new(args)
  m_session2token__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Session2Token::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2Token::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2Token::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#getPackageName()>
pub fn Session2Token::package_name(
  self : Session2Token,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Session2Token::package_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"getServiceName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#getServiceName()>
pub fn Session2Token::service_name(
  self : Session2Token,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__service_name.invoke_string_0(self.0)
  value
}

///|
pub fn Session2Token::service_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#toString()>
pub fn Session2Token::to_string_(
  self : Session2Token,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Session2Token::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"getUid", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#getUid()>
pub fn Session2Token::uid(
  self : Session2Token,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2token__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Token::uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2token__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Token", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Token#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Session2Token::write_to_parcel(
  self : Session2Token,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_session2token__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Session2Token::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Session2Token::cast(
  obj : T,
) -> Session2Token? {
  @JniRuntime.cast(obj.as_jobject())
}
