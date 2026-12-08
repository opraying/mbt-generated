///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter>
/// java: java.io.FileWriter
pub struct FileWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileWriter with fn from_jobject(obj) {
  FileWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileWriter with fn static_class_name() {
  Some(b"java/io/FileWriter")
}

///|
pub impl Eq for FileWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileWriter with Eq::{equal, not_equal}

///|
pub extend FileWriter with Hash::{hash_combine, hash}

///|
pub extend FileWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for FileWriter with fn to_repr(self) {
  @debug.Repr::opaque_("FileWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileWriter {
  fn as_file_writer(Self) -> FileWriter
}

///|
pub impl IsFileWriter for FileWriter with fn as_file_writer(self) {
  self
}

///|
pub extend FileWriter with IsFileWriter::{as_file_writer}

///|
pub impl IsCloseable for FileWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FileWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for FileWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend FileWriter with IsFlushable::{as_flushable}

///|
pub impl IsOutputStreamWriter for FileWriter with fn as_output_stream_writer(
  self,
) {
  OutputStreamWriter::from_jobject(self.0)
}

///|
pub extend FileWriter with IsOutputStreamWriter::{as_output_stream_writer}

///|
pub impl IsWriter for FileWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend FileWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for FileWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend FileWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for FileWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FileWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FileWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileWriter with @JavaLang.IsObject::{as_object}

///|
let m_file_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.io.File)>
pub fn[T : IsFile] FileWriter::new(
  file : T,
) -> FileWriter raise @JniRuntime.JniError {
  let made = m_file_writer__new.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_writer__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/io/File;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.io.File,%20boolean)>
pub fn[T : IsFile] FileWriter::new_bool(
  file : T,
  append : Bool,
) -> FileWriter raise @JniRuntime.JniError {
  let args = m_file_writer__new_bool.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, append)
  let made = m_file_writer__new_bool.invoke_new(args)
  m_file_writer__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_writer__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.io.File,%20java.nio.charset.Charset)>
pub fn[T0 : IsFile, T1 : @JavaNioCharset.IsCharset] FileWriter::new_charset(
  file : T0,
  charset : T1,
) -> FileWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_writer__new_charset.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_file_writer__new_charset.invoke_new(args)
  m_file_writer__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileWriter::new_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_file_writer__new_charset_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;Z)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.io.File,%20java.nio.charset.Charset,%20boolean)>
pub fn[T0 : IsFile, T1 : @JavaNioCharset.IsCharset] FileWriter::new_charset_bool(
  file : T0,
  charset : T1,
  append : Bool,
) -> FileWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_writer__new_charset_bool.borrow_args(3)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, append)
  let made = m_file_writer__new_charset_bool.invoke_new(args)
  m_file_writer__new_charset_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileWriter::new_charset_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_file_writer__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.io.FileDescriptor)>
pub fn[T : IsFileDescriptor] FileWriter::new_file_descriptor(
  fd : T,
) -> FileWriter {
  let made = m_file_writer__new_file_descriptor.invoke_new_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_writer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.lang.String)>
pub fn FileWriter::new_string(
  file_name : String,
) -> FileWriter raise @JniRuntime.JniError {
  let args = m_file_writer__new_string.borrow_args(1)
  args.set_string(0, file_name)
  let made = m_file_writer__new_string.invoke_new(args)
  args.drop_locals()
  m_file_writer__new_string.release_args()
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_writer__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.lang.String,%20boolean)>
pub fn FileWriter::new_string_bool(
  file_name : String,
  append : Bool,
) -> FileWriter raise @JniRuntime.JniError {
  let args = m_file_writer__new_string_bool.borrow_args(2)
  args.set_string(0, file_name)
  args.set_bool(1, append)
  let made = m_file_writer__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_file_writer__new_string_bool.release_args()
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_writer__new_string_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] FileWriter::new_string_charset(
  file_name : String,
  charset : T,
) -> FileWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_writer__new_string_charset.borrow_args(2)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_file_writer__new_string_charset.invoke_new(args)
  args.drop_locals()
  m_file_writer__new_string_charset.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileWriter::new_string_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_file_writer__new_string_charset_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileWriter", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;Z)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileWriter#FileWriter(java.lang.String,%20java.nio.charset.Charset,%20boolean)>
pub fn[T : @JavaNioCharset.IsCharset] FileWriter::new_string_charset_bool(
  file_name : String,
  charset : T,
  append : Bool,
) -> FileWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_writer__new_string_charset_bool.borrow_args(3)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, append)
  let made = m_file_writer__new_string_charset_bool.invoke_new(args)
  args.drop_locals()
  m_file_writer__new_string_charset_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileWriter::new_string_charset_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] FileWriter::cast(obj : T) -> FileWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#getEncoding()>
pub fn FileWriter::encoding(self : FileWriter) -> String? {
  self.as_output_stream_writer().encoding()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(int)>
pub fn FileWriter::write_int(
  self : FileWriter,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream_writer().write_int(c)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(char[],%20int,%20int)>
pub fn FileWriter::write_array_char_int_int(
  self : FileWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream_writer().write_array_char_int_int(cbuf, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(java.lang.String,%20int,%20int)>
pub fn FileWriter::write_int_int(
  self : FileWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream_writer().write_int_int(str, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] FileWriter::append_int_int(
  self : FileWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  self.as_output_stream_writer().append_int_int(csq, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FileWriter::append(
  self : FileWriter,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  self.as_output_stream_writer().append(csq)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#flush()>
pub fn FileWriter::flush(self : FileWriter) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream_writer().flush()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#close()>
pub fn FileWriter::close(self : FileWriter) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream_writer().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn FileWriter::write_array_char(
  self : FileWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn FileWriter::write(
  self : FileWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn FileWriter::append_char(
  self : FileWriter,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_char(c)
}
