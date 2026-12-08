///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore>
/// java: java.security.KeyStore
pub struct KeyStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore with fn from_jobject(obj) {
  KeyStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore with fn static_class_name() {
  Some(b"java/security/KeyStore")
}

///|
pub impl Eq for KeyStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore with Eq::{equal, not_equal}

///|
pub extend KeyStore with Hash::{hash_combine, hash}

///|
pub extend KeyStore with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore with fn to_repr(self) {
  @debug.Repr::opaque_("KeyStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore {
  fn as_key_store(Self) -> KeyStore
}

///|
pub impl IsKeyStore for KeyStore with fn as_key_store(self) {
  self
}

///|
pub extend KeyStore with IsKeyStore::{as_key_store}

///|
pub fn KeyStore::as_object(self : KeyStore) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store__aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"aliases", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#aliases()>
pub fn KeyStore::aliases(
  self : KeyStore,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_key_store__aliases.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store__contains_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"containsAlias", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#containsAlias(java.lang.String)>
pub fn KeyStore::contains_alias(
  self : KeyStore,
  alias_ : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_key_store__contains_alias.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__contains_alias.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store__contains_alias.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__default_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getDefaultType", b"()Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getDefaultType()>
pub fn KeyStore::default_type() -> String? {
  let value = m_key_store__default_type.invoke_static_string_0()
  value
}

///|
let m_key_store__delete_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"deleteEntry", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#deleteEntry(java.lang.String)>
pub fn KeyStore::delete_entry(
  self : KeyStore,
  alias_ : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store__delete_entry.borrow_args(1)
  args.set_string(0, alias_)
  m_key_store__delete_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store__delete_entry.release_args()
  @JniRuntime.check_jni()
}

///|
let m_key_store__entry_instance_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"entryInstanceOf", b"(Ljava/lang/String;Ljava/lang/Class;)Z",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<+Ljava/security/KeyStore$Entry;>;)Z
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#entryInstanceOf(java.lang.String,%20java.lang.Class)>
pub fn KeyStore::entry_instance_of(
  self : KeyStore,
  alias_ : String,
  entry_class : @JniRuntime.JObject,
) -> Bool raise @JniRuntime.JniError {
  let args = m_key_store__entry_instance_of.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = entry_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__entry_instance_of.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store__entry_instance_of.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__get_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getCertificate", b"(Ljava/lang/String;)Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getCertificate(java.lang.String)>
pub fn KeyStore::get_certificate(
  self : KeyStore,
  alias_ : String,
) -> @JavaSecurityCert.Certificate? raise @JniRuntime.JniError {
  let args = m_key_store__get_certificate.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__get_certificate.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store__get_certificate.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.Certificate::from_jobject(obj))
  }
}

///|
let m_key_store__get_certificate_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getCertificateAlias", b"(Ljava/security/cert/Certificate;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getCertificateAlias(java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStore::get_certificate_alias(
  self : KeyStore,
  cert : T,
) -> String? raise @JniRuntime.JniError {
  let value = m_key_store__get_certificate_alias.invoke_string_obj(
    self.0,
    cert.as_certificate().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__get_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getCertificateChain", b"(Ljava/lang/String;)[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getCertificateChain(java.lang.String)>
pub fn KeyStore::get_certificate_chain(
  self : KeyStore,
  alias_ : String,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let args = m_key_store__get_certificate_chain.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__get_certificate_chain.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store__get_certificate_chain.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_store__get_creation_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getCreationDate", b"(Ljava/lang/String;)Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getCreationDate(java.lang.String)>
pub fn KeyStore::get_creation_date(
  self : KeyStore,
  alias_ : String,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_key_store__get_creation_date.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__get_creation_date.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store__get_creation_date.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store__get_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getEntry", b"(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getEntry(java.lang.String,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T : IsKeyStore_ProtectionParameter] KeyStore::get_entry(
  self : KeyStore,
  alias_ : String,
  prot_param : T,
) -> KeyStore_Entry? raise @JniRuntime.JniError {
  let args = m_key_store__get_entry.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = prot_param.as_key_store_protection_parameter().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__get_entry.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store__get_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore_Entry::from_jobject(obj))
  }
}

///|
let m_key_store__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getInstance", b"(Ljava/lang/String;)Ljava/security/KeyStore;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getInstance(java.lang.String)>
pub fn KeyStore::get_instance(
  type_ : String,
) -> KeyStore? raise @JniRuntime.JniError {
  let args = m_key_store__get_instance.borrow_args(1)
  args.set_string(0, type_)
  let value = m_key_store__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_store__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
let m_key_store__get_instance_file_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getInstance", b"(Ljava/io/File;[C)Ljava/security/KeyStore;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getInstance(java.io.File,%20char[])>
pub fn KeyStore::get_instance_file_array_char(
  file : @JniRuntime.JObject,
  password : @JniRuntime.JCharArray,
) -> KeyStore? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_key_store__get_instance_file_array_char.borrow_args(2)
  let held0 = file.as_jobject()
  args.set_obj(0, held0)
  let held1 = password.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__get_instance_file_array_char.invoke_static_obj(args)
  m_key_store__get_instance_file_array_char.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
pub fn KeyStore::get_instance_file_array_char_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_key_store__get_instance_file_load_store_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getInstance", b"(Ljava/io/File;Ljava/security/KeyStore$LoadStoreParameter;)Ljava/security/KeyStore;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getInstance(java.io.File,%20java.security.KeyStore.LoadStoreParameter)>
pub fn[T : IsKeyStore_LoadStoreParameter] KeyStore::get_instance_file_load_store_parameter(
  file : @JniRuntime.JObject,
  param : T,
) -> KeyStore? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_key_store__get_instance_file_load_store_parameter.borrow_args(2)
  let held0 = file.as_jobject()
  args.set_obj(0, held0)
  let held1 = param.as_key_store_load_store_parameter().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__get_instance_file_load_store_parameter.invoke_static_obj(
    args,
  )
  m_key_store__get_instance_file_load_store_parameter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
pub fn KeyStore::get_instance_file_load_store_parameter_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_key_store__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/KeyStore;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] KeyStore::get_instance_provider(
  type_ : String,
  provider : T,
) -> KeyStore? raise @JniRuntime.JniError {
  let args = m_key_store__get_instance_provider.borrow_args(2)
  args.set_string(0, type_)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_key_store__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
let m_key_store__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyStore;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyStore::get_instance_string(
  type_ : String,
  provider : String,
) -> KeyStore? raise @JniRuntime.JniError {
  let args = m_key_store__get_instance_string.borrow_args(2)
  args.set_string(0, type_)
  args.set_string(1, provider)
  let value = m_key_store__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_store__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyStore::from_jobject(obj))
  }
}

///|
let m_key_store__get_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getKey", b"(Ljava/lang/String;[C)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getKey(java.lang.String,%20char[])>
pub fn KeyStore::get_key(
  self : KeyStore,
  alias_ : String,
  password : @JniRuntime.JCharArray,
) -> Key? raise @JniRuntime.JniError {
  let args = m_key_store__get_key.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = password.as_jobject()
  args.set_obj(1, held1)
  let value = m_key_store__get_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_store__get_key.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Key::from_jobject(obj))
  }
}

///|
let m_key_store__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getType()>
pub fn KeyStore::get_type(self : KeyStore) -> String? {
  let value = m_key_store__get_type.invoke_string_0(self.0)
  value
}

///|
let m_key_store__is_certificate_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"isCertificateEntry", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#isCertificateEntry(java.lang.String)>
pub fn KeyStore::is_certificate_entry(
  self : KeyStore,
  alias_ : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_key_store__is_certificate_entry.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__is_certificate_entry.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store__is_certificate_entry.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__is_key_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"isKeyEntry", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#isKeyEntry(java.lang.String)>
pub fn KeyStore::is_key_entry(
  self : KeyStore,
  alias_ : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_key_store__is_key_entry.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_key_store__is_key_entry.invoke_bool(self.0, args)
  args.drop_locals()
  m_key_store__is_key_entry.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"load", b"(Ljava/security/KeyStore$LoadStoreParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#load(java.security.KeyStore.LoadStoreParameter)>
pub fn[T : IsKeyStore_LoadStoreParameter] KeyStore::load(
  self : KeyStore,
  param : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_store__load.invoke_void_obj(
    self.0,
    param.as_key_store_load_store_parameter().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store__load_input_stream_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"load", b"(Ljava/io/InputStream;[C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#load(java.io.InputStream,%20char[])>
pub fn KeyStore::load_input_stream_array_char(
  self : KeyStore,
  stream : @JniRuntime.JObject,
  password : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_store__load_input_stream_array_char.invoke_void_obj_obj(
    self.0,
    stream.as_jobject(),
    password.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"<init>", b"(Ljava/security/KeyStoreSpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#KeyStore(java.security.KeyStoreSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsKeyStoreSpi, T1 : IsProvider] KeyStore::new(
  key_store_spi : T0,
  provider : T1,
  type_ : String,
) -> KeyStore {
  let args = m_key_store__new.borrow_args(3)
  let held0 = key_store_spi.as_key_store_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, type_)
  let made = m_key_store__new.invoke_new(args)
  args.drop_locals()
  m_key_store__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyStore::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#getProvider()>
pub fn KeyStore::provider(self : KeyStore) -> Provider? {
  let value = m_key_store__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_key_store__set_certificate_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"setCertificateEntry", b"(Ljava/lang/String;Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#setCertificateEntry(java.lang.String,%20java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStore::set_certificate_entry(
  self : KeyStore,
  alias_ : String,
  cert : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store__set_certificate_entry.borrow_args(2)
  args.set_string(0, alias_)
  let held1 = cert.as_certificate().as_jobject()
  args.set_obj(1, held1)
  m_key_store__set_certificate_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store__set_certificate_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_key_store__set_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"setEntry", b"(Ljava/lang/String;Ljava/security/KeyStore$Entry;Ljava/security/KeyStore$ProtectionParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#setEntry(java.lang.String,%20java.security.KeyStore.Entry,%20java.security.KeyStore.ProtectionParameter)>
pub fn[T1 : IsKeyStore_Entry, T2 : IsKeyStore_ProtectionParameter] KeyStore::set_entry(
  self : KeyStore,
  alias_ : String,
  entry : T1,
  prot_param : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store__set_entry.borrow_args(3)
  args.set_string(0, alias_)
  let held1 = entry.as_key_store_entry().as_jobject()
  args.set_obj(1, held1)
  let held2 = prot_param.as_key_store_protection_parameter().as_jobject()
  args.set_obj(2, held2)
  m_key_store__set_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store__set_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_key_store__set_key_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"setKeyEntry", b"(Ljava/lang/String;[B[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#setKeyEntry(java.lang.String,%20byte[],%20java.security.cert.Certificate[])>
pub fn KeyStore::set_key_entry(
  self : KeyStore,
  alias_ : String,
  key : @JniRuntime.JByteArray,
  chain : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store__set_key_entry.borrow_args(3)
  args.set_string(0, alias_)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let held2 = chain.as_jobject()
  args.set_obj(2, held2)
  m_key_store__set_key_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_key_store__set_key_entry.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_key_store__set_key_entry_key_array_char_array_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"setKeyEntry", b"(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#setKeyEntry(java.lang.String,%20java.security.Key,%20char[],%20java.security.cert.Certificate[])>
pub fn[T : IsKey] KeyStore::set_key_entry_key_array_char_array_certificate(
  self : KeyStore,
  alias_ : String,
  key : T,
  password : @JniRuntime.JCharArray,
  chain : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> Unit raise @JniRuntime.JniError {
  let args = m_key_store__set_key_entry_key_array_char_array_certificate.borrow_args(
    4,
  )
  args.set_string(0, alias_)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = password.as_jobject()
  args.set_obj(2, held2)
  let held3 = chain.as_jobject()
  args.set_obj(3, held3)
  m_key_store__set_key_entry_key_array_char_array_certificate.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_store__set_key_entry_key_array_char_array_certificate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_key_store__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#size()>
pub fn KeyStore::size(self : KeyStore) -> Int32 raise @JniRuntime.JniError {
  let value = m_key_store__size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_key_store__store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"store", b"(Ljava/security/KeyStore$LoadStoreParameter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#store(java.security.KeyStore.LoadStoreParameter)>
pub fn[T : IsKeyStore_LoadStoreParameter] KeyStore::store(
  self : KeyStore,
  param : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_store__store.invoke_void_obj(
    self.0,
    param.as_key_store_load_store_parameter().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_store__store_output_stream_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore", b"store", b"(Ljava/io/OutputStream;[C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore#store(java.io.OutputStream,%20char[])>
pub fn KeyStore::store_output_stream_array_char(
  self : KeyStore,
  stream : @JniRuntime.JObject,
  password : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_store__store_output_stream_array_char.invoke_void_obj_obj(
    self.0,
    stream.as_jobject(),
    password.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore::cast(obj : T) -> KeyStore? {
  @JniRuntime.cast(obj.as_jobject())
}
