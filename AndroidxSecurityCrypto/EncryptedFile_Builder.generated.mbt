///|
/// Builder class to configure EncryptedFile
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder>
/// java: androidx.security.crypto.EncryptedFile$Builder
pub struct EncryptedFile_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_Builder with fn from_jobject(
  obj,
) {
  EncryptedFile_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_Builder with fn static_class_name() {
  Some(b"androidx/security/crypto/EncryptedFile$Builder")
}

///|
pub impl Eq for EncryptedFile_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedFile_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedFile_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedFile_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedFile_Builder with Eq::{equal, not_equal}

///|
pub extend EncryptedFile_Builder with Hash::{hash_combine, hash}

///|
pub extend EncryptedFile_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for EncryptedFile_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncryptedFile_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedFile_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncryptedFile_Builder {
  fn as_encrypted_file_builder(Self) -> EncryptedFile_Builder
}

///|
pub impl IsEncryptedFile_Builder for EncryptedFile_Builder with fn as_encrypted_file_builder(
  self,
) {
  self
}

///|
pub extend EncryptedFile_Builder with IsEncryptedFile_Builder::{
  as_encrypted_file_builder,
}

///|
pub impl @JavaLang.IsObject for EncryptedFile_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedFile_Builder with @JavaLang.IsObject::{as_object}

///|
let m_encrypted_file_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$Builder", b"build", b"()Landroidx/security/crypto/EncryptedFile;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder#build()>
pub fn EncryptedFile_Builder::build(
  self : EncryptedFile_Builder,
) -> EncryptedFile raise @JniRuntime.JniError {
  let value = m_encrypted_file_builder__build.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      EncryptedFile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EncryptedFile::from_jobject(obj)
  }
}

///|
let m_encrypted_file_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$Builder", b"<init>", b"(Landroid/content/Context;Ljava/io/File;Landroidx/security/crypto/MasterKey;Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;)V",
  false,
)

///|
/// Builder for an EncryptedFile.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder#Builder(android.content.Context,%20java.io.File,%20androidx.security.crypto.MasterKey,%20androidx.security.crypto.EncryptedFile.FileEncryptionScheme)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaIo.IsFile,
  T2 : IsMasterKey,
  T3 : IsEncryptedFile_FileEncryptionScheme,
] EncryptedFile_Builder::new(
  context : T0,
  file : T1,
  master_key : T2,
  file_encryption_scheme : T3,
) -> EncryptedFile_Builder {
  let args = m_encrypted_file_builder__new.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = file.as_file().as_jobject()
  args.set_obj(1, held1)
  let held2 = master_key.as_master_key().as_jobject()
  args.set_obj(2, held2)
  let held3 = file_encryption_scheme
    .as_encrypted_file_file_encryption_scheme()
    .as_jobject()
  args.set_obj(3, held3)
  let made = m_encrypted_file_builder__new.invoke_new(args)
  m_encrypted_file_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => EncryptedFile_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EncryptedFile_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_encrypted_file_builder__new_file_context_string_file_encryption_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$Builder", b"<init>", b"(Ljava/io/File;Landroid/content/Context;Ljava/lang/String;Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;)V",
  false,
)

///|
/// Builder for an EncryptedFile.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder#Builder(java.io.File,%20android.content.Context,%20java.lang.String,%20androidx.security.crypto.EncryptedFile.FileEncryptionScheme)>
pub fn[
  T0 : @JavaIo.IsFile,
  T1 : @AndroidContent.IsContext,
  T3 : IsEncryptedFile_FileEncryptionScheme,
] EncryptedFile_Builder::new_file_context_string_file_encryption_scheme(
  file : T0,
  context : T1,
  master_key_alias : String,
  file_encryption_scheme : T3,
) -> EncryptedFile_Builder {
  let args = m_encrypted_file_builder__new_file_context_string_file_encryption_scheme.borrow_args(
    4,
  )
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, master_key_alias)
  let held3 = file_encryption_scheme
    .as_encrypted_file_file_encryption_scheme()
    .as_jobject()
  args.set_obj(3, held3)
  let made = m_encrypted_file_builder__new_file_context_string_file_encryption_scheme.invoke_new(
    args,
  )
  args.drop_locals()
  m_encrypted_file_builder__new_file_context_string_file_encryption_scheme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => EncryptedFile_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EncryptedFile_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_encrypted_file_builder__set_keyset_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$Builder", b"setKeysetAlias", b"(Ljava/lang/String;)Landroidx/security/crypto/EncryptedFile$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder#setKeysetAlias(java.lang.String)>
pub fn EncryptedFile_Builder::set_keyset_alias(
  self : EncryptedFile_Builder,
  keyset_alias : String,
) -> EncryptedFile_Builder {
  let args = m_encrypted_file_builder__set_keyset_alias.borrow_args(1)
  args.set_string(0, keyset_alias)
  let value = m_encrypted_file_builder__set_keyset_alias.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_file_builder__set_keyset_alias.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      EncryptedFile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EncryptedFile_Builder::from_jobject(obj)
  }
}

///|
let m_encrypted_file_builder__set_keyset_pref_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$Builder", b"setKeysetPrefName", b"(Ljava/lang/String;)Landroidx/security/crypto/EncryptedFile$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.Builder#setKeysetPrefName(java.lang.String)>
pub fn EncryptedFile_Builder::set_keyset_pref_name(
  self : EncryptedFile_Builder,
  keyset_pref_name : String,
) -> EncryptedFile_Builder {
  let args = m_encrypted_file_builder__set_keyset_pref_name.borrow_args(1)
  args.set_string(0, keyset_pref_name)
  let value = m_encrypted_file_builder__set_keyset_pref_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_file_builder__set_keyset_pref_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      EncryptedFile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EncryptedFile_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedFile_Builder::cast(
  obj : T,
) -> EncryptedFile_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
