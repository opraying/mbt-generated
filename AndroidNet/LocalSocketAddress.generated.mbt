///|
/// A UNIX-domain (AF_LOCAL) socket address.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress>
/// java: android.net.LocalSocketAddress
pub struct LocalSocketAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress with fn from_jobject(obj) {
  LocalSocketAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress with fn static_class_name() {
  Some(b"android/net/LocalSocketAddress")
}

///|
pub impl Eq for LocalSocketAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalSocketAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalSocketAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalSocketAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalSocketAddress with Eq::{equal, not_equal}

///|
pub extend LocalSocketAddress with Hash::{hash_combine, hash}

///|
pub extend LocalSocketAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalSocketAddress with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalSocketAddress",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalSocketAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalSocketAddress {
  fn as_local_socket_address(Self) -> LocalSocketAddress
}

///|
pub impl IsLocalSocketAddress for LocalSocketAddress with fn as_local_socket_address(
  self,
) {
  self
}

///|
pub extend LocalSocketAddress with IsLocalSocketAddress::{
  as_local_socket_address,
}

///|
pub impl @JavaLang.IsObject for LocalSocketAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalSocketAddress with @JavaLang.IsObject::{as_object}

///|
let m_local_socket_address__get_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress", b"getNamespace", b"()Landroid/net/LocalSocketAddress$Namespace;",
  false,
)

///|
/// Returns the namespace used by this address.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress#getNamespace()>
pub fn LocalSocketAddress::get_namespace(
  self : LocalSocketAddress,
) -> LocalSocketAddress_Namespace? {
  let value = m_local_socket_address__get_namespace.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocalSocketAddress_Namespace::from_jobject(obj))
  }
}

///|
let m_local_socket_address__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the string name of this address
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress#getName()>
pub fn LocalSocketAddress::name(self : LocalSocketAddress) -> String? {
  let value = m_local_socket_address__name.invoke_string_0(self.0)
  value
}

///|
let m_local_socket_address__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates an instance with a given name in the `Namespace#ABSTRACT` namespace
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress#LocalSocketAddress(java.lang.String)>
pub fn LocalSocketAddress::new(name : String) -> LocalSocketAddress {
  let args = m_local_socket_address__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_local_socket_address__new.invoke_new(args)
  args.drop_locals()
  m_local_socket_address__new.release_args()
  match made {
    Some(obj) => LocalSocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocalSocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_local_socket_address__new_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress", b"<init>", b"(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V",
  false,
)

///|
/// Creates an instance with a given name.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress#LocalSocketAddress(java.lang.String,%20android.net.LocalSocketAddress.Namespace)>
pub fn[T : IsLocalSocketAddress_Namespace] LocalSocketAddress::new_namespace(
  name : String,
  namespace_ : T,
) -> LocalSocketAddress {
  let args = m_local_socket_address__new_namespace.borrow_args(2)
  args.set_string(0, name)
  let held1 = namespace_.as_local_socket_address_namespace().as_jobject()
  args.set_obj(1, held1)
  let made = m_local_socket_address__new_namespace.invoke_new(args)
  args.drop_locals()
  m_local_socket_address__new_namespace.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LocalSocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocalSocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalSocketAddress::cast(
  obj : T,
) -> LocalSocketAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
