///|
/// Class used to create and read encrypted files.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile>
/// java: androidx.security.crypto.EncryptedFile
pub struct EncryptedFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncryptedFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile with fn from_jobject(obj) {
  EncryptedFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile with fn static_class_name() {
  Some(b"androidx/security/crypto/EncryptedFile")
}

///|
pub impl Eq for EncryptedFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedFile with Eq::{equal, not_equal}

///|
pub extend EncryptedFile with Hash::{hash_combine, hash}

///|
pub extend EncryptedFile with Show::{output, to_string}

///|
pub impl @debug.Debug for EncryptedFile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncryptedFile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncryptedFile {
  fn as_encrypted_file(Self) -> EncryptedFile
}

///|
pub impl IsEncryptedFile for EncryptedFile with fn as_encrypted_file(self) {
  self
}

///|
pub extend EncryptedFile with IsEncryptedFile::{as_encrypted_file}

///|
pub impl @JavaLang.IsObject for EncryptedFile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedFile with @JavaLang.IsObject::{as_object}

///|
let m_encrypted_file__open_file_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile", b"openFileInput", b"()Ljava/io/FileInputStream;",
  false,
)

///|
/// Opens a FileInputStream that reads encrypted files based on the previous settings.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile#openFileInput()>
pub fn EncryptedFile::open_file_input(
  self : EncryptedFile,
) -> @JavaIo.FileInputStream raise @JniRuntime.JniError {
  let value = m_encrypted_file__open_file_input.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.FileInputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.FileInputStream::from_jobject(obj)
  }
}

///|
let m_encrypted_file__open_file_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile", b"openFileOutput", b"()Ljava/io/FileOutputStream;",
  false,
)

///|
/// Opens a FileOutputStream for writing that automatically encrypts the data based on the provided settings.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile#openFileOutput()>
pub fn EncryptedFile::open_file_output(
  self : EncryptedFile,
) -> @JavaIo.FileOutputStream raise @JniRuntime.JniError {
  let value = m_encrypted_file__open_file_output.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.FileOutputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.FileOutputStream::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedFile::cast(
  obj : T,
) -> EncryptedFile? {
  @JniRuntime.cast(obj.as_jobject())
}
