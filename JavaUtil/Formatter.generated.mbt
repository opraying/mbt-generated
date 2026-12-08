///|
/// An interpreter for printf-style format strings.
/// Docs: <https://developer.android.com/reference/java/util/Formatter>
/// java: java.util.Formatter
pub struct Formatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Formatter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Formatter with fn from_jobject(obj) {
  Formatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for Formatter with fn static_class_name() {
  Some(b"java/util/Formatter")
}

///|
pub impl Eq for Formatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Formatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Formatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Formatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Formatter with Eq::{equal, not_equal}

///|
pub extend Formatter with Hash::{hash_combine, hash}

///|
pub extend Formatter with Show::{output, to_string}

///|
pub impl @debug.Debug for Formatter with fn to_repr(self) {
  @debug.Repr::opaque_("Formatter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Formatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormatter {
  fn as_formatter(Self) -> Formatter
}

///|
pub impl IsFormatter for Formatter with fn as_formatter(self) {
  self
}

///|
pub extend Formatter with IsFormatter::{as_formatter}

///|
pub impl @JavaIo.IsCloseable for Formatter with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Formatter with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaIo.IsFlushable for Formatter with fn as_flushable(self) {
  @JavaIo.Flushable::from_jobject(self.0)
}

///|
pub extend Formatter with @JavaIo.IsFlushable::{as_flushable}

///|
pub impl @JavaLang.IsAutoCloseable for Formatter with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Formatter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Formatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Formatter with @JavaLang.IsObject::{as_object}

///|
let m_formatter__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"close", b"()V", false,
)

///|
/// Closes this formatter.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#close()>
pub fn Formatter::close(self : Formatter) -> Unit {
  m_formatter__close.invoke_void_0(self.0)
}

///|
let m_formatter__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"flush", b"()V", false,
)

///|
/// Flushes this formatter.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#flush()>
pub fn Formatter::flush(self : Formatter) -> Unit {
  m_formatter__flush.invoke_void_0(self.0)
}

///|
let m_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;",
  false,
)

///|
/// Writes a formatted string to this object's destination using the specified format string and arguments.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#format(java.lang.String,%20java.lang.Object[])>
pub fn Formatter::format(
  self : Formatter,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Formatter? {
  let args = m_formatter__format.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_formatter__format.invoke_obj(self.0, args)
  args.drop_locals()
  m_formatter__format.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Formatter::from_jobject(obj))
  }
}

///|
let m_formatter__format_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"format", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;",
  false,
)

///|
/// Writes a formatted string to this object's destination using the specified locale, format string, and arguments.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#format(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn[T : IsLocale] Formatter::format_locale_string_array_object(
  self : Formatter,
  l : T,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Formatter? {
  let args = m_formatter__format_locale_string_array_object.borrow_args(3)
  let held0 = l.as_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_formatter__format_locale_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_formatter__format_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Formatter::from_jobject(obj))
  }
}

///|
let m_formatter__io_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"ioException", b"()Ljava/io/IOException;", false,
)

///|
/// Returns the `IOException` last thrown by this formatter's Appendable}.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#ioException()>
pub fn Formatter::io_exception(self : Formatter) -> @JavaIo.IOException? {
  let value = m_formatter__io_exception.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
  }
}

///|
let m_formatter__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"locale", b"()Ljava/util/Locale;", false,
)

///|
/// Returns the locale set by the construction of this formatter.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#locale()>
pub fn Formatter::locale(self : Formatter) -> Locale? {
  let value = m_formatter__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Locale::from_jobject(obj))
  }
}

///|
let m_formatter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"()V", false,
)

///|
/// Constructs a new formatter.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter()>
pub fn Formatter::new() -> Formatter {
  let made = m_formatter__new.invoke_new_0()
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_appendable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/Appendable;)V", false,
)

///|
/// Constructs a new formatter with the specified destination.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.Appendable)>
pub fn[T : @JavaLang.IsAppendable] Formatter::new_appendable(
  a : T,
) -> Formatter {
  let made = m_formatter__new_appendable.invoke_new_obj(
    a.as_appendable().as_jobject(),
  )
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_appendable_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/Appendable;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified destination and locale.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.Appendable,%20java.util.Locale)>
pub fn[T0 : @JavaLang.IsAppendable, T1 : IsLocale] Formatter::new_appendable_locale(
  a : T0,
  l : T1,
) -> Formatter {
  let args = m_formatter__new_appendable_locale.borrow_args(2)
  let held0 = a.as_appendable().as_jobject()
  args.set_obj(0, held0)
  let held1 = l.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_formatter__new_appendable_locale.invoke_new(args)
  m_formatter__new_appendable_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Constructs a new formatter with the specified file.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.File)>
pub fn[T : @JavaIo.IsFile] Formatter::new_file(
  file : T,
) -> Formatter raise @JniRuntime.JniError {
  let made = m_formatter__new_file.invoke_new_obj(file.as_file().as_jobject())
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_file_charset_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified file, charset, and locale.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.File,%20java.nio.charset.Charset,%20java.util.Locale)>
pub fn[T0 : @JavaIo.IsFile, T1 : @JavaNioCharset.IsCharset, T2 : IsLocale] Formatter::new_file_charset_locale(
  file : T0,
  charset : T1,
  l : T2,
) -> Formatter raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_formatter__new_file_charset_locale.borrow_args(3)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_file_charset_locale.invoke_new(args)
  m_formatter__new_file_charset_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn Formatter::new_file_charset_locale_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_formatter__new_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V", false,
)

