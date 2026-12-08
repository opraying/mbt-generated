///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream>
/// java: java.io.FileInputStream
pub struct FileInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileInputStream with fn from_jobject(obj) {
  FileInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileInputStream with fn static_class_name() {
  Some(b"java/io/FileInputStream")
}

///|
pub impl Eq for FileInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileInputStream with Eq::{equal, not_equal}

///|
pub extend FileInputStream with Hash::{hash_combine, hash}

///|
pub extend FileInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for FileInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileInputStream {
  fn as_file_input_stream(Self) -> FileInputStream
}

///|
pub impl IsFileInputStream for FileInputStream with fn as_file_input_stream(
  self,
) {
  self
}

///|
pub extend FileInputStream with IsFileInputStream::{as_file_input_stream}

///|
pub impl IsCloseable for FileInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FileInputStream with IsCloseable::{as_closeable}

///|
pub impl IsInputStream for FileInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend FileInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for FileInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FileInputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FileInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileInputStream with @JavaLang.IsObject::{as_object}

///|
let m_file_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#available()>
pub fn FileInputStream::available(
  self : FileInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_file_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file_input_stream__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"getChannel", b"()Ljava/nio/channels/FileChannel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#getChannel()>
pub fn FileInputStream::channel(
  self : FileInputStream,
) -> @JavaNioChannels.FileChannel? {
  let value = m_file_input_stream__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.FileChannel::from_jobject(obj))
  }
}

///|
let m_file_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#close()>
pub fn FileInputStream::close(
  self : FileInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_file_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_input_stream__fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"getFD", b"()Ljava/io/FileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#getFD()>
pub fn FileInputStream::fd(
  self : FileInputStream,
) -> FileDescriptor? raise @JniRuntime.JniError {
  let value = m_file_input_stream__fd.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let m_file_input_stream__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#finalize()>
pub fn FileInputStream::finalize(
  self : FileInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_file_input_stream__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#FileInputStream(java.io.File)>
pub fn[T : IsFile] FileInputStream::new(
  file : T,
) -> FileInputStream raise @JniRuntime.JniError {
  let made = m_file_input_stream__new.invoke_new_obj(
    file.as_file().as_jobject(),
  )
  match made {
    Some(obj) => FileInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_input_stream__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#FileInputStream(java.io.FileDescriptor)>
pub fn[T : IsFileDescriptor] FileInputStream::new_file_descriptor(
  fd_obj : T,
) -> FileInputStream {
  let made = m_file_input_stream__new_file_descriptor.invoke_new_obj(
    fd_obj.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => FileInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_input_stream__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#FileInputStream(java.lang.String)>
pub fn FileInputStream::new_string(
  name : String,
) -> FileInputStream raise @JniRuntime.JniError {
  let args = m_file_input_stream__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_file_input_stream__new_string.invoke_new(args)
  args.drop_locals()
  m_file_input_stream__new_string.release_args()
  match made {
    Some(obj) => FileInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#read()>
pub fn FileInputStream::read(
  self : FileInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_file_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#read(byte[])>
pub fn FileInputStream::read_array_byte(
  self : FileInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_file_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_file_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#read(byte[],%20int,%20int)>
pub fn FileInputStream::read_array_byte_int_int(
  self : FileInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_file_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_file_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_file_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#skip(long)>
pub fn FileInputStream::skip(
  self : FileInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_file_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_file_input_stream__skip.invoke_i64(self.0, args)
  m_file_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileInputStream::cast(
  obj : T,
) -> FileInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn FileInputStream::read_all_bytes(
  self : FileInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn FileInputStream::read_n_bytes(
  self : FileInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn FileInputStream::read_n_bytes_array_byte_int_int(
  self : FileInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn FileInputStream::skip_n_bytes(
  self : FileInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn FileInputStream::mark(self : FileInputStream, readlimit : Int32) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn FileInputStream::reset(
  self : FileInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn FileInputStream::mark_supported(self : FileInputStream) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] FileInputStream::transfer_to(
  self : FileInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
