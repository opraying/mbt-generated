///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName>
/// java: javax.net.ssl.SNIHostName
pub struct SNIHostName(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SNIHostName with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SNIHostName with fn from_jobject(obj) {
  SNIHostName(obj)
}

///|
pub impl @JniRuntime.JavaObject for SNIHostName with fn static_class_name() {
  Some(b"javax/net/ssl/SNIHostName")
}

///|
pub impl Eq for SNIHostName with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SNIHostName with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SNIHostName with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SNIHostName with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SNIHostName with Eq::{equal, not_equal}

///|
pub extend SNIHostName with Hash::{hash_combine, hash}

///|
pub extend SNIHostName with Show::{output, to_string}

///|
pub impl @debug.Debug for SNIHostName with fn to_repr(self) {
  @debug.Repr::opaque_("SNIHostName", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SNIHostName with @debug.Debug::{to_repr}

///|
pub(open) trait IsSNIHostName {
  fn as_sni_host_name(Self) -> SNIHostName
}

///|
pub impl IsSNIHostName for SNIHostName with fn as_sni_host_name(self) {
  self
}

///|
pub extend SNIHostName with IsSNIHostName::{as_sni_host_name}

///|
pub impl @JavaLang.IsObject for SNIHostName with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SNIHostName with @JavaLang.IsObject::{as_object}

///|
pub impl IsSNIServerName for SNIHostName with fn as_sni_server_name(self) {
  SNIServerName::from_jobject(self.0)
}

///|
pub extend SNIHostName with IsSNIServerName::{as_sni_server_name}

///|
let m_sni_host_name__ascii_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"getAsciiName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#getAsciiName()>
pub fn SNIHostName::ascii_name(self : SNIHostName) -> String? {
  let value = m_sni_host_name__ascii_name.invoke_string_0(self.0)
  value
}

///|
let m_sni_host_name__create_sni_matcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"createSNIMatcher", b"(Ljava/lang/String;)Ljavax/net/ssl/SNIMatcher;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#createSNIMatcher(java.lang.String)>
pub fn SNIHostName::create_sni_matcher(regex : String) -> SNIMatcher? {
  let args = m_sni_host_name__create_sni_matcher.borrow_args(1)
  args.set_string(0, regex)
  let value = m_sni_host_name__create_sni_matcher.invoke_static_obj(args)
  args.drop_locals()
  m_sni_host_name__create_sni_matcher.release_args()
  match value {
    None => None
    Some(obj) => Some(SNIMatcher::from_jobject(obj))
  }
}

///|
let m_sni_host_name__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SNIHostName::equals(
  self : SNIHostName,
  other : T,
) -> Bool {
  let value = m_sni_host_name__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_sni_host_name__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#hashCode()>
pub fn SNIHostName::hash_code(self : SNIHostName) -> Int32 {
  let value = m_sni_host_name__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_sni_host_name__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#SNIHostName(java.lang.String)>
pub fn SNIHostName::new(hostname : String) -> SNIHostName {
  let args = m_sni_host_name__new.borrow_args(1)
  args.set_string(0, hostname)
  let made = m_sni_host_name__new.invoke_new(args)
  args.drop_locals()
  m_sni_host_name__new.release_args()
  match made {
    Some(obj) => SNIHostName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SNIHostName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sni_host_name__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#SNIHostName(byte[])>
pub fn SNIHostName::new_array_byte(
  encoded : @JniRuntime.JByteArray,
) -> SNIHostName {
  let made = m_sni_host_name__new_array_byte.invoke_new_obj(
    encoded.as_jobject(),
  )
  match made {
    Some(obj) => SNIHostName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SNIHostName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sni_host_name__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIHostName", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIHostName#toString()>
pub fn SNIHostName::to_string_(self : SNIHostName) -> String? {
  let value = m_sni_host_name__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SNIHostName::cast(obj : T) -> SNIHostName? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#getType()>
pub fn SNIHostName::get_type(self : SNIHostName) -> Int32 {
  self.as_sni_server_name().get_type()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#getEncoded()>
pub fn SNIHostName::encoded(self : SNIHostName) -> @JniRuntime.JByteArray? {
  self.as_sni_server_name().encoded()
}
