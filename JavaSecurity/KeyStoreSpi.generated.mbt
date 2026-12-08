///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi>
/// java: java.security.KeyStoreSpi
pub struct KeyStoreSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStoreSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreSpi with fn from_jobject(obj) {
  KeyStoreSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreSpi with fn static_class_name() {
  Some(b"java/security/KeyStoreSpi")
}

///|
pub impl Eq for KeyStoreSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStoreSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStoreSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStoreSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStoreSpi with Eq::{equal, not_equal}

///|
pub extend KeyStoreSpi with Hash::{hash_combine, hash}

///|
pub extend KeyStoreSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStoreSpi with fn to_repr(self) {
  @debug.Repr::opaque_("KeyStoreSpi", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyStoreSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStoreSpi {
  fn as_key_store_spi(Self) -> KeyStoreSpi
}

///|
pub impl IsKeyStoreSpi for KeyStoreSpi with fn as_key_store_spi(self) {
  self
}

///|
pub extend KeyStoreSpi with IsKeyStoreSpi::{as_key_store_spi}

///|
pub fn KeyStoreSpi::as_object(self : KeyStoreSpi) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store_spi__engine_aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineAliases", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineAliases()>
pub fn KeyStoreSpi::engine_aliases(self : KeyStoreSpi) -> @JniRuntime.JObject? {
  let value = m_key_store_spi__engine_aliases.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_contains_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineContainsAlias", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineContainsAlias(java.lang.String)>
pub fn KeyStoreSpi::engine_contains_alias(
  self : KeyStoreSpi,
  arg0 : String,
) -> Bool {
  let args = m_key_store_spi__engine_contains_alias.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_contains_alias.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_contains_alias.release_args()
  value
}

///|
let m_key_store_spi__engine_delete_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineDeleteEntry", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineDeleteEntry(java.lang.String)>
pub fn KeyStoreSpi::engine_delete_entry(
  self : KeyStoreSpi,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_delete_entry.borrow_args(1)
  args.set_string(0, arg0)
  m_key_store_spi__engine_delete_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_delete_entry.release_args()
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_entry_instance_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineEntryInstanceOf", b"(Ljava/lang/String;Ljava/lang/Class;)Z",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<+Ljava/security/KeyStore$Entry;>;)Z
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineEntryInstanceOf(java.lang.String,%20java.lang.Class)>
pub fn KeyStoreSpi::engine_entry_instance_of(
  self : KeyStoreSpi,
  alias_ : String,
  entry_class : @JniRuntime.JObject,
) -> Bool {
  let args = m_key_store_spi__engine_entry_instance_of.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = entry_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store_spi__engine_entry_instance_of.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store_spi__engine_entry_instance_of.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_store_spi__engine_get_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetCertificate", b"(Ljava/lang/String;)Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetCertificate(java.lang.String)>
pub fn KeyStoreSpi::engine_get_certificate(
  self : KeyStoreSpi,
  arg0 : String,
) -> @JavaSecurityCert.Certificate? {
  let args = m_key_store_spi__engine_get_certificate.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_get_certificate.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_get_certificate.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.Certificate::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_get_certificate_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetCertificateAlias", b"(Ljava/security/cert/Certificate;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetCertificateAlias(java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStoreSpi::engine_get_certificate_alias(
  self : KeyStoreSpi,
  arg0 : T,
) -> String? {
  let value = m_key_store_spi__engine_get_certificate_alias.invoke_string_obj(
    self.0,
    arg0.as_certificate().as_jobject(),
  )
  value
}

///|
let m_key_store_spi__engine_get_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetCertificateChain", b"(Ljava/lang/String;)[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetCertificateChain(java.lang.String)>
pub fn KeyStoreSpi::engine_get_certificate_chain(
  self : KeyStoreSpi,
  arg0 : String,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let args = m_key_store_spi__engine_get_certificate_chain.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_get_certificate_chain.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store_spi__engine_get_certificate_chain.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_get_creation_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetCreationDate", b"(Ljava/lang/String;)Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetCreationDate(java.lang.String)>
pub fn KeyStoreSpi::engine_get_creation_date(
  self : KeyStoreSpi,
  arg0 : String,
) -> @JniRuntime.JObject? {
  let args = m_key_store_spi__engine_get_creation_date.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_get_creation_date.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_get_creation_date.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_get_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetEntry", b"(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetEntry(java.lang.String,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T : IsKeyStore_ProtectionParameter] KeyStoreSpi::engine_get_entry(
  self : KeyStoreSpi,
  alias_ : String,
  prot_param : T,
) -> KeyStore_Entry? raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_get_entry.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = prot_param.as_key_store_protection_parameter().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store_spi__engine_get_entry.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_get_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore_Entry::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_get_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineGetKey", b"(Ljava/lang/String;[C)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineGetKey(java.lang.String,%20char[])>
pub fn KeyStoreSpi::engine_get_key(
  self : KeyStoreSpi,
  arg0 : String,
  arg1 : @JniRuntime.JCharArray,
) -> Key? raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_get_key.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store_spi__engine_get_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_get_key.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Key::from_jobject(obj))
  }
}

///|
let m_key_store_spi__engine_is_certificate_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineIsCertificateEntry", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineIsCertificateEntry(java.lang.String)>
pub fn KeyStoreSpi::engine_is_certificate_entry(
  self : KeyStoreSpi,
  arg0 : String,
) -> Bool {
  let args = m_key_store_spi__engine_is_certificate_entry.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_is_certificate_entry.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store_spi__engine_is_certificate_entry.release_args()
  value
}

///|
let m_key_store_spi__engine_is_key_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineIsKeyEntry", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineIsKeyEntry(java.lang.String)>
pub fn KeyStoreSpi::engine_is_key_entry(
  self : KeyStoreSpi,
  arg0 : String,
) -> Bool {
  let args = m_key_store_spi__engine_is_key_entry.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_store_spi__engine_is_key_entry.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_is_key_entry.release_args()
  value
}

///|
let m_key_store_spi__engine_load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineLoad", b"(Ljava/security/KeyStore$LoadStoreParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineLoad(java.security.KeyStore.LoadStoreParameter)>
pub fn[T : IsKeyStore_LoadStoreParameter] KeyStoreSpi::engine_load(
  self : KeyStoreSpi,
  param : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_store_spi__engine_load.invoke_void_obj(
    self.0,
    param.as_key_store_load_store_parameter().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_load_input_stream_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineLoad", b"(Ljava/io/InputStream;[C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineLoad(java.io.InputStream,%20char[])>
pub fn KeyStoreSpi::engine_load_input_stream_array_char(
  self : KeyStoreSpi,
  arg0 : @JniRuntime.JObject,
  arg1 : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_store_spi__engine_load_input_stream_array_char.invoke_void_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_probe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineProbe", b"(Ljava/io/InputStream;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineProbe(java.io.InputStream)>
pub fn KeyStoreSpi::engine_probe(
  self : KeyStoreSpi,
  stream : @JniRuntime.JObject,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_key_store_spi__engine_probe.invoke_bool_obj(
    self.0,
    stream.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn KeyStoreSpi::engine_probe_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_key_store_spi__engine_set_certificate_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineSetCertificateEntry", b"(Ljava/lang/String;Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineSetCertificateEntry(java.lang.String,%20java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStoreSpi::engine_set_certificate_entry(
  self : KeyStoreSpi,
  arg0 : String,
  arg1 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_set_certificate_entry.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_certificate().as_jobject()
  args.set_obj(1, held1)
  m_key_store_spi__engine_set_certificate_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_set_certificate_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_set_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineSetEntry", b"(Ljava/lang/String;Ljava/security/KeyStore$Entry;Ljava/security/KeyStore$ProtectionParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineSetEntry(java.lang.String,%20java.security.KeyStore.Entry,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T1 : IsKeyStore_Entry, T2 : IsKeyStore_ProtectionParameter] KeyStoreSpi::engine_set_entry(
  self : KeyStoreSpi,
  alias_ : String,
  entry : T1,
  prot_param : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_set_entry.borrow_args(3)
  args.set_string(0, alias_)
  let held1 = entry.as_key_store_entry().as_jobject()
  args.set_obj(1, held1)
  let held2 = prot_param.as_key_store_protection_parameter().as_jobject()
  args.set_obj(2, held2)
  m_key_store_spi__engine_set_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_set_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_set_key_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineSetKeyEntry", b"(Ljava/lang/String;[B[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineSetKeyEntry(java.lang.String,%20byte[],%20java.security.cert.Certificate[])>
pub fn KeyStoreSpi::engine_set_key_entry(
  self : KeyStoreSpi,
  arg0 : String,
  arg1 : @JniRuntime.JByteArray,
  arg2 : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_set_key_entry.borrow_args(3)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  m_key_store_spi__engine_set_key_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store_spi__engine_set_key_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_set_key_entry_key_array_char_array_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineSetKeyEntry", b"(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineSetKeyEntry(java.lang.String,%20java.security.Key,%20char[],%20java.security.cert.Certificate[])>
pub fn[T : IsKey] KeyStoreSpi::engine_set_key_entry_key_array_char_array_certificate(
  self : KeyStoreSpi,
  arg0 : String,
  arg1 : T,
  arg2 : @JniRuntime.JCharArray,
  arg3 : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store_spi__engine_set_key_entry_key_array_char_array_certificate.borrow_args(
    4,
  )
  args.set_string(0, arg0)
  let held1 = arg1.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_jobject()
  args.set_obj(3, held3)
  m_key_store_spi__engine_set_key_entry_key_array_char_array_certificate.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store_spi__engine_set_key_entry_key_array_char_array_certificate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineSize()>
pub fn KeyStoreSpi::engine_size(self : KeyStoreSpi) -> Int32 {
  let value = m_key_store_spi__engine_size.invoke_i32_0(self.0)
  value
}

///|
let m_key_store_spi__engine_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineStore", b"(Ljava/security/KeyStore$LoadStoreParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineStore(java.security.KeyStore.LoadStoreParameter)>
pub fn[T : IsKeyStore_LoadStoreParameter] KeyStoreSpi::engine_store(
  self : KeyStoreSpi,
  param : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_store_spi__engine_store.invoke_void_obj(
    self.0,
    param.as_key_store_load_store_parameter().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__engine_store_output_stream_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"engineStore", b"(Ljava/io/OutputStream;[C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#engineStore(java.io.OutputStream,%20char[])>
pub fn KeyStoreSpi::engine_store_output_stream_array_char(
  self : KeyStoreSpi,
  arg0 : @JniRuntime.JObject,
  arg1 : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_store_spi__engine_store_output_stream_array_char.invoke_void_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreSpi#KeyStoreSpi()>
pub fn KeyStoreSpi::new() -> KeyStoreSpi {
  let made = m_key_store_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyStoreSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStoreSpi::cast(obj : T) -> KeyStoreSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
