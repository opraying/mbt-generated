///|
/// Docs: <https://developer.android.com/reference/java/io/Console>
/// java: java.io.Console
pub struct Console(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Console with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Console with fn from_jobject(obj) {
  Console(obj)
}

///|
pub impl @JniRuntime.JavaObject for Console with fn static_class_name() {
  Some(b"java/io/Console")
}

///|
pub impl Eq for Console with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Console with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Console with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Console with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Console with Eq::{equal, not_equal}

///|
pub extend Console with Hash::{hash_combine, hash}

///|
pub extend Console with Show::{output, to_string}

///|
pub impl @debug.Debug for Console with fn to_repr(self) {
  @debug.Repr::opaque_("Console", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Console with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsole {
  fn as_console(Self) -> Console
}

///|
pub impl IsConsole for Console with fn as_console(self) {
  self
}

///|
pub extend Console with IsConsole::{as_console}

///|
pub impl IsFlushable for Console with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend Console with IsFlushable::{as_flushable}

///|
pub impl @JavaLang.IsObject for Console with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Console with @JavaLang.IsObject::{as_object}

///|
let m_console__charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"charset", b"()Ljava/nio/charset/Charset;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Console#charset()>
pub fn Console::charset(
  self : Console,
) -> @JavaNioCharset.Charset? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_console__charset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioCharset.Charset::from_jobject(obj))
  }
}

///|
pub fn Console::charset_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_console__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#flush()>
pub fn Console::flush(self : Console) -> Unit {
  m_console__flush.invoke_void_0(self.0)
}

///|
let m_console__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/Console;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#format(java.lang.String,%20java.lang.Object[])>
pub fn Console::format(
  self : Console,
  fmt : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Console? {
  let args = m_console__format.borrow_args(2)
  args.set_string(0, fmt)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_console__format.invoke_obj(self.0, args)
  args.drop_locals()
  m_console__format.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Console::from_jobject(obj))
  }
}

///|
let m_console__printf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"printf", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/Console;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#printf(java.lang.String,%20java.lang.Object[])>
pub fn Console::printf(
  self : Console,
  format : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Console? {
  let args = m_console__printf.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_console__printf.invoke_obj(self.0, args)
  args.drop_locals()
  m_console__printf.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Console::from_jobject(obj))
  }
}

///|
let m_console__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#readLine()>
pub fn Console::read_line(self : Console) -> String? {
  let value = m_console__read_line.invoke_string_0(self.0)
  value
}

///|
let m_console__read_line_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"readLine", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#readLine(java.lang.String,%20java.lang.Object[])>
pub fn Console::read_line_string_array_object(
  self : Console,
  fmt : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  let args = m_console__read_line_string_array_object.borrow_args(2)
  args.set_string(0, fmt)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_console__read_line_string_array_object.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_console__read_line_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_console__read_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"readPassword", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#readPassword()>
pub fn Console::read_password(self : Console) -> @JniRuntime.JCharArray? {
  let value = m_console__read_password.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_console__read_password_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"readPassword", b"(Ljava/lang/String;[Ljava/lang/Object;)[C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#readPassword(java.lang.String,%20java.lang.Object[])>
pub fn Console::read_password_string_array_object(
  self : Console,
  fmt : String,
  args_ : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> @JniRuntime.JCharArray? {
  let args = m_console__read_password_string_array_object.borrow_args(2)
  args.set_string(0, fmt)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_console__read_password_string_array_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_console__read_password_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_console__reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"reader", b"()Ljava/io/Reader;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#reader()>
pub fn Console::reader(self : Console) -> Reader? {
  let value = m_console__reader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Reader::from_jobject(obj))
  }
}

///|
let m_console__writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Console", b"writer", b"()Ljava/io/PrintWriter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Console#writer()>
pub fn Console::writer(self : Console) -> PrintWriter? {
  let value = m_console__writer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PrintWriter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Console::cast(obj : T) -> Console? {
  @JniRuntime.cast(obj.as_jobject())
}
