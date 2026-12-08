///|
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader>
/// java: java.security.SecureClassLoader
pub struct SecureClassLoader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureClassLoader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureClassLoader with fn from_jobject(obj) {
  SecureClassLoader(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureClassLoader with fn static_class_name() {
  Some(b"java/security/SecureClassLoader")
}

///|
pub impl Eq for SecureClassLoader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureClassLoader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureClassLoader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureClassLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureClassLoader with Eq::{equal, not_equal}

///|
pub extend SecureClassLoader with Hash::{hash_combine, hash}

///|
pub extend SecureClassLoader with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureClassLoader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecureClassLoader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureClassLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureClassLoader {
  fn as_secure_class_loader(Self) -> SecureClassLoader
}

///|
pub impl IsSecureClassLoader for SecureClassLoader with fn as_secure_class_loader(
  self,
) {
  self
}

///|
pub extend SecureClassLoader with IsSecureClassLoader::{as_secure_class_loader}

///|
pub fn SecureClassLoader::as_class_loader(
  self : SecureClassLoader,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SecureClassLoader::as_object(
  self : SecureClassLoader,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_secure_class_loader__define_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureClassLoader", b"defineClass", b"(Ljava/lang/String;Ljava/nio/ByteBuffer;Ljava/security/CodeSource;)Ljava/lang/Class;",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/nio/ByteBuffer;Ljava/security/CodeSource;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader#defineClass(java.lang.String,%20java.nio.ByteBuffer,%20java.security.CodeSource)>
pub fn[T : IsCodeSource] SecureClassLoader::define_class(
  self : SecureClassLoader,
  name : String,
  b : @JniRuntime.JObject,
  cs : T,
) -> @JniRuntime.JObject? {
  let args = m_secure_class_loader__define_class.borrow_args(3)
  args.set_string(0, name)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let held2 = cs.as_code_source().as_jobject()
  args.set_obj(2, held2)
  let value = m_secure_class_loader__define_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_secure_class_loader__define_class.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_secure_class_loader__define_class_array_byte_int_int_code_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureClassLoader", b"defineClass", b"(Ljava/lang/String;[BIILjava/security/CodeSource;)Ljava/lang/Class;",
  false,
)

///|
/// signature: (Ljava/lang/String;[BIILjava/security/CodeSource;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader#defineClass(java.lang.String,%20byte[],%20int,%20int,%20java.security.CodeSource)>
pub fn[T : IsCodeSource] SecureClassLoader::define_class_array_byte_int_int_code_source(
  self : SecureClassLoader,
  name : String,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
  cs : T,
) -> @JniRuntime.JObject? {
  let args = m_secure_class_loader__define_class_array_byte_int_int_code_source.borrow_args(
    5,
  )
  args.set_string(0, name)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, off)
  args.set_i32(3, len)
  let held4 = cs.as_code_source().as_jobject()
  args.set_obj(4, held4)
  let value = m_secure_class_loader__define_class_array_byte_int_int_code_source.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_secure_class_loader__define_class_array_byte_int_int_code_source.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_secure_class_loader__get_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureClassLoader", b"getPermissions", b"(Ljava/security/CodeSource;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader#getPermissions(java.security.CodeSource)>
pub fn[T : IsCodeSource] SecureClassLoader::get_permissions(
  self : SecureClassLoader,
  codesource : T,
) -> PermissionCollection? {
  let value = m_secure_class_loader__get_permissions.invoke_obj_obj(
    self.0,
    codesource.as_code_source().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_secure_class_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureClassLoader", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader#SecureClassLoader()>
pub fn SecureClassLoader::new() -> SecureClassLoader {
  let made = m_secure_class_loader__new.invoke_new_0()
  match made {
    Some(obj) => SecureClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_class_loader__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureClassLoader", b"<init>", b"(Ljava/lang/ClassLoader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureClassLoader#SecureClassLoader(java.lang.ClassLoader)>
pub fn SecureClassLoader::new_class_loader(
  parent : @JniRuntime.JObject,
) -> SecureClassLoader {
  let made = m_secure_class_loader__new_class_loader.invoke_new_obj(
    parent.as_jobject(),
  )
  match made {
    Some(obj) => SecureClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureClassLoader::cast(
  obj : T,
) -> SecureClassLoader? {
  @JniRuntime.cast(obj.as_jobject())
}
