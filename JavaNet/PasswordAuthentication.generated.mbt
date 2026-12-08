///|
/// Docs: <https://developer.android.com/reference/java/net/PasswordAuthentication>
/// java: java.net.PasswordAuthentication
pub struct PasswordAuthentication(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PasswordAuthentication with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PasswordAuthentication with fn from_jobject(
  obj,
) {
  PasswordAuthentication(obj)
}

///|
pub impl @JniRuntime.JavaObject for PasswordAuthentication with fn static_class_name() {
  Some(b"java/net/PasswordAuthentication")
}

///|
pub impl Eq for PasswordAuthentication with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PasswordAuthentication with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PasswordAuthentication with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PasswordAuthentication with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PasswordAuthentication with Eq::{equal, not_equal}

///|
pub extend PasswordAuthentication with Hash::{hash_combine, hash}

///|
pub extend PasswordAuthentication with Show::{output, to_string}

///|
pub impl @debug.Debug for PasswordAuthentication with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PasswordAuthentication",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PasswordAuthentication with @debug.Debug::{to_repr}

///|
pub(open) trait IsPasswordAuthentication {
  fn as_password_authentication(Self) -> PasswordAuthentication
}

///|
pub impl IsPasswordAuthentication for PasswordAuthentication with fn as_password_authentication(
  self,
) {
  self
}

///|
pub extend PasswordAuthentication with IsPasswordAuthentication::{
  as_password_authentication,
}

///|
pub impl @JavaLang.IsObject for PasswordAuthentication with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PasswordAuthentication with @JavaLang.IsObject::{as_object}

///|
let m_password_authentication__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/PasswordAuthentication", b"<init>", b"(Ljava/lang/String;[C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/PasswordAuthentication#PasswordAuthentication(java.lang.String,%20char[])>
pub fn PasswordAuthentication::new(
  user_name : String,
  password : @JniRuntime.JCharArray,
) -> PasswordAuthentication {
  let args = m_password_authentication__new.borrow_args(2)
  args.set_string(0, user_name)
  let held1 = password.as_jobject()
  args.set_obj(1, held1)
  let made = m_password_authentication__new.invoke_new(args)
  args.drop_locals()
  m_password_authentication__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PasswordAuthentication::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PasswordAuthentication::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_password_authentication__password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/PasswordAuthentication", b"getPassword", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/PasswordAuthentication#getPassword()>
pub fn PasswordAuthentication::password(
  self : PasswordAuthentication,
) -> @JniRuntime.JCharArray? {
  let value = m_password_authentication__password.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_password_authentication__user_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/PasswordAuthentication", b"getUserName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/PasswordAuthentication#getUserName()>
pub fn PasswordAuthentication::user_name(
  self : PasswordAuthentication,
) -> String? {
  let value = m_password_authentication__user_name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PasswordAuthentication::cast(
  obj : T,
) -> PasswordAuthentication? {
  @JniRuntime.cast(obj.as_jobject())
}
