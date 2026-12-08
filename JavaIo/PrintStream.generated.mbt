///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream>
/// java: java.io.PrintStream
pub struct PrintStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrintStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrintStream with fn from_jobject(obj) {
  PrintStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrintStream with fn static_class_name() {
  Some(b"java/io/PrintStream")
}

///|
pub impl Eq for PrintStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrintStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrintStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrintStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrintStream with Eq::{equal, not_equal}

///|
pub extend PrintStream with Hash::{hash_combine, hash}

///|
pub extend PrintStream with Show::{output, to_string}

///|
pub impl @debug.Debug for PrintStream with fn to_repr(self) {
  @debug.Repr::opaque_("PrintStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PrintStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrintStream {
  fn as_print_stream(Self) -> PrintStream
}

///|
pub impl IsPrintStream for PrintStream with fn as_print_stream(self) {
  self
}

///|
pub extend PrintStream with IsPrintStream::{as_print_stream}

///|
pub impl IsCloseable for PrintStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PrintStream with IsCloseable::{as_closeable}

///|
pub impl IsFilterOutputStream for PrintStream with fn as_filter_output_stream(
  self,
) {
  FilterOutputStream::from_jobject(self.0)
}

///|
pub extend PrintStream with IsFilterOutputStream::{as_filter_output_stream}

///|
pub impl IsFlushable for PrintStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend PrintStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for PrintStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend PrintStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAppendable for PrintStream with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend PrintStream with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for PrintStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PrintStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PrintStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrintStream with @JavaLang.IsObject::{as_object}

///|
let m_print_stream__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PrintStream::append(
  self : PrintStream,
  csq : T,
) -> PrintStream? {
  let value = m_print_stream__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"append", b"(C)Ljava/io/PrintStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#append(char)>
pub fn PrintStream::append_char(self : PrintStream, c : UInt16) -> PrintStream? {
  let args = m_print_stream__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_print_stream__append_char.invoke_obj(self.0, args)
  m_print_stream__append_char.release_args()
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PrintStream::append_int_int(
  self : PrintStream,
  csq : T,
  start : Int32,
  end : Int32,
) -> PrintStream? {
  let args = m_print_stream__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_print_stream__append_int_int.invoke_obj(self.0, args)
  m_print_stream__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__check_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"checkError", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#checkError()>
pub fn PrintStream::check_error(self : PrintStream) -> Bool {
  let value = m_print_stream__check_error.invoke_bool_0(self.0)
  value
}

///|
let m_print_stream__clear_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"clearError", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#clearError()>
pub fn PrintStream::clear_error(self : PrintStream) -> Unit {
  m_print_stream__clear_error.invoke_void_0(self.0)
}

///|
let m_print_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#close()>
pub fn PrintStream::close(self : PrintStream) -> Unit {
  m_print_stream__close.invoke_void_0(self.0)
}

///|
let m_print_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#flush()>
pub fn PrintStream::flush(self : PrintStream) -> Unit {
  m_print_stream__flush.invoke_void_0(self.0)
}

///|
let m_print_stream__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#format(java.lang.String,%20java.lang.Object[])>
pub fn PrintStream::format(
  self : PrintStream,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintStream? {
  let args = m_print_stream__format.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_print_stream__format.invoke_obj(self.0, args)
  args.drop_locals()
  m_print_stream__format.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__format_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"format", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#format(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn PrintStream::format_locale_string_array_object(
  self : PrintStream,
  l : @JniRuntime.JObject,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintStream? {
  let args = m_print_stream__format_locale_string_array_object.borrow_args(3)
  let held0 = l.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_print_stream__format_locale_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_print_stream__format_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.File)>
pub fn[T : IsFile] PrintStream::new(
  file : T,
) -> PrintStream raise @JniRuntime.JniError {
  let made = m_print_stream__new.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_stream__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.File,%20java.nio.charset.Charset)>
pub fn[T0 : IsFile, T1 : @JavaNioCharset.IsCharset] PrintStream::new_charset(
  file : T0,
  charset : T1,
) -> PrintStream raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_stream__new_charset.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_print_stream__new_charset.invoke_new(args)
  m_print_stream__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn PrintStream::new_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_stream__new_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.OutputStream)>
pub fn[T : IsOutputStream] PrintStream::new_output_stream(
  out : T,
) -> PrintStream {
  let made = m_print_stream__new_output_stream.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_stream__new_output_stream_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/OutputStream;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.OutputStream,%20boolean)>
pub fn[T : IsOutputStream] PrintStream::new_output_stream_bool(
  out : T,
  auto_flush : Bool,
) -> PrintStream {
  let args = m_print_stream__new_output_stream_bool.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  let made = m_print_stream__new_output_stream_bool.invoke_new(args)
  m_print_stream__new_output_stream_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_stream__new_output_stream_bool_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.OutputStream,%20boolean,%20java.nio.charset.Charset)>
pub fn[T0 : IsOutputStream, T2 : @JavaNioCharset.IsCharset] PrintStream::new_output_stream_bool_charset(
  out : T0,
  auto_flush : Bool,
  charset : T2,
) -> PrintStream raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_stream__new_output_stream_bool_charset.borrow_args(3)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  let held2 = charset.as_charset().as_jobject()
  args.set_obj(2, held2)
  let made = m_print_stream__new_output_stream_bool_charset.invoke_new(args)
  m_print_stream__new_output_stream_bool_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PrintStream::new_output_stream_bool_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_stream__new_output_stream_bool_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/OutputStream;ZLjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.OutputStream,%20boolean,%20java.lang.String)>
pub fn[T : IsOutputStream] PrintStream::new_output_stream_bool_string(
  out : T,
  auto_flush : Bool,
  encoding : String,
) -> PrintStream raise @JniRuntime.JniError {
  let args = m_print_stream__new_output_stream_bool_string.borrow_args(3)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  args.set_string(2, encoding)
  let made = m_print_stream__new_output_stream_bool_string.invoke_new(args)
  args.drop_locals()
  m_print_stream__new_output_stream_bool_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_stream__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.io.File,%20java.lang.String)>
pub fn[T : IsFile] PrintStream::new_string(
  file : T,
  csn : String,
) -> PrintStream raise @JniRuntime.JniError {
  let args = m_print_stream__new_string.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let made = m_print_stream__new_string.invoke_new(args)
  args.drop_locals()
  m_print_stream__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_stream__new_string_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] PrintStream::new_string_charset(
  file_name : String,
  charset : T,
) -> PrintStream raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_stream__new_string_charset.borrow_args(2)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_print_stream__new_string_charset.invoke_new(args)
  args.drop_locals()
  m_print_stream__new_string_charset.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn PrintStream::new_string_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_stream__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.lang.String,%20java.lang.String)>
pub fn PrintStream::new_string_string(
  file_name : String,
  csn : String,
) -> PrintStream raise @JniRuntime.JniError {
  let args = m_print_stream__new_string_string.borrow_args(2)
  args.set_string(0, file_name)
  args.set_string(1, csn)
  let made = m_print_stream__new_string_string.invoke_new(args)
  args.drop_locals()
  m_print_stream__new_string_string.release_args()
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_stream__new_string_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#PrintStream(java.lang.String)>
pub fn PrintStream::new_string_void(
  file_name : String,
) -> PrintStream raise @JniRuntime.JniError {
  let args = m_print_stream__new_string_void.borrow_args(1)
  args.set_string(0, file_name)
  let made = m_print_stream__new_string_void.invoke_new(args)
  args.drop_locals()
  m_print_stream__new_string_void.release_args()
  match made {
    Some(obj) => PrintStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_stream__print : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrintStream::print(
  self : PrintStream,
  obj : T,
) -> Unit {
  m_print_stream__print.invoke_void_obj(self.0, obj.as_object().as_jobject())
}

///|
let m_print_stream__print_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(char[])>
pub fn PrintStream::print_array_char(
  self : PrintStream,
  s : @JniRuntime.JCharArray,
) -> Unit {
  m_print_stream__print_array_char.invoke_void_obj(self.0, s.as_jobject())
}

///|
let m_print_stream__print_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(boolean)>
pub fn PrintStream::print_bool(self : PrintStream, b : Bool) -> Unit {
  m_print_stream__print_bool.invoke_void_bool(self.0, b)
}

///|
let m_print_stream__print_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(char)>
pub fn PrintStream::print_char(self : PrintStream, c : UInt16) -> Unit {
  let args = m_print_stream__print_char.borrow_args(1)
  args.set_u16(0, c)
  m_print_stream__print_char.invoke_void(self.0, args)
  m_print_stream__print_char.release_args()
}

///|
let m_print_stream__print_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(double)>
pub fn PrintStream::print_double(self : PrintStream, d : Double) -> Unit {
  m_print_stream__print_double.invoke_void_f64(self.0, d)
}

///|
let m_print_stream__print_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(float)>
pub fn PrintStream::print_float(self : PrintStream, f : Float) -> Unit {
  m_print_stream__print_float.invoke_void_f32(self.0, f)
}

///|
let m_print_stream__print_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(int)>
pub fn PrintStream::print_int(self : PrintStream, i : Int32) -> Unit {
  m_print_stream__print_int.invoke_void_i32(self.0, i)
}

///|
let m_print_stream__print_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(long)>
pub fn PrintStream::print_long(self : PrintStream, l : Int64) -> Unit {
  m_print_stream__print_long.invoke_void_i64(self.0, l)
}

///|
let m_print_stream__print_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"print", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#print(java.lang.String)>
pub fn PrintStream::print_string(self : PrintStream, s : String) -> Unit {
  let args = m_print_stream__print_string.borrow_args(1)
  args.set_string(0, s)
  m_print_stream__print_string.invoke_void(self.0, args)
  args.drop_locals()
  m_print_stream__print_string.release_args()
}

///|
let m_print_stream__printf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"printf", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#printf(java.lang.String,%20java.lang.Object[])>
pub fn PrintStream::printf(
  self : PrintStream,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintStream? {
  let args = m_print_stream__printf.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_print_stream__printf.invoke_obj(self.0, args)
  args.drop_locals()
  m_print_stream__printf.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__printf_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"printf", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#printf(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn PrintStream::printf_locale_string_array_object(
  self : PrintStream,
  l : @JniRuntime.JObject,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintStream? {
  let args = m_print_stream__printf_locale_string_array_object.borrow_args(3)
  let held0 = l.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_print_stream__printf_locale_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_print_stream__printf_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PrintStream::from_jobject(obj))
  }
}

///|
let m_print_stream__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println()>
pub fn PrintStream::println(self : PrintStream) -> Unit {
  m_print_stream__println.invoke_void_0(self.0)
}

///|
let m_print_stream__println_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(char[])>
pub fn PrintStream::println_array_char(
  self : PrintStream,
  x : @JniRuntime.JCharArray,
) -> Unit {
  m_print_stream__println_array_char.invoke_void_obj(self.0, x.as_jobject())
}

///|
let m_print_stream__println_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(boolean)>
pub fn PrintStream::println_bool(self : PrintStream, x : Bool) -> Unit {
  m_print_stream__println_bool.invoke_void_bool(self.0, x)
}

///|
let m_print_stream__println_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(char)>
pub fn PrintStream::println_char(self : PrintStream, x : UInt16) -> Unit {
  let args = m_print_stream__println_char.borrow_args(1)
  args.set_u16(0, x)
  m_print_stream__println_char.invoke_void(self.0, args)
  m_print_stream__println_char.release_args()
}

///|
let m_print_stream__println_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(double)>
pub fn PrintStream::println_double(self : PrintStream, x : Double) -> Unit {
  m_print_stream__println_double.invoke_void_f64(self.0, x)
}

///|
let m_print_stream__println_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(float)>
pub fn PrintStream::println_float(self : PrintStream, x : Float) -> Unit {
  m_print_stream__println_float.invoke_void_f32(self.0, x)
}

///|
let m_print_stream__println_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(int)>
pub fn PrintStream::println_int(self : PrintStream, x : Int32) -> Unit {
  m_print_stream__println_int.invoke_void_i32(self.0, x)
}

///|
let m_print_stream__println_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(long)>
pub fn PrintStream::println_long(self : PrintStream, x : Int64) -> Unit {
  m_print_stream__println_long.invoke_void_i64(self.0, x)
}

///|
let m_print_stream__println_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrintStream::println_object(
  self : PrintStream,
  x : T,
) -> Unit {
  m_print_stream__println_object.invoke_void_obj(
    self.0,
    x.as_object().as_jobject(),
  )
}

///|
let m_print_stream__println_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#println(java.lang.String)>
pub fn PrintStream::println_string(self : PrintStream, x : String) -> Unit {
  let args = m_print_stream__println_string.borrow_args(1)
  args.set_string(0, x)
  m_print_stream__println_string.invoke_void(self.0, args)
  args.drop_locals()
  m_print_stream__println_string.release_args()
}

///|
let m_print_stream__set_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"setError", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#setError()>
pub fn PrintStream::set_error(self : PrintStream) -> Unit {
  m_print_stream__set_error.invoke_void_0(self.0)
}

///|
let m_print_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#write(byte[])>
pub fn PrintStream::write(
  self : PrintStream,
  buf : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_print_stream__write.invoke_void_obj(self.0, buf.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_print_stream__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"writeBytes", b"([B)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#writeBytes(byte[])>
pub fn PrintStream::write_bytes(
  self : PrintStream,
  buf : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_print_stream__write_bytes.invoke_void_obj(self.0, buf.as_jobject())
}

///|
pub fn PrintStream::write_bytes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_print_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#write(int)>
pub fn PrintStream::write_int(self : PrintStream, b : Int32) -> Unit {
  m_print_stream__write_int.invoke_void_i32(self.0, b)
}

///|
let m_print_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintStream#write(byte[],%20int,%20int)>
pub fn PrintStream::write_int_int(
  self : PrintStream,
  buf : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit {
  m_print_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    buf.as_jobject(),
    off,
    len,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PrintStream::cast(obj : T) -> PrintStream? {
  @JniRuntime.cast(obj.as_jobject())
}
