///|
/// MemoryFile is a wrapper for `SharedMemory` which can optionally be set to purgeable.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile>
/// java: android.os.MemoryFile
pub struct MemoryFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MemoryFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MemoryFile with fn from_jobject(obj) {
  MemoryFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for MemoryFile with fn static_class_name() {
  Some(b"android/os/MemoryFile")
}

///|
pub impl Eq for MemoryFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MemoryFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MemoryFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MemoryFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MemoryFile with Eq::{equal, not_equal}

///|
pub extend MemoryFile with Hash::{hash_combine, hash}

///|
pub extend MemoryFile with Show::{output, to_string}

///|
pub impl @debug.Debug for MemoryFile with fn to_repr(self) {
  @debug.Repr::opaque_("MemoryFile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MemoryFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsMemoryFile {
  fn as_memory_file(Self) -> MemoryFile
}

///|
pub impl IsMemoryFile for MemoryFile with fn as_memory_file(self) {
  self
}

///|
pub extend MemoryFile with IsMemoryFile::{as_memory_file}

///|
pub impl @JavaLang.IsObject for MemoryFile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MemoryFile with @JavaLang.IsObject::{as_object}

///|
let m_memory_file__allow_purging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"allowPurging", b"(Z)Z", false,
)

///|
/// Enables or disables purging of the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#allowPurging(boolean)>
pub fn MemoryFile::allow_purging(
  self : MemoryFile,
  allow_purging : Bool,
) -> Bool raise @JniRuntime.JniError {
  let args = m_memory_file__allow_purging.borrow_args(1)
  args.set_bool(0, allow_purging)
  let value = m_memory_file__allow_purging.invoke_bool(self.0, args)
  m_memory_file__allow_purging.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_memory_file__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"close", b"()V", false,
)

///|
/// Closes the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#close()>
pub fn MemoryFile::close(self : MemoryFile) -> Unit {
  m_memory_file__close.invoke_void_0(self.0)
}

///|
let m_memory_file__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Creates a new InputStream for reading from the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#getInputStream()>
pub fn MemoryFile::input_stream(self : MemoryFile) -> @JavaIo.InputStream? {
  let value = m_memory_file__input_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_memory_file__is_purging_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"isPurgingAllowed", b"()Z", false,
)

///|
/// Is memory file purging enabled?
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#isPurgingAllowed()>
pub fn MemoryFile::is_purging_allowed(self : MemoryFile) -> Bool {
  let value = m_memory_file__is_purging_allowed.invoke_bool_0(self.0)
  value
}

///|
let m_memory_file__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"length", b"()I", false,
)

///|
/// Returns the length of the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#length()>
pub fn MemoryFile::length(self : MemoryFile) -> Int32 {
  let value = m_memory_file__length.invoke_i32_0(self.0)
  value
}

///|
let m_memory_file__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Allocates a new ashmem region.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#MemoryFile(java.lang.String,%20int)>
pub fn MemoryFile::new(
  name : String,
  length : Int32,
) -> MemoryFile raise @JniRuntime.JniError {
  let args = m_memory_file__new.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, length)
  let made = m_memory_file__new.invoke_new(args)
  args.drop_locals()
  m_memory_file__new.release_args()
  match made {
    Some(obj) => MemoryFile::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_memory_file__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Creates a new OutputStream for writing to the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#getOutputStream()>
pub fn MemoryFile::output_stream(self : MemoryFile) -> @JavaIo.OutputStream? {
  let value = m_memory_file__output_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_memory_file__read_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"readBytes", b"([BIII)I", false,
)

///|
/// Reads bytes from the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#readBytes(byte[],%20int,%20int,%20int)>
pub fn MemoryFile::read_bytes(
  self : MemoryFile,
  buffer : @JniRuntime.JByteArray,
  src_offset : Int32,
  dest_offset : Int32,
  count : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_memory_file__read_bytes.borrow_args(4)
  let held0 = buffer.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, src_offset)
  args.set_i32(2, dest_offset)
  args.set_i32(3, count)
  let value = m_memory_file__read_bytes.invoke_i32(self.0, args)
  m_memory_file__read_bytes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_memory_file__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MemoryFile", b"writeBytes", b"([BIII)V", false,
)

///|
/// Write bytes to the memory file.
/// Docs: <https://developer.android.com/reference/android/os/MemoryFile#writeBytes(byte[],%20int,%20int,%20int)>
pub fn MemoryFile::write_bytes(
  self : MemoryFile,
  buffer : @JniRuntime.JByteArray,
  src_offset : Int32,
  dest_offset : Int32,
  count : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_memory_file__write_bytes.borrow_args(4)
  let held0 = buffer.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, src_offset)
  args.set_i32(2, dest_offset)
  args.set_i32(3, count)
  m_memory_file__write_bytes.invoke_void(self.0, args)
  m_memory_file__write_bytes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MemoryFile::cast(obj : T) -> MemoryFile? {
  @JniRuntime.cast(obj.as_jobject())
}
