///|
/// Docs: <https://developer.android.com/reference/java/io/FileReader>
/// java: java.io.FileReader
pub struct FileReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileReader with fn from_jobject(obj) {
  FileReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileReader with fn static_class_name() {
  Some(b"java/io/FileReader")
}

///|
pub impl Eq for FileReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileReader with Eq::{equal, not_equal}

///|
pub extend FileReader with Hash::{hash_combine, hash}

///|
pub extend FileReader with Show::{output, to_string}

///|
pub impl @debug.Debug for FileReader with fn to_repr(self) {
  @debug.Repr::opaque_("FileReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileReader {
  fn as_file_reader(Self) -> FileReader
}

///|
pub impl IsFileReader for FileReader with fn as_file_reader(self) {
  self
}

///|
pub extend FileReader with IsFileReader::{as_file_reader}

///|
pub impl IsCloseable for FileReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FileReader with IsCloseable::{as_closeable}

///|
pub impl IsInputStreamReader for FileReader with fn as_input_stream_reader(self) {
  InputStreamReader::from_jobject(self.0)
}

///|
pub extend FileReader with IsInputStreamReader::{as_input_stream_reader}

///|
pub impl IsReader for FileReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend FileReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for FileReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FileReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FileReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for FileReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend FileReader with @JavaLang.IsReadable::{as_readable}

///|
let m_file_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileReader", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileReader#FileReader(java.io.File)>
pub fn[T : IsFile] FileReader::new(
  file : T,
) -> FileReader raise @JniRuntime.JniError {
  let made = m_file_reader__new.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => FileReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_reader__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileReader", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileReader#FileReader(java.io.File,%20java.nio.charset.Charset)>
pub fn[T0 : IsFile, T1 : @JavaNioCharset.IsCharset] FileReader::new_charset(
  file : T0,
  charset : T1,
) -> FileReader raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_reader__new_charset.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_file_reader__new_charset.invoke_new(args)
  m_file_reader__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileReader::new_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_file_reader__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileReader", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileReader#FileReader(java.io.FileDescriptor)>
pub fn[T : IsFileDescriptor] FileReader::new_file_descriptor(
  fd : T,
) -> FileReader {
  let made = m_file_reader__new_file_descriptor.invoke_new_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => FileReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_reader__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileReader", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileReader#FileReader(java.lang.String)>
pub fn FileReader::new_string(
  file_name : String,
) -> FileReader raise @JniRuntime.JniError {
  let args = m_file_reader__new_string.borrow_args(1)
  args.set_string(0, file_name)
  let made = m_file_reader__new_string.invoke_new(args)
  args.drop_locals()
  m_file_reader__new_string.release_args()
  match made {
    Some(obj) => FileReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_file_reader__new_string_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileReader", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/FileReader#FileReader(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] FileReader::new_string_charset(
  file_name : String,
  charset : T,
) -> FileReader raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_file_reader__new_string_charset.borrow_args(2)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_file_reader__new_string_charset.invoke_new(args)
  args.drop_locals()
  m_file_reader__new_string_charset.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FileReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn FileReader::new_string_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] FileReader::cast(obj : T) -> FileReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#getEncoding()>
pub fn FileReader::encoding(self : FileReader) -> String? {
  self.as_input_stream_reader().encoding()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] FileReader::read_char_buffer(
  self : FileReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read()>
pub fn FileReader::read(self : FileReader) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream_reader().read()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read(char[],%20int,%20int)>
pub fn FileReader::read_array_char_int_int(
  self : FileReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream_reader().read_array_char_int_int(cbuf, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#ready()>
pub fn FileReader::ready(self : FileReader) -> Bool raise @JniRuntime.JniError {
  self.as_input_stream_reader().ready()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#close()>
pub fn FileReader::close(self : FileReader) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream_reader().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn FileReader::read_array_char(
  self : FileReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#skip(long)>
pub fn FileReader::skip(
  self : FileReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().skip(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#markSupported()>
pub fn FileReader::mark_supported(self : FileReader) -> Bool {
  self.as_reader().mark_supported()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#mark(int)>
pub fn FileReader::mark(
  self : FileReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_reader().mark(read_ahead_limit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#reset()>
pub fn FileReader::reset(self : FileReader) -> Unit raise @JniRuntime.JniError {
  self.as_reader().reset()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] FileReader::transfer_to(
  self : FileReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
