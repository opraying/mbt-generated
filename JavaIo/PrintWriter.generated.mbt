///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter>
/// java: java.io.PrintWriter
pub struct PrintWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrintWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrintWriter with fn from_jobject(obj) {
  PrintWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrintWriter with fn static_class_name() {
  Some(b"java/io/PrintWriter")
}

///|
pub impl Eq for PrintWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrintWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrintWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrintWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrintWriter with Eq::{equal, not_equal}

///|
pub extend PrintWriter with Hash::{hash_combine, hash}

///|
pub extend PrintWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for PrintWriter with fn to_repr(self) {
  @debug.Repr::opaque_("PrintWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PrintWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrintWriter {
  fn as_print_writer(Self) -> PrintWriter
}

///|
pub impl IsPrintWriter for PrintWriter with fn as_print_writer(self) {
  self
}

///|
pub extend PrintWriter with IsPrintWriter::{as_print_writer}

///|
pub impl IsCloseable for PrintWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PrintWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for PrintWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend PrintWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for PrintWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend PrintWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for PrintWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend PrintWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for PrintWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PrintWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PrintWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrintWriter with @JavaLang.IsObject::{as_object}

///|
let f_print_writer__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PrintWriter", b"out", b"Ljava/io/Writer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#out>
pub fn PrintWriter::get_out(self : PrintWriter) -> Writer? {
  match f_print_writer__out.get_obj(self.0) {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
pub fn PrintWriter::set_out(self : PrintWriter, value : Writer) -> Unit {
  f_print_writer__out.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_print_writer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PrintWriter::append(
  self : PrintWriter,
  csq : T,
) -> PrintWriter {
  let value = m_print_writer__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"append", b"(C)Ljava/io/PrintWriter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#append(char)>
pub fn PrintWriter::append_char(self : PrintWriter, c : UInt16) -> PrintWriter {
  let args = m_print_writer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_print_writer__append_char.invoke_obj(self.0, args)
  m_print_writer__append_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PrintWriter::append_int_int(
  self : PrintWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> PrintWriter {
  let args = m_print_writer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_print_writer__append_int_int.invoke_obj(self.0, args)
  m_print_writer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__check_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"checkError", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#checkError()>
pub fn PrintWriter::check_error(self : PrintWriter) -> Bool {
  let value = m_print_writer__check_error.invoke_bool_0(self.0)
  value
}

///|
let m_print_writer__clear_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"clearError", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#clearError()>
pub fn PrintWriter::clear_error(self : PrintWriter) -> Unit {
  m_print_writer__clear_error.invoke_void_0(self.0)
}

///|
let m_print_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#close()>
pub fn PrintWriter::close(self : PrintWriter) -> Unit {
  m_print_writer__close.invoke_void_0(self.0)
}

///|
let m_print_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#flush()>
pub fn PrintWriter::flush(self : PrintWriter) -> Unit {
  m_print_writer__flush.invoke_void_0(self.0)
}

///|
let m_print_writer__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#format(java.lang.String,%20java.lang.Object[])>
pub fn PrintWriter::format(
  self : PrintWriter,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintWriter {
  let args = m_print_writer__format.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_print_writer__format.invoke_obj(self.0, args)
  args.drop_locals()
  m_print_writer__format.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__format_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"format", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#format(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn PrintWriter::format_locale_string_array_object(
  self : PrintWriter,
  l : @JniRuntime.JObject?,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintWriter {
  let args = m_print_writer__format_locale_string_array_object.borrow_args(3)
  let held0 = match l {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_print_writer__format_locale_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_print_writer__format_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.File)>
pub fn[T : IsFile] PrintWriter::new(
  file : T,
) -> PrintWriter raise @JniRuntime.JniError {
  let made = m_print_writer__new.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_writer__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.File,%20java.nio.charset.Charset)>
pub fn[T0 : IsFile, T1 : @JavaNioCharset.IsCharset] PrintWriter::new_charset(
  file : T0,
  charset : T1,
) -> PrintWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_writer__new_charset.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_print_writer__new_charset.invoke_new(args)
  m_print_writer__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn PrintWriter::new_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_writer__new_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.OutputStream)>
pub fn[T : IsOutputStream] PrintWriter::new_output_stream(
  out : T,
) -> PrintWriter {
  let made = m_print_writer__new_output_stream.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_writer__new_output_stream_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/OutputStream;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.OutputStream,%20boolean)>
pub fn[T : IsOutputStream] PrintWriter::new_output_stream_bool(
  out : T,
  auto_flush : Bool,
) -> PrintWriter {
  let args = m_print_writer__new_output_stream_bool.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  let made = m_print_writer__new_output_stream_bool.invoke_new(args)
  m_print_writer__new_output_stream_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_writer__new_output_stream_bool_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.OutputStream,%20boolean,%20java.nio.charset.Charset)>
pub fn[T0 : IsOutputStream, T2 : @JavaNioCharset.IsCharset] PrintWriter::new_output_stream_bool_charset(
  out : T0,
  auto_flush : Bool,
  charset : T2,
) -> PrintWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_writer__new_output_stream_bool_charset.borrow_args(3)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  let held2 = charset.as_charset().as_jobject()
  args.set_obj(2, held2)
  let made = m_print_writer__new_output_stream_bool_charset.invoke_new(args)
  m_print_writer__new_output_stream_bool_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PrintWriter::new_output_stream_bool_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_writer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.File,%20java.lang.String)>
pub fn[T : IsFile] PrintWriter::new_string(
  file : T,
  csn : String,
) -> PrintWriter raise @JniRuntime.JniError {
  let args = m_print_writer__new_string.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let made = m_print_writer__new_string.invoke_new(args)
  args.drop_locals()
  m_print_writer__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_writer__new_string_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.lang.String,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] PrintWriter::new_string_charset(
  file_name : String,
  charset : T,
) -> PrintWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_print_writer__new_string_charset.borrow_args(2)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_print_writer__new_string_charset.invoke_new(args)
  args.drop_locals()
  m_print_writer__new_string_charset.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn PrintWriter::new_string_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_print_writer__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.lang.String,%20java.lang.String)>
pub fn PrintWriter::new_string_string(
  file_name : String,
  csn : String,
) -> PrintWriter raise @JniRuntime.JniError {
  let args = m_print_writer__new_string_string.borrow_args(2)
  args.set_string(0, file_name)
  args.set_string(1, csn)
  let made = m_print_writer__new_string_string.invoke_new(args)
  args.drop_locals()
  m_print_writer__new_string_string.release_args()
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_writer__new_string_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.lang.String)>
pub fn PrintWriter::new_string_void(
  file_name : String,
) -> PrintWriter raise @JniRuntime.JniError {
  let args = m_print_writer__new_string_void.borrow_args(1)
  args.set_string(0, file_name)
  let made = m_print_writer__new_string_void.invoke_new(args)
  args.drop_locals()
  m_print_writer__new_string_void.release_args()
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_print_writer__new_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/Writer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.Writer)>
pub fn[T : IsWriter] PrintWriter::new_writer(out : T) -> PrintWriter {
  let made = m_print_writer__new_writer.invoke_new_obj(
    out.as_writer().as_jobject(),
  )
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_writer__new_writer_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"<init>", b"(Ljava/io/Writer;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#PrintWriter(java.io.Writer,%20boolean)>
pub fn[T : IsWriter] PrintWriter::new_writer_bool(
  out : T,
  auto_flush : Bool,
) -> PrintWriter {
  let args = m_print_writer__new_writer_bool.borrow_args(2)
  let held0 = out.as_writer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_flush)
  let made = m_print_writer__new_writer_bool.invoke_new(args)
  m_print_writer__new_writer_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_writer__print : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrintWriter::print(
  self : PrintWriter,
  obj : T?,
) -> Unit {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_print_writer__print.invoke_void_obj(self.0, held0)
}

///|
let m_print_writer__print_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(char[])>
pub fn PrintWriter::print_array_char(
  self : PrintWriter,
  s : @JniRuntime.JCharArray,
) -> Unit {
  m_print_writer__print_array_char.invoke_void_obj(self.0, s.as_jobject())
}

///|
let m_print_writer__print_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(boolean)>
pub fn PrintWriter::print_bool(self : PrintWriter, b : Bool) -> Unit {
  m_print_writer__print_bool.invoke_void_bool(self.0, b)
}

///|
let m_print_writer__print_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(char)>
pub fn PrintWriter::print_char(self : PrintWriter, c : UInt16) -> Unit {
  let args = m_print_writer__print_char.borrow_args(1)
  args.set_u16(0, c)
  m_print_writer__print_char.invoke_void(self.0, args)
  m_print_writer__print_char.release_args()
}

///|
let m_print_writer__print_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(double)>
pub fn PrintWriter::print_double(self : PrintWriter, d : Double) -> Unit {
  m_print_writer__print_double.invoke_void_f64(self.0, d)
}

///|
let m_print_writer__print_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(float)>
pub fn PrintWriter::print_float(self : PrintWriter, f : Float) -> Unit {
  m_print_writer__print_float.invoke_void_f32(self.0, f)
}

///|
let m_print_writer__print_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(int)>
pub fn PrintWriter::print_int(self : PrintWriter, i : Int32) -> Unit {
  m_print_writer__print_int.invoke_void_i32(self.0, i)
}

///|
let m_print_writer__print_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(long)>
pub fn PrintWriter::print_long(self : PrintWriter, l : Int64) -> Unit {
  m_print_writer__print_long.invoke_void_i64(self.0, l)
}

///|
let m_print_writer__print_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"print", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#print(java.lang.String)>
pub fn PrintWriter::print_string(self : PrintWriter, s : String?) -> Unit {
  let args = m_print_writer__print_string.borrow_args(1)
  args.set_string_opt(0, s)
  m_print_writer__print_string.invoke_void(self.0, args)
  args.drop_locals()
  m_print_writer__print_string.release_args()
}

///|
let m_print_writer__printf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"printf", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#printf(java.lang.String,%20java.lang.Object[])>
pub fn PrintWriter::printf(
  self : PrintWriter,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintWriter {
  let args = m_print_writer__printf.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_print_writer__printf.invoke_obj(self.0, args)
  args.drop_locals()
  m_print_writer__printf.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__printf_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"printf", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#printf(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn PrintWriter::printf_locale_string_array_object(
  self : PrintWriter,
  l : @JniRuntime.JObject?,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> PrintWriter {
  let args = m_print_writer__printf_locale_string_array_object.borrow_args(3)
  let held0 = match l {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_print_writer__printf_locale_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_print_writer__printf_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrintWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrintWriter::from_jobject(obj)
  }
}

///|
let m_print_writer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println()>
pub fn PrintWriter::println(self : PrintWriter) -> Unit {
  m_print_writer__println.invoke_void_0(self.0)
}

///|
let m_print_writer__println_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(char[])>
pub fn PrintWriter::println_array_char(
  self : PrintWriter,
  x : @JniRuntime.JCharArray,
) -> Unit {
  m_print_writer__println_array_char.invoke_void_obj(self.0, x.as_jobject())
}

///|
let m_print_writer__println_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(boolean)>
pub fn PrintWriter::println_bool(self : PrintWriter, x : Bool) -> Unit {
  m_print_writer__println_bool.invoke_void_bool(self.0, x)
}

///|
let m_print_writer__println_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(char)>
pub fn PrintWriter::println_char(self : PrintWriter, x : UInt16) -> Unit {
  let args = m_print_writer__println_char.borrow_args(1)
  args.set_u16(0, x)
  m_print_writer__println_char.invoke_void(self.0, args)
  m_print_writer__println_char.release_args()
}

///|
let m_print_writer__println_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(double)>
pub fn PrintWriter::println_double(self : PrintWriter, x : Double) -> Unit {
  m_print_writer__println_double.invoke_void_f64(self.0, x)
}

///|
let m_print_writer__println_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(float)>
pub fn PrintWriter::println_float(self : PrintWriter, x : Float) -> Unit {
  m_print_writer__println_float.invoke_void_f32(self.0, x)
}

///|
let m_print_writer__println_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(int)>
pub fn PrintWriter::println_int(self : PrintWriter, x : Int32) -> Unit {
  m_print_writer__println_int.invoke_void_i32(self.0, x)
}

///|
let m_print_writer__println_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(long)>
pub fn PrintWriter::println_long(self : PrintWriter, x : Int64) -> Unit {
  m_print_writer__println_long.invoke_void_i64(self.0, x)
}

///|
let m_print_writer__println_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrintWriter::println_object(
  self : PrintWriter,
  x : T?,
) -> Unit {
  let held0 = match x {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_print_writer__println_object.invoke_void_obj(self.0, held0)
}

///|
let m_print_writer__println_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#println(java.lang.String)>
pub fn PrintWriter::println_string(self : PrintWriter, x : String?) -> Unit {
  let args = m_print_writer__println_string.borrow_args(1)
  args.set_string_opt(0, x)
  m_print_writer__println_string.invoke_void(self.0, args)
  args.drop_locals()
  m_print_writer__println_string.release_args()
}

///|
let m_print_writer__set_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"setError", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#setError()>
pub fn PrintWriter::set_error(self : PrintWriter) -> Unit {
  m_print_writer__set_error.invoke_void_0(self.0)
}

///|
let m_print_writer__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"write", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#write(java.lang.String)>
pub fn PrintWriter::write(self : PrintWriter, s : String) -> Unit {
  let args = m_print_writer__write.borrow_args(1)
  args.set_string(0, s)
  m_print_writer__write.invoke_void(self.0, args)
  args.drop_locals()
  m_print_writer__write.release_args()
}

///|
let m_print_writer__write_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"write", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#write(char[])>
pub fn PrintWriter::write_array_char(
  self : PrintWriter,
  buf : @JniRuntime.JCharArray,
) -> Unit {
  m_print_writer__write_array_char.invoke_void_obj(self.0, buf.as_jobject())
}

///|
let m_print_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#write(char[],%20int,%20int)>
pub fn PrintWriter::write_array_char_int_int(
  self : PrintWriter,
  buf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit {
  m_print_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    buf.as_jobject(),
    off,
    len,
  )
}

///|
let m_print_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#write(int)>
pub fn PrintWriter::write_int(self : PrintWriter, c : Int32) -> Unit {
  m_print_writer__write_int.invoke_void_i32(self.0, c)
}

///|
let m_print_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PrintWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PrintWriter#write(java.lang.String,%20int,%20int)>
pub fn PrintWriter::write_int_int(
  self : PrintWriter,
  s : String,
  off : Int32,
  len : Int32,
) -> Unit {
  let args = m_print_writer__write_int_int.borrow_args(3)
  args.set_string(0, s)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_print_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_print_writer__write_int_int.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] PrintWriter::cast(obj : T) -> PrintWriter? {
  @JniRuntime.cast(obj.as_jobject())
}
