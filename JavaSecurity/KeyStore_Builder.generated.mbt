///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder>
/// java: java.security.KeyStore$Builder
pub struct KeyStore_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Builder with fn from_jobject(obj) {
  KeyStore_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Builder with fn static_class_name() {
  Some(b"java/security/KeyStore$Builder")
}

///|
pub impl Eq for KeyStore_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_Builder with Eq::{equal, not_equal}

///|
pub extend KeyStore_Builder with Hash::{hash_combine, hash}

///|
pub extend KeyStore_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_Builder {
  fn as_key_store_builder(Self) -> KeyStore_Builder
}

///|
pub impl IsKeyStore_Builder for KeyStore_Builder with fn as_key_store_builder(
  self,
) {
  self
}

///|
pub extend KeyStore_Builder with IsKeyStore_Builder::{as_key_store_builder}

///|
pub fn KeyStore_Builder::as_object(
  self : KeyStore_Builder,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store_builder__get_protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"getProtectionParameter", b"(Ljava/lang/String;)Ljava/security/KeyStore$ProtectionParameter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#getProtectionParameter(java.lang.String)>
pub fn KeyStore_Builder::get_protection_parameter(
  self : KeyStore_Builder,
  arg0 : String,
) -> KeyStore_ProtectionParameter? raise @JniRuntime.JniError {
  let args = m_key_store_builder__get_protection_parameter.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_builder__get_protection_parameter.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store_builder__get_protection_parameter.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore_ProtectionParameter::from_jobject(obj))
  }
}

///|
let m_key_store_builder__key_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"getKeyStore", b"()Ljava/security/KeyStore;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#getKeyStore()>
pub fn KeyStore_Builder::key_store(
  self : KeyStore_Builder,
) -> KeyStore? raise @JniRuntime.JniError {
  let value = m_key_store_builder__key_store.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
let m_key_store_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#Builder()>
pub fn KeyStore_Builder::new() -> KeyStore_Builder {
  let made = m_key_store_builder__new.invoke_new_0()
  match made {
    Some(obj) => KeyStore_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_builder__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"newInstance", b"(Ljava/security/KeyStore;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#newInstance(java.security.KeyStore,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T0 : IsKeyStore, T1 : IsKeyStore_ProtectionParameter] KeyStore_Builder::new_instance(
  key_store : T0,
  protection_parameter : T1,
) -> KeyStore_Builder? {
  let args = m_key_store_builder__new_instance.borrow_args(2)
  let held0 = key_store.as_key_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = protection_parameter
    .as_key_store_protection_parameter()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store_builder__new_instance.invoke_static_obj(args)
  m_key_store_builder__new_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(KeyStore_Builder::from_jobject(obj))
  }
}

///|
let m_key_store_builder__new_instance_file_protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"newInstance", b"(Ljava/io/File;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Builder;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#newInstance(java.io.File,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T : IsKeyStore_ProtectionParameter] KeyStore_Builder::new_instance_file_protection_parameter(
  file : @JniRuntime.JObject,
  protection : T,
) -> KeyStore_Builder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_key_store_builder__new_instance_file_protection_parameter.borrow_args(
    2,
  )
  let held0 = file.as_jobject()
  args.set_obj(0, held0)
  let held1 = protection.as_key_store_protection_parameter().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store_builder__new_instance_file_protection_parameter.invoke_static_obj(
    args,
  )
  m_key_store_builder__new_instance_file_protection_parameter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(KeyStore_Builder::from_jobject(obj))
  }
}

///|
pub fn KeyStore_Builder::new_instance_file_protection_parameter_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_key_store_builder__new_instance_string_provider_file_protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"newInstance", b"(Ljava/lang/String;Ljava/security/Provider;Ljava/io/File;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#newInstance(java.lang.String,%20java.security.Provider,%20java.io.File,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T1 : IsProvider, T3 : IsKeyStore_ProtectionParameter] KeyStore_Builder::new_instance_string_provider_file_protection_parameter(
  type_ : String,
  provider : T1,
  file : @JniRuntime.JObject,
  protection : T3,
) -> KeyStore_Builder? {
  let args = m_key_store_builder__new_instance_string_provider_file_protection_parameter.borrow_args(
    4,
  )
  args.set_string(0, type_)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let held2 = file.as_jobject()
  args.set_obj(2, held2)
  let held3 = protection.as_key_store_protection_parameter().as_jobject()
  args.set_obj(3, held3)
  let value = m_key_store_builder__new_instance_string_provider_file_protection_parameter.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_key_store_builder__new_instance_string_provider_file_protection_parameter.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(KeyStore_Builder::from_jobject(obj))
  }
}

///|
let m_key_store_builder__new_instance_string_provider_protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Builder", b"newInstance", b"(Ljava/lang/String;Ljava/security/Provider;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Builder#newInstance(java.lang.String,%20java.security.Provider,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T1 : IsProvider, T2 : IsKeyStore_ProtectionParameter] KeyStore_Builder::new_instance_string_provider_protection_parameter(
  type_ : String,
  provider : T1,
  protection : T2,
) -> KeyStore_Builder? {
  let args = m_key_store_builder__new_instance_string_provider_protection_parameter.borrow_args(
    3,
  )
  args.set_string(0, type_)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let held2 = protection.as_key_store_protection_parameter().as_jobject()
  args.set_obj(2, held2)
  let value = m_key_store_builder__new_instance_string_provider_protection_parameter.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_key_store_builder__new_instance_string_provider_protection_parameter.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(KeyStore_Builder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_Builder::cast(
  obj : T,
) -> KeyStore_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
