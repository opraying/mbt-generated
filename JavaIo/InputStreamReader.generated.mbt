///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader>
/// java: java.io.InputStreamReader
pub struct InputStreamReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputStreamReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputStreamReader with fn from_jobject(obj) {
  InputStreamReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputStreamReader with fn static_class_name() {
  Some(b"java/io/InputStreamReader")
}

///|
pub impl Eq for InputStreamReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputStreamReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputStreamReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputStreamReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputStreamReader with Eq::{equal, not_equal}

///|
pub extend InputStreamReader with Hash::{hash_combine, hash}

///|
pub extend InputStreamReader with Show::{output, to_string}

///|
pub impl @debug.Debug for InputStreamReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputStreamReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputStreamReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputStreamReader {
  fn as_input_stream_reader(Self) -> InputStreamReader
}

///|
pub impl IsInputStreamReader for InputStreamReader with fn as_input_stream_reader(
  self,
) {
  self
}

///|
pub extend InputStreamReader with IsInputStreamReader::{as_input_stream_reader}

///|
pub impl IsCloseable for InputStreamReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend InputStreamReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for InputStreamReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend InputStreamReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for InputStreamReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend InputStreamReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for InputStreamReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputStreamReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for InputStreamReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend InputStreamReader with @JavaLang.IsReadable::{as_readable}

///|
let m_input_stream_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#close()>
pub fn InputStreamReader::close(
  self : InputStreamReader,
) -> Unit raise @JniRuntime.JniError {
  m_input_stream_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_input_stream_reader__encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"getEncoding", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#getEncoding()>
pub fn InputStreamReader::encoding(self : InputStreamReader) -> String? {
  let value = m_input_stream_reader__encoding.invoke_string_0(self.0)
  value
}

///|
let m_input_stream_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#InputStreamReader(java.io.InputStream)>
pub fn[T : IsInputStream] InputStreamReader::new(in_ : T) -> InputStreamReader {
  let made = m_input_stream_reader__new.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => InputStreamReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputStreamReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_stream_reader__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"<init>", b"(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#InputStreamReader(java.io.InputStream,%20java.nio.charset.Charset)>
pub fn[T0 : IsInputStream, T1 : @JavaNioCharset.IsCharset] InputStreamReader::new_charset(
  in_ : T0,
  cs : T1,
) -> InputStreamReader {
  let args = m_input_stream_reader__new_charset.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_input_stream_reader__new_charset.invoke_new(args)
  m_input_stream_reader__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputStreamReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputStreamReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_stream_reader__new_charset_decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"<init>", b"(Ljava/io/InputStream;Ljava/nio/charset/CharsetDecoder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#InputStreamReader(java.io.InputStream,%20java.nio.charset.CharsetDecoder)>
pub fn[T0 : IsInputStream, T1 : @JavaNioCharset.IsCharsetDecoder] InputStreamReader::new_charset_decoder(
  in_ : T0,
  dec : T1,
) -> InputStreamReader {
  let args = m_input_stream_reader__new_charset_decoder.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = dec.as_charset_decoder().as_jobject()
  args.set_obj(1, held1)
  let made = m_input_stream_reader__new_charset_decoder.invoke_new(args)
  m_input_stream_reader__new_charset_decoder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputStreamReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputStreamReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_stream_reader__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"<init>", b"(Ljava/io/InputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#InputStreamReader(java.io.InputStream,%20java.lang.String)>
pub fn[T : IsInputStream] InputStreamReader::new_string(
  in_ : T,
  charset_name : String,
) -> InputStreamReader raise @JniRuntime.JniError {
  let args = m_input_stream_reader__new_string.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_input_stream_reader__new_string.invoke_new(args)
  args.drop_locals()
  m_input_stream_reader__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InputStreamReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_input_stream_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read()>
pub fn InputStreamReader::read(
  self : InputStreamReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_input_stream_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read(char[],%20int,%20int)>
pub fn InputStreamReader::read_array_char_int_int(
  self : InputStreamReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_input_stream_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_input_stream_reader__read_array_char_int_int.invoke_i32(
    self.0,
    args,
  )
  m_input_stream_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream_reader__read_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"read", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] InputStreamReader::read_char_buffer(
  self : InputStreamReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_input_stream_reader__read_char_buffer.invoke_i32_obj(
    self.0,
    target.as_char_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStreamReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStreamReader#ready()>
pub fn InputStreamReader::ready(
  self : InputStreamReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_input_stream_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InputStreamReader::cast(
  obj : T,
) -> InputStreamReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn InputStreamReader::read_array_char(
  self : InputStreamReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#skip(long)>
pub fn InputStreamReader::skip(
  self : InputStreamReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().skip(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#markSupported()>
pub fn InputStreamReader::mark_supported(self : InputStreamReader) -> Bool {
  self.as_reader().mark_supported()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#mark(int)>
pub fn InputStreamReader::mark(
  self : InputStreamReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_reader().mark(read_ahead_limit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#reset()>
pub fn InputStreamReader::reset(
  self : InputStreamReader,
) -> Unit raise @JniRuntime.JniError {
  self.as_reader().reset()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] InputStreamReader::transfer_to(
  self : InputStreamReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
