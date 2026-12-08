///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName>
/// java: javax.net.ssl.SNIServerName
pub struct SNIServerName(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SNIServerName with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SNIServerName with fn from_jobject(obj) {
  SNIServerName(obj)
}

///|
pub impl @JniRuntime.JavaObject for SNIServerName with fn static_class_name() {
  Some(b"javax/net/ssl/SNIServerName")
}

///|
pub impl Eq for SNIServerName with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SNIServerName with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SNIServerName with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SNIServerName with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SNIServerName with Eq::{equal, not_equal}

///|
pub extend SNIServerName with Hash::{hash_combine, hash}

///|
pub extend SNIServerName with Show::{output, to_string}

///|
pub impl @debug.Debug for SNIServerName with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SNIServerName",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SNIServerName with @debug.Debug::{to_repr}

///|
pub(open) trait IsSNIServerName {
  fn as_sni_server_name(Self) -> SNIServerName
}

///|
pub impl IsSNIServerName for SNIServerName with fn as_sni_server_name(self) {
  self
}

///|
pub extend SNIServerName with IsSNIServerName::{as_sni_server_name}

///|
pub impl @JavaLang.IsObject for SNIServerName with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SNIServerName with @JavaLang.IsObject::{as_object}

///|
let m_sni_server_name__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#getEncoded()>
pub fn SNIServerName::encoded(self : SNIServerName) -> @JniRuntime.JByteArray? {
  let value = m_sni_server_name__encoded.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_sni_server_name__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SNIServerName::equals(
  self : SNIServerName,
  other : T,
) -> Bool {
  let value = m_sni_server_name__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_sni_server_name__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#getType()>
pub fn SNIServerName::get_type(self : SNIServerName) -> Int32 {
  let value = m_sni_server_name__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_sni_server_name__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#hashCode()>
pub fn SNIServerName::hash_code(self : SNIServerName) -> Int32 {
  let value = m_sni_server_name__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_sni_server_name__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"<init>", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#SNIServerName(int,%20byte[])>
pub fn SNIServerName::new(
  type_ : Int32,
  encoded : @JniRuntime.JByteArray,
) -> SNIServerName {
  let args = m_sni_server_name__new.borrow_args(2)
  args.set_i32(0, type_)
  let held1 = encoded.as_jobject()
  args.set_obj(1, held1)
  let made = m_sni_server_name__new.invoke_new(args)
  m_sni_server_name__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SNIServerName::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SNIServerName::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sni_server_name__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIServerName", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIServerName#toString()>
pub fn SNIServerName::to_string_(self : SNIServerName) -> String? {
  let value = m_sni_server_name__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SNIServerName::cast(
  obj : T,
) -> SNIServerName? {
  @JniRuntime.cast(obj.as_jobject())
}