///|
/// Constructs a new formatter with the specified file and charset.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.File,%20java.lang.String)>
pub fn[T : @JavaIo.IsFile] Formatter::new_file_string(
  file : T,
  csn : String,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_file_string.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let made = m_formatter__new_file_string.invoke_new(args)
  args.drop_locals()
  m_formatter__new_file_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_file_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/File;Ljava/lang/String;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified file, charset, and locale.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.File,%20java.lang.String,%20java.util.Locale)>
pub fn[T0 : @JavaIo.IsFile, T2 : IsLocale] Formatter::new_file_string_locale(
  file : T0,
  csn : String,
  l : T2,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_file_string_locale.borrow_args(3)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_file_string_locale.invoke_new(args)
  args.drop_locals()
  m_formatter__new_file_string_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Constructs a new formatter with the specified locale.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.util.Locale)>
pub fn[T : IsLocale] Formatter::new_locale(l : T) -> Formatter {
  let made = m_formatter__new_locale.invoke_new_obj(l.as_locale().as_jobject())
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Constructs a new formatter with the specified output stream.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] Formatter::new_output_stream(
  os : T,
) -> Formatter {
  let made = m_formatter__new_output_stream.invoke_new_obj(
    os.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_output_stream_charset_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/OutputStream;Ljava/nio/charset/Charset;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified output stream, charset, and locale.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.OutputStream,%20java.nio.charset.Charset,%20java.util.Locale)>
pub fn[
  T0 : @JavaIo.IsOutputStream,
  T1 : @JavaNioCharset.IsCharset,
  T2 : IsLocale,
] Formatter::new_output_stream_charset_locale(
  os : T0,
  charset : T1,
  l : T2,
) -> Formatter raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_formatter__new_output_stream_charset_locale.borrow_args(3)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_output_stream_charset_locale.invoke_new(args)
  m_formatter__new_output_stream_charset_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Formatter::new_output_stream_charset_locale_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_formatter__new_output_stream_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/OutputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new formatter with the specified output stream and charset.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.OutputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsOutputStream] Formatter::new_output_stream_string(
  os : T,
  csn : String,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_output_stream_string.borrow_args(2)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let made = m_formatter__new_output_stream_string.invoke_new(args)
  args.drop_locals()
  m_formatter__new_output_stream_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_output_stream_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified output stream, charset, and locale.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.OutputStream,%20java.lang.String,%20java.util.Locale)>
pub fn[T0 : @JavaIo.IsOutputStream, T2 : IsLocale] Formatter::new_output_stream_string_locale(
  os : T0,
  csn : String,
  l : T2,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_output_stream_string_locale.borrow_args(3)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, csn)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_output_stream_string_locale.invoke_new(args)
  args.drop_locals()
  m_formatter__new_output_stream_string_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_print_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/io/PrintStream;)V", false,
)

///|
/// Constructs a new formatter with the specified print stream.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.io.PrintStream)>
pub fn[T : @JavaIo.IsPrintStream] Formatter::new_print_stream(
  ps : T,
) -> Formatter {
  let made = m_formatter__new_print_stream.invoke_new_obj(
    ps.as_print_stream().as_jobject(),
  )
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Formatter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_formatter__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new formatter with the specified file name.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.String)>
pub fn Formatter::new_string(
  file_name : String,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_string.borrow_args(1)
  args.set_string(0, file_name)
  let made = m_formatter__new_string.invoke_new(args)
  args.drop_locals()
  m_formatter__new_string.release_args()
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_string_charset_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/String;Ljava/nio/charset/Charset;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified file name, charset, and locale.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.String,%20java.nio.charset.Charset,%20java.util.Locale)>
pub fn[T1 : @JavaNioCharset.IsCharset, T2 : IsLocale] Formatter::new_string_charset_locale(
  file_name : String,
  charset : T1,
  l : T2,
) -> Formatter raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_formatter__new_string_charset_locale.borrow_args(3)
  args.set_string(0, file_name)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_string_charset_locale.invoke_new(args)
  args.drop_locals()
  m_formatter__new_string_charset_locale.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn Formatter::new_string_charset_locale_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_formatter__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new formatter with the specified file name and charset.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.String,%20java.lang.String)>
pub fn Formatter::new_string_string(
  file_name : String,
  csn : String,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_string_string.borrow_args(2)
  args.set_string(0, file_name)
  args.set_string(1, csn)
  let made = m_formatter__new_string_string.invoke_new(args)
  args.drop_locals()
  m_formatter__new_string_string.release_args()
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__new_string_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V",
  false,
)

///|
/// Constructs a new formatter with the specified file name, charset, and locale.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#Formatter(java.lang.String,%20java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] Formatter::new_string_string_locale(
  file_name : String,
  csn : String,
  l : T,
) -> Formatter raise @JniRuntime.JniError {
  let args = m_formatter__new_string_string_locale.borrow_args(3)
  args.set_string(0, file_name)
  args.set_string(1, csn)
  let held2 = l.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_formatter__new_string_string_locale.invoke_new(args)
  args.drop_locals()
  m_formatter__new_string_string_locale.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Formatter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_formatter__out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"out", b"()Ljava/lang/Appendable;", false,
)

///|
/// Returns the destination for the output.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#out()>
pub fn Formatter::out(self : Formatter) -> @JavaLang.Appendable? {
  let value = m_formatter__out.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Appendable::from_jobject(obj))
  }
}

///|
let m_formatter__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the result of invoking `toString()` on the destination for the output.
/// Docs: <https://developer.android.com/reference/java/util/Formatter#toString()>
pub fn Formatter::to_string_(self : Formatter) -> String? {
  let value = m_formatter__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Formatter::cast(obj : T) -> Formatter? {
  @JniRuntime.cast(obj.as_jobject())
}
