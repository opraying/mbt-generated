///|
/// Helper class for performing atomic operations on a file by writing to a new file and renaming it into the place of the original file after the write has successfully completed.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile>
/// java: android.util.AtomicFile
pub struct AtomicFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AtomicFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AtomicFile with fn from_jobject(obj) {
  AtomicFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for AtomicFile with fn static_class_name() {
  Some(b"android/util/AtomicFile")
}

///|
pub impl Eq for AtomicFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AtomicFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AtomicFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicFile with Eq::{equal, not_equal}

///|
pub extend AtomicFile with Hash::{hash_combine, hash}

///|
pub extend AtomicFile with Show::{output, to_string}

///|
pub impl @debug.Debug for AtomicFile with fn to_repr(self) {
  @debug.Repr::opaque_("AtomicFile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AtomicFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicFile {
  fn as_atomic_file(Self) -> AtomicFile
}

///|
pub impl IsAtomicFile for AtomicFile with fn as_atomic_file(self) {
  self
}

///|
pub extend AtomicFile with IsAtomicFile::{as_atomic_file}

///|
pub impl @JavaLang.IsObject for AtomicFile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AtomicFile with @JavaLang.IsObject::{as_object}

///|
let m_atomic_file__base_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"getBaseFile", b"()Ljava/io/File;", false,
)

///|
/// Return the path to the base file.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#getBaseFile()>
pub fn AtomicFile::base_file(self : AtomicFile) -> @JavaIo.File? {
  let value = m_atomic_file__base_file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_atomic_file__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"delete", b"()V", false,
)

///|
/// Delete the atomic file.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#delete()>
pub fn AtomicFile::delete(self : AtomicFile) -> Unit {
  m_atomic_file__delete.invoke_void_0(self.0)
}

///|
let m_atomic_file__fail_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"failWrite", b"(Ljava/io/FileOutputStream;)V", false,
)

///|
/// Call when you have failed for some reason at writing to the stream returned by `#startWrite()`.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#failWrite(java.io.FileOutputStream)>
pub fn[T : @JavaIo.IsFileOutputStream] AtomicFile::fail_write(
  self : AtomicFile,
  str : T,
) -> Unit {
  m_atomic_file__fail_write.invoke_void_obj(
    self.0,
    str.as_file_output_stream().as_jobject(),
  )
}

///|
let m_atomic_file__finish_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"finishWrite", b"(Ljava/io/FileOutputStream;)V", false,
)

///|
/// Call when you have successfully finished writing to the stream returned by `#startWrite()`.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#finishWrite(java.io.FileOutputStream)>
pub fn[T : @JavaIo.IsFileOutputStream] AtomicFile::finish_write(
  self : AtomicFile,
  str : T,
) -> Unit {
  m_atomic_file__finish_write.invoke_void_obj(
    self.0,
    str.as_file_output_stream().as_jobject(),
  )
}

///|
let m_atomic_file__last_modified_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"getLastModifiedTime", b"()J", false,
)

///|
/// Gets the last modified time of the atomic file.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#getLastModifiedTime()>
pub fn AtomicFile::last_modified_time(
  self : AtomicFile,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_atomic_file__last_modified_time.invoke_i64_0(self.0)
  value
}

///|
pub fn AtomicFile::last_modified_time_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_atomic_file__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Create a new AtomicFile for a file located at the given File path.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#AtomicFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] AtomicFile::new(base_name : T) -> AtomicFile {
  let made = m_atomic_file__new.invoke_new_obj(base_name.as_file().as_jobject())
  match made {
    Some(obj) => AtomicFile::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AtomicFile::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_atomic_file__open_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"openRead", b"()Ljava/io/FileInputStream;", false,
)

///|
/// Open the atomic file for reading.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#openRead()>
pub fn AtomicFile::open_read(
  self : AtomicFile,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  let value = m_atomic_file__open_read.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileInputStream::from_jobject(obj))
  }
}

///|
let m_atomic_file__read_fully : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"readFully", b"()[B", false,
)

///|
/// A convenience for `#openRead()` that also reads all of the file contents into a byte array which is returned.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#readFully()>
pub fn AtomicFile::read_fully(
  self : AtomicFile,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_atomic_file__read_fully.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_atomic_file__start_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"startWrite", b"()Ljava/io/FileOutputStream;", false,
)

///|
/// Start a new write operation on the file.
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#startWrite()>
pub fn AtomicFile::start_write(
  self : AtomicFile,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  let value = m_atomic_file__start_write.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileOutputStream::from_jobject(obj))
  }
}

///|
let m_atomic_file__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AtomicFile", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/AtomicFile#toString()>
pub fn AtomicFile::to_string_(self : AtomicFile) -> String? {
  let value = m_atomic_file__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AtomicFile::cast(obj : T) -> AtomicFile? {
  @JniRuntime.cast(obj.as_jobject())
}
