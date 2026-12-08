///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream>
/// java: java.io.FileOutputStream
pub struct FileOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileOutputStream with fn from_jobject(obj) {
  FileOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileOutputStream with fn static_class_name() {
  Some(b"java/io/FileOutputStream")
}

///|
pub impl Eq for FileOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileOutputStream with Eq::{equal, not_equal}

///|
pub extend FileOutputStream with Hash::{hash_combine, hash}

///|
pub extend FileOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for FileOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileOutputStream {
  fn as_file_output_stream(Self) -> FileOutputStream
}

///|
pub impl IsFileOutputStream for FileOutputStream with fn as_file_output_stream(
  self,
) {
  self
}

///|
pub extend FileOutputStream with IsFileOutputStream::{as_file_output_stream}

///|
pub impl IsCloseable for FileOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FileOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for FileOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend FileOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for FileOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend FileOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for FileOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FileOutputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FileOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileOutputStream with @JavaLang.IsObject::{as_object}

///|
let m_file_output_stream__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"getChannel", b"()Ljava/nio/channels/FileChannel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getChannel()>
pub fn FileOutputStream::channel(
  self : FileOutputStream,
) -> @JavaNioChannels.FileChannel? {
  let value = m_file_output_stream__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.FileChannel::from_jobject(obj))
  }
}

///|
let m_file_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#close()>
pub fn FileOutputStream::close(
  self : FileOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_file_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_output_stream__fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"getFD", b"()Ljava/io/FileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getFD()>
pub fn FileOutputStream::fd(
  self : FileOutputStream,
) -> FileDescriptor? raise @JniRuntime.JniError {
  let value = m_file_output_stream__fd.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let m_file_output_stream__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#finalize()>
pub fn FileOutputStream::finalize(
  self : FileOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_file_output_stream__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#FileOutputStream(java.io.File)>
pub fn[T : IsFile] FileOutputStream::new(
  file : T,
) -> FileOutputStream raise @JniRuntime.JniError {
  let made = m_file_output_stream__new.invoke_new_obj(
    file.as_file().as_jobject(),
  )
  match made {
    Some(obj) => FileOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_output_stream__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"<init>", b"(Ljava/io/File;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#FileOutputStream(java.io.File,%20boolean)>
pub fn[T : IsFile] FileOutputStream::new_bool(
  file : T,
  append : Bool,
) -> FileOutputStream raise @JniRuntime.JniError {
  let args = m_file_output_stream__new_bool.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, append)
  let made = m_file_output_stream__new_bool.invoke_new(args)
  m_file_output_stream__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FileOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_output_stream__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#FileOutputStream(java.io.FileDescriptor)>
pub fn[T : IsFileDescriptor] FileOutputStream::new_file_descriptor(
  fd_obj : T,
) -> FileOutputStream {
  let made = m_file_output_stream__new_file_descriptor.invoke_new_obj(
    fd_obj.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => FileOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_output_stream__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#FileOutputStream(java.lang.String)>
pub fn FileOutputStream::new_string(
  name : String,
) -> FileOutputStream raise @JniRuntime.JniError {
  let args = m_file_output_stream__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_file_output_stream__new_string.invoke_new(args)
  args.drop_locals()
  m_file_output_stream__new_string.release_args()
  match made {
    Some(obj) => FileOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_output_stream__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"<init>", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#FileOutputStream(java.lang.String,%20boolean)>
pub fn FileOutputStream::new_string_bool(
  name : String,
  append : Bool,
) -> FileOutputStream raise @JniRuntime.JniError {
  let args = m_file_output_stream__new_string_bool.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, append)
  let made = m_file_output_stream__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_file_output_stream__new_string_bool.release_args()
  match made {
    Some(obj) => FileOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(byte[])>
pub fn FileOutputStream::write(
  self : FileOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_file_output_stream__write.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_file_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(int)>
pub fn FileOutputStream::write_int(
  self : FileOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_file_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_file_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(byte[],%20int,%20int)>
pub fn FileOutputStream::write_int_int(
  self : FileOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_file_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] FileOutputStream::cast(
  obj : T,
) -> FileOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#flush()>
pub fn FileOutputStream::flush(
  self : FileOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().flush()
}
