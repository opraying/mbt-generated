///|
/// A class for representing UNIX credentials passed via ancillary data on UNIX domain sockets.
/// Docs: <https://developer.android.com/reference/android/net/Credentials>
/// java: android.net.Credentials
pub struct Credentials(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Credentials with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Credentials with fn from_jobject(obj) {
  Credentials(obj)
}

///|
pub impl @JniRuntime.JavaObject for Credentials with fn static_class_name() {
  Some(b"android/net/Credentials")
}

///|
pub impl Eq for Credentials with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Credentials with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Credentials with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Credentials with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Credentials with Eq::{equal, not_equal}

///|
pub extend Credentials with Hash::{hash_combine, hash}

///|
pub extend Credentials with Show::{output, to_string}

///|
pub impl @debug.Debug for Credentials with fn to_repr(self) {
  @debug.Repr::opaque_("Credentials", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Credentials with @debug.Debug::{to_repr}

///|
pub(open) trait IsCredentials {
  fn as_credentials(Self) -> Credentials
}

///|
pub impl IsCredentials for Credentials with fn as_credentials(self) {
  self
}

///|
pub extend Credentials with IsCredentials::{as_credentials}

///|
pub impl @JavaLang.IsObject for Credentials with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Credentials with @JavaLang.IsObject::{as_object}

///|
let m_credentials__gid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Credentials", b"getGid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Credentials#getGid()>
pub fn Credentials::gid(self : Credentials) -> Int32 {
  let value = m_credentials__gid.invoke_i32_0(self.0)
  value
}

///|
let m_credentials__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Credentials", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Credentials#Credentials(int,%20int,%20int)>
pub fn Credentials::new(pid : Int32, uid : Int32, gid : Int32) -> Credentials {
  let args = m_credentials__new.borrow_args(3)
  args.set_i32(0, pid)
  args.set_i32(1, uid)
  args.set_i32(2, gid)
  let made = m_credentials__new.invoke_new(args)
  m_credentials__new.release_args()
  match made {
    Some(obj) => Credentials::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Credentials::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_credentials__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Credentials", b"getPid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Credentials#getPid()>
pub fn Credentials::pid(self : Credentials) -> Int32 {
  let value = m_credentials__pid.invoke_i32_0(self.0)
  value
}

///|
let m_credentials__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Credentials", b"getUid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Credentials#getUid()>
pub fn Credentials::uid(self : Credentials) -> Int32 {
  let value = m_credentials__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Credentials::cast(obj : T) -> Credentials? {
  @JniRuntime.cast(obj.as_jobject())
}
