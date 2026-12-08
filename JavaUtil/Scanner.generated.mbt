///|
/// A simple text scanner which can parse primitive types and strings using regular expressions.
/// signature: Ljava/lang/Object;Ljava/util/Iterator<Ljava/lang/String;>;Ljava/io/Closeable;
/// Docs: <https://developer.android.com/reference/java/util/Scanner>
/// java: java.util.Scanner
pub struct Scanner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Scanner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Scanner with fn from_jobject(obj) {
  Scanner(obj)
}

///|
pub impl @JniRuntime.JavaObject for Scanner with fn static_class_name() {
  Some(b"java/util/Scanner")
}

///|
pub impl Eq for Scanner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Scanner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Scanner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Scanner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Scanner with Eq::{equal, not_equal}

///|
pub extend Scanner with Hash::{hash_combine, hash}

///|
pub extend Scanner with Show::{output, to_string}

///|
pub impl @debug.Debug for Scanner with fn to_repr(self) {
  @debug.Repr::opaque_("Scanner", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Scanner with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanner {
  fn as_scanner(Self) -> Scanner
}

///|
pub impl IsScanner for Scanner with fn as_scanner(self) {
  self
}

///|
pub extend Scanner with IsScanner::{as_scanner}

///|
pub impl @JavaIo.IsCloseable for Scanner with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Scanner with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Scanner with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Scanner with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Scanner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Scanner with @JavaLang.IsObject::{as_object}

///|
pub impl IsIterator for Scanner with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend Scanner with IsIterator::{as_iterator}

///|
let m_scanner__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"close", b"()V", false,
)

///|
/// Closes this scanner.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#close()>
pub fn Scanner::close(self : Scanner) -> Unit {
  m_scanner__close.invoke_void_0(self.0)
}

///|
let m_scanner__delimiter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"delimiter", b"()Ljava/util/regex/Pattern;", false,
)

///|
/// Returns the `Pattern` this `Scanner` is currently using to match delimiters.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#delimiter()>
pub fn Scanner::delimiter(self : Scanner) -> @JavaUtilRegex.Pattern? {
  let value = m_scanner__delimiter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilRegex.Pattern::from_jobject(obj))
  }
}

///|
let m_scanner__find_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findAll", b"(Ljava/lang/String;)Ljava/util/stream/Stream;",
  false,
)

///|
/// Returns a stream of match results that match the provided pattern string.
/// signature: (Ljava/lang/String;)Ljava/util/stream/Stream<Ljava/util/regex/MatchResult;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findAll(java.lang.String)>
pub fn Scanner::find_all(
  self : Scanner,
  pat_string : String,
) -> @JavaUtilStream.Stream[@JavaUtilRegex.MatchResult]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_scanner__find_all.borrow_args(1)
  args.set_string(0, pat_string)
  let value = m_scanner__find_all.invoke_obj(self.0, args)
  args.drop_locals()
  m_scanner__find_all.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn Scanner::find_all_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__find_all_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findAll", b"(Ljava/util/regex/Pattern;)Ljava/util/stream/Stream;",
  false,
)

///|
/// Returns a stream of match results from this scanner.
/// signature: (Ljava/util/regex/Pattern;)Ljava/util/stream/Stream<Ljava/util/regex/MatchResult;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findAll(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::find_all_pattern(
  self : Scanner,
  pattern : T,
) -> @JavaUtilStream.Stream[@JavaUtilRegex.MatchResult]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_scanner__find_all_pattern.invoke_obj_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn Scanner::find_all_pattern_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__find_in_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findInLine", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Attempts to find the next occurrence of a pattern constructed from the specified string, ignoring delimiters.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findInLine(java.lang.String)>
pub fn Scanner::find_in_line(self : Scanner, pattern : String) -> String? {
  let args = m_scanner__find_in_line.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_scanner__find_in_line.invoke_string(self.0, args)
  args.drop_locals()
  m_scanner__find_in_line.release_args()
  value
}

///|
let m_scanner__find_in_line_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findInLine", b"(Ljava/util/regex/Pattern;)Ljava/lang/String;",
  false,
)

///|
/// Attempts to find the next occurrence of the specified pattern ignoring delimiters.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findInLine(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::find_in_line_pattern(
  self : Scanner,
  pattern : T,
) -> String? {
  let value = m_scanner__find_in_line_pattern.invoke_string_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  value
}

///|
let m_scanner__find_within_horizon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findWithinHorizon", b"(Ljava/lang/String;I)Ljava/lang/String;",
  false,
)

///|
/// Attempts to find the next occurrence of a pattern constructed from the specified string, ignoring delimiters.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findWithinHorizon(java.lang.String,%20int)>
pub fn Scanner::find_within_horizon(
  self : Scanner,
  pattern : String,
  horizon : Int32,
) -> String? {
  let args = m_scanner__find_within_horizon.borrow_args(2)
  args.set_string(0, pattern)
  args.set_i32(1, horizon)
  let value = m_scanner__find_within_horizon.invoke_string(self.0, args)
  args.drop_locals()
  m_scanner__find_within_horizon.release_args()
  value
}

///|
let m_scanner__find_within_horizon_pattern_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"findWithinHorizon", b"(Ljava/util/regex/Pattern;I)Ljava/lang/String;",
  false,
)

///|
/// Attempts to find the next occurrence of the specified pattern.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#findWithinHorizon(java.util.regex.Pattern,%20int)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::find_within_horizon_pattern_int(
  self : Scanner,
  pattern : T,
  horizon : Int32,
) -> String? {
  let args = m_scanner__find_within_horizon_pattern_int.borrow_args(2)
  let held0 = pattern.as_pattern().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, horizon)
  let value = m_scanner__find_within_horizon_pattern_int.invoke_string(
    self.0,
    args,
  )
  m_scanner__find_within_horizon_pattern_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_scanner__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNext", b"()Z", false,
)

///|
/// Returns true if this scanner has another token in its input.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNext()>
pub fn Scanner::has_next(self : Scanner) -> Bool {
  let value = m_scanner__has_next.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextBigDecimal", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a `BigDecimal` using the `#nextBigDecimal` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextBigDecimal()>
pub fn Scanner::has_next_big_decimal(self : Scanner) -> Bool {
  let value = m_scanner__has_next_big_decimal.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_big_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextBigInteger", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a `BigInteger` in the default radix using the `#nextBigInteger` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextBigInteger()>
pub fn Scanner::has_next_big_integer(self : Scanner) -> Bool {
  let value = m_scanner__has_next_big_integer.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_big_integer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextBigInteger", b"(I)Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a `BigInteger` in the specified radix using the `#nextBigInteger` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextBigInteger(int)>
pub fn Scanner::has_next_big_integer_int(self : Scanner, radix : Int32) -> Bool {
  let value = m_scanner__has_next_big_integer_int.invoke_bool_i32(self.0, radix)
  value
}

///|
let m_scanner__has_next_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextBoolean", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a boolean value using a case insensitive pattern created from the string "true|false".
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextBoolean()>
pub fn Scanner::has_next_boolean(self : Scanner) -> Bool {
  let value = m_scanner__has_next_boolean.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextByte", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a byte value in the default radix using the `#nextByte` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextByte()>
pub fn Scanner::has_next_byte(self : Scanner) -> Bool {
  let value = m_scanner__has_next_byte.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextByte", b"(I)Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a byte value in the specified radix using the `#nextByte` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextByte(int)>
pub fn Scanner::has_next_byte_int(self : Scanner, radix : Int32) -> Bool {
  let value = m_scanner__has_next_byte_int.invoke_bool_i32(self.0, radix)
  value
}

///|
let m_scanner__has_next_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextDouble", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a double value using the `#nextDouble` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextDouble()>
pub fn Scanner::has_next_double(self : Scanner) -> Bool {
  let value = m_scanner__has_next_double.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextFloat", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a float value using the `#nextFloat` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextFloat()>
pub fn Scanner::has_next_float(self : Scanner) -> Bool {
  let value = m_scanner__has_next_float.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextInt", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as an int value in the default radix using the `#nextInt` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextInt()>
pub fn Scanner::has_next_int(self : Scanner) -> Bool {
  let value = m_scanner__has_next_int.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextInt", b"(I)Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as an int value in the specified radix using the `#nextInt` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextInt(int)>
pub fn Scanner::has_next_int_int(self : Scanner, radix : Int32) -> Bool {
  let value = m_scanner__has_next_int_int.invoke_bool_i32(self.0, radix)
  value
}

///|
let m_scanner__has_next_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextLine", b"()Z", false,
)

///|
/// Returns true if there is another line in the input of this scanner.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextLine()>
pub fn Scanner::has_next_line(self : Scanner) -> Bool {
  let value = m_scanner__has_next_line.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextLong", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a long value in the default radix using the `#nextLong` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextLong()>
pub fn Scanner::has_next_long(self : Scanner) -> Bool {
  let value = m_scanner__has_next_long.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextLong", b"(I)Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a long value in the specified radix using the `#nextLong` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextLong(int)>
pub fn Scanner::has_next_long_int(self : Scanner, radix : Int32) -> Bool {
  let value = m_scanner__has_next_long_int.invoke_bool_i32(self.0, radix)
  value
}

///|
let m_scanner__has_next_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNext", b"(Ljava/util/regex/Pattern;)Z", false,
)

///|
/// Returns true if the next complete token matches the specified pattern.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNext(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::has_next_pattern(
  self : Scanner,
  pattern : T,
) -> Bool {
  let value = m_scanner__has_next_pattern.invoke_bool_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  value
}

///|
let m_scanner__has_next_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextShort", b"()Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a short value in the default radix using the `#nextShort` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextShort()>
pub fn Scanner::has_next_short(self : Scanner) -> Bool {
  let value = m_scanner__has_next_short.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__has_next_short_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNextShort", b"(I)Z", false,
)

///|
/// Returns true if the next token in this scanner's input can be interpreted as a short value in the specified radix using the `#nextShort` method.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNextShort(int)>
pub fn Scanner::has_next_short_int(self : Scanner, radix : Int32) -> Bool {
  let value = m_scanner__has_next_short_int.invoke_bool_i32(self.0, radix)
  value
}

///|
let m_scanner__has_next_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"hasNext", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if the next token matches the pattern constructed from the specified string.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#hasNext(java.lang.String)>
pub fn Scanner::has_next_string(self : Scanner, pattern : String) -> Bool {
  let args = m_scanner__has_next_string.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_scanner__has_next_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_scanner__has_next_string.release_args()
  value
}

///|
let m_scanner__io_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"ioException", b"()Ljava/io/IOException;", false,
)

///|
/// Returns the `IOException` last thrown by this `Scanner`'s underlying `Readable`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#ioException()>
pub fn Scanner::io_exception(self : Scanner) -> @JavaIo.IOException? {
  let value = m_scanner__io_exception.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
  }
}

///|
let m_scanner__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"locale", b"()Ljava/util/Locale;", false,
)

///|
/// Returns this scanner's locale.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#locale()>
pub fn Scanner::locale(self : Scanner) -> Locale? {
  let value = m_scanner__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Locale::from_jobject(obj))
  }
}

///|
let m_scanner__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"match", b"()Ljava/util/regex/MatchResult;", false,
)

///|
/// Returns the match result of the last scanning operation performed by this scanner.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#match()>
pub fn Scanner::match_(self : Scanner) -> @JavaUtilRegex.MatchResult? {
  let value = m_scanner__match_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilRegex.MatchResult::from_jobject(obj))
  }
}

///|
let m_scanner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.File)>
pub fn[T : @JavaIo.IsFile] Scanner::new(
  source : T,
) -> Scanner raise @JniRuntime.JniError {
  let made = m_scanner__new.invoke_new_obj(source.as_file().as_jobject())
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_scanner__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/File;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.File,%20java.nio.charset.Charset)>
pub fn[T0 : @JavaIo.IsFile, T1 : @JavaNioCharset.IsCharset] Scanner::new_charset(
  source : T0,
  charset : T1,
) -> Scanner raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_scanner__new_charset.borrow_args(2)
  let held0 = source.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_scanner__new_charset.invoke_new(args)
  m_scanner__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn Scanner::new_charset_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__new_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified input stream.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Scanner::new_input_stream(
  source : T,
) -> Scanner {
  let made = m_scanner__new_input_stream.invoke_new_obj(
    source.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__new_input_stream_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified input stream.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.InputStream,%20java.nio.charset.Charset)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : @JavaNioCharset.IsCharset] Scanner::new_input_stream_charset(
  source : T0,
  charset : T1,
) -> Scanner raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_scanner__new_input_stream_charset.borrow_args(2)
  let held0 = source.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_scanner__new_input_stream_charset.invoke_new(args)
  m_scanner__new_input_stream_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Scanner::new_input_stream_charset_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__new_input_stream_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/InputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified input stream.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.InputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsInputStream] Scanner::new_input_stream_string(
  source : T,
  charset_name : String,
) -> Scanner {
  let args = m_scanner__new_input_stream_string.borrow_args(2)
  let held0 = source.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_scanner__new_input_stream_string.invoke_new(args)
  args.drop_locals()
  m_scanner__new_input_stream_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__new_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/file/Path;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.file.Path)>
pub fn Scanner::new_path(
  source : @JniRuntime.JObject,
) -> Scanner raise @JniRuntime.JniError {
  let made = m_scanner__new_path.invoke_new_obj(source.as_jobject())
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_scanner__new_path_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.file.Path,%20java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] Scanner::new_path_charset(
  source : @JniRuntime.JObject,
  charset : T,
) -> Scanner raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_scanner__new_path_charset.borrow_args(2)
  let held0 = source.as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_scanner__new_path_charset.invoke_new(args)
  m_scanner__new_path_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn Scanner::new_path_charset_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__new_path_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/file/Path;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.file.Path,%20java.lang.String)>
pub fn Scanner::new_path_string(
  source : @JniRuntime.JObject,
  charset_name : String,
) -> Scanner raise @JniRuntime.JniError {
  let args = m_scanner__new_path_string.borrow_args(2)
  let held0 = source.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_scanner__new_path_string.invoke_new(args)
  args.drop_locals()
  m_scanner__new_path_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_scanner__new_readable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/lang/Readable;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified source.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.lang.Readable)>
pub fn[T : @JavaLang.IsReadable] Scanner::new_readable(source : T) -> Scanner {
  let made = m_scanner__new_readable.invoke_new_obj(
    source.as_readable().as_jobject(),
  )
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__new_readable_byte_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/channels/ReadableByteChannel;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified channel.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.channels.ReadableByteChannel)>
pub fn[T : @JavaNioChannels.IsReadableByteChannel] Scanner::new_readable_byte_channel(
  source : T,
) -> Scanner {
  let made = m_scanner__new_readable_byte_channel.invoke_new_obj(
    source.as_readable_byte_channel().as_jobject(),
  )
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__new_readable_byte_channel_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified channel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.channels.ReadableByteChannel,%20java.nio.charset.Charset)>
pub fn[
  T0 : @JavaNioChannels.IsReadableByteChannel,
  T1 : @JavaNioCharset.IsCharset,
] Scanner::new_readable_byte_channel_charset(
  source : T0,
  charset : T1,
) -> Scanner raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_scanner__new_readable_byte_channel_charset.borrow_args(2)
  let held0 = source.as_readable_byte_channel().as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_scanner__new_readable_byte_channel_charset.invoke_new(args)
  m_scanner__new_readable_byte_channel_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Scanner::new_readable_byte_channel_charset_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__new_readable_byte_channel_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/nio/channels/ReadableByteChannel;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified channel.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.nio.channels.ReadableByteChannel,%20java.lang.String)>
pub fn[T : @JavaNioChannels.IsReadableByteChannel] Scanner::new_readable_byte_channel_string(
  source : T,
  charset_name : String,
) -> Scanner {
  let args = m_scanner__new_readable_byte_channel_string.borrow_args(2)
  let held0 = source.as_readable_byte_channel().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_scanner__new_readable_byte_channel_string.invoke_new(args)
  args.drop_locals()
  m_scanner__new_readable_byte_channel_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified file.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.io.File,%20java.lang.String)>
pub fn[T : @JavaIo.IsFile] Scanner::new_string(
  source : T,
  charset_name : String,
) -> Scanner raise @JniRuntime.JniError {
  let args = m_scanner__new_string.borrow_args(2)
  let held0 = source.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_scanner__new_string.invoke_new(args)
  args.drop_locals()
  m_scanner__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_scanner__new_string_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new `Scanner` that produces values scanned from the specified string.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#Scanner(java.lang.String)>
pub fn Scanner::new_string_void(source : String) -> Scanner {
  let args = m_scanner__new_string_void.borrow_args(1)
  args.set_string(0, source)
  let made = m_scanner__new_string_void.invoke_new(args)
  args.drop_locals()
  m_scanner__new_string_void.release_args()
  match made {
    Some(obj) => Scanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scanner__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"next", b"()Ljava/lang/String;", false,
)

///|
/// Finds and returns the next complete token from this scanner.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#next()>
pub fn Scanner::next(self : Scanner) -> String? {
  let value = m_scanner__next.invoke_string_0(self.0)
  value
}

///|
let m_scanner__next_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextBigDecimal", b"()Ljava/math/BigDecimal;", false,
)

///|
/// Scans the next token of the input as a `java.math.BigDecimal` BigDecimal}.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextBigDecimal()>
pub fn Scanner::next_big_decimal(self : Scanner) -> @JavaMath.BigDecimal? {
  let value = m_scanner__next_big_decimal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigDecimal::from_jobject(obj))
  }
}

///|
let m_scanner__next_big_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextBigInteger", b"()Ljava/math/BigInteger;", false,
)

///|
/// Scans the next token of the input as a `java.math.BigInteger` BigInteger}.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextBigInteger()>
pub fn Scanner::next_big_integer(self : Scanner) -> @JavaMath.BigInteger? {
  let value = m_scanner__next_big_integer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_scanner__next_big_integer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextBigInteger", b"(I)Ljava/math/BigInteger;", false,
)

///|
/// Scans the next token of the input as a `java.math.BigInteger` BigInteger}.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextBigInteger(int)>
pub fn Scanner::next_big_integer_int(
  self : Scanner,
  radix : Int32,
) -> @JavaMath.BigInteger? {
  let value = m_scanner__next_big_integer_int.invoke_obj_i32(self.0, radix)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_scanner__next_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextBoolean", b"()Z", false,
)

///|
/// Scans the next token of the input into a boolean value and returns that value.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextBoolean()>
pub fn Scanner::next_boolean(self : Scanner) -> Bool {
  let value = m_scanner__next_boolean.invoke_bool_0(self.0)
  value
}

///|
let m_scanner__next_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextByte", b"()B", false,
)

///|
/// Scans the next token of the input as a `byte`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextByte()>
pub fn Scanner::next_byte(self : Scanner) -> Byte {
  let value = m_scanner__next_byte.invoke_byte_0(self.0)
  value
}

///|
let m_scanner__next_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextByte", b"(I)B", false,
)

///|
/// Scans the next token of the input as a `byte`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextByte(int)>
pub fn Scanner::next_byte_int(self : Scanner, radix : Int32) -> Byte {
  let args = m_scanner__next_byte_int.borrow_args(1)
  args.set_i32(0, radix)
  let value = m_scanner__next_byte_int.invoke_byte(self.0, args)
  m_scanner__next_byte_int.release_args()
  value
}

///|
let m_scanner__next_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextDouble", b"()D", false,
)

///|
/// Scans the next token of the input as a `double`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextDouble()>
pub fn Scanner::next_double(self : Scanner) -> Double {
  let value = m_scanner__next_double.invoke_f64_0(self.0)
  value
}

///|
let m_scanner__next_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextFloat", b"()F", false,
)

///|
/// Scans the next token of the input as a `float`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextFloat()>
pub fn Scanner::next_float(self : Scanner) -> Float {
  let value = m_scanner__next_float.invoke_f32_0(self.0)
  value
}

///|
let m_scanner__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextInt", b"()I", false,
)

///|
/// Scans the next token of the input as an `int`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextInt()>
pub fn Scanner::next_int(self : Scanner) -> Int32 {
  let value = m_scanner__next_int.invoke_i32_0(self.0)
  value
}

///|
let m_scanner__next_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextInt", b"(I)I", false,
)

///|
/// Scans the next token of the input as an `int`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextInt(int)>
pub fn Scanner::next_int_int(self : Scanner, radix : Int32) -> Int32 {
  let value = m_scanner__next_int_int.invoke_i32_i32(self.0, radix)
  value
}

///|
let m_scanner__next_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextLine", b"()Ljava/lang/String;", false,
)

///|
/// Advances this scanner past the current line and returns the input that was skipped.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextLine()>
pub fn Scanner::next_line(self : Scanner) -> String? {
  let value = m_scanner__next_line.invoke_string_0(self.0)
  value
}

///|
let m_scanner__next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextLong", b"()J", false,
)

///|
/// Scans the next token of the input as a `long`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextLong()>
pub fn Scanner::next_long(self : Scanner) -> Int64 {
  let value = m_scanner__next_long.invoke_i64_0(self.0)
  value
}

///|
let m_scanner__next_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextLong", b"(I)J", false,
)

///|
/// Scans the next token of the input as a `long`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextLong(int)>
pub fn Scanner::next_long_int(self : Scanner, radix : Int32) -> Int64 {
  let value = m_scanner__next_long_int.invoke_i64_i32(self.0, radix)
  value
}

///|
let m_scanner__next_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"next", b"(Ljava/util/regex/Pattern;)Ljava/lang/String;",
  false,
)

///|
/// Returns the next token if it matches the specified pattern.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#next(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::next_pattern(
  self : Scanner,
  pattern : T,
) -> String? {
  let value = m_scanner__next_pattern.invoke_string_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  value
}

///|
let m_scanner__next_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextShort", b"()S", false,
)

///|
/// Scans the next token of the input as a `short`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextShort()>
pub fn Scanner::next_short(self : Scanner) -> Int16 {
  let value = m_scanner__next_short.invoke_i16_0(self.0)
  value
}

///|
let m_scanner__next_short_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"nextShort", b"(I)S", false,
)

///|
/// Scans the next token of the input as a `short`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#nextShort(int)>
pub fn Scanner::next_short_int(self : Scanner, radix : Int32) -> Int16 {
  let args = m_scanner__next_short_int.borrow_args(1)
  args.set_i32(0, radix)
  let value = m_scanner__next_short_int.invoke_i16(self.0, args)
  m_scanner__next_short_int.release_args()
  value
}

///|
let m_scanner__next_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"next", b"(Ljava/lang/String;)Ljava/lang/String;", false,
)

///|
/// Returns the next token if it matches the pattern constructed from the specified string.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#next(java.lang.String)>
pub fn Scanner::next_string(self : Scanner, pattern : String) -> String? {
  let args = m_scanner__next_string.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_scanner__next_string.invoke_string(self.0, args)
  args.drop_locals()
  m_scanner__next_string.release_args()
  value
}

///|
let m_scanner__radix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"radix", b"()I", false,
)

///|
/// Returns this scanner's default radix.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#radix()>
pub fn Scanner::radix(self : Scanner) -> Int32 {
  let value = m_scanner__radix.invoke_i32_0(self.0)
  value
}

///|
let m_scanner__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"remove", b"()V", false,
)

///|
/// The remove operation is not supported by this implementation of `Iterator`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#remove()>
pub fn Scanner::remove(self : Scanner) -> Unit {
  m_scanner__remove.invoke_void_0(self.0)
}

///|
let m_scanner__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"reset", b"()Ljava/util/Scanner;", false,
)

///|
/// Resets this scanner.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#reset()>
pub fn Scanner::reset(self : Scanner) -> Scanner? {
  let value = m_scanner__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"skip", b"(Ljava/lang/String;)Ljava/util/Scanner;", false,
)

///|
/// Skips input that matches a pattern constructed from the specified string.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#skip(java.lang.String)>
pub fn Scanner::skip(self : Scanner, pattern : String) -> Scanner? {
  let args = m_scanner__skip.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_scanner__skip.invoke_obj(self.0, args)
  args.drop_locals()
  m_scanner__skip.release_args()
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__skip_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"skip", b"(Ljava/util/regex/Pattern;)Ljava/util/Scanner;",
  false,
)

///|
/// Skips input that matches the specified pattern, ignoring delimiters.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#skip(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::skip_pattern(
  self : Scanner,
  pattern : T,
) -> Scanner? {
  let value = m_scanner__skip_pattern.invoke_obj_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the string representation of this `Scanner`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#toString()>
pub fn Scanner::to_string_(self : Scanner) -> String? {
  let value = m_scanner__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_scanner__tokens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"tokens", b"()Ljava/util/stream/Stream;", false,
)

///|
/// Returns a stream of delimiter-separated tokens from this scanner.
/// signature: ()Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Scanner#tokens()>
pub fn Scanner::tokens(
  self : Scanner,
) -> @JavaUtilStream.Stream[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_scanner__tokens.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn Scanner::tokens_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_scanner__use_delimiter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"useDelimiter", b"(Ljava/lang/String;)Ljava/util/Scanner;",
  false,
)

///|
/// Sets this scanner's delimiting pattern to a pattern constructed from the specified `String`.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#useDelimiter(java.lang.String)>
pub fn Scanner::use_delimiter(self : Scanner, pattern : String) -> Scanner? {
  let args = m_scanner__use_delimiter.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_scanner__use_delimiter.invoke_obj(self.0, args)
  args.drop_locals()
  m_scanner__use_delimiter.release_args()
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__use_delimiter_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"useDelimiter", b"(Ljava/util/regex/Pattern;)Ljava/util/Scanner;",
  false,
)

///|
/// Sets this scanner's delimiting pattern to the specified pattern.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#useDelimiter(java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] Scanner::use_delimiter_pattern(
  self : Scanner,
  pattern : T,
) -> Scanner? {
  let value = m_scanner__use_delimiter_pattern.invoke_obj_obj(
    self.0,
    pattern.as_pattern().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__use_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"useLocale", b"(Ljava/util/Locale;)Ljava/util/Scanner;",
  false,
)

///|
/// Sets this scanner's locale to the specified locale.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#useLocale(java.util.Locale)>
pub fn[T : IsLocale] Scanner::use_locale(
  self : Scanner,
  locale : T,
) -> Scanner? {
  let value = m_scanner__use_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
let m_scanner__use_radix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Scanner", b"useRadix", b"(I)Ljava/util/Scanner;", false,
)

///|
/// Sets this scanner's default radix to the specified radix.
/// Docs: <https://developer.android.com/reference/java/util/Scanner#useRadix(int)>
pub fn Scanner::use_radix(self : Scanner, radix : Int32) -> Scanner? {
  let value = m_scanner__use_radix.invoke_obj_i32(self.0, radix)
  match value {
    None => None
    Some(obj) => Some(Scanner::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Scanner::cast(obj : T) -> Scanner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Scanner::for_each_remaining(
  self : Scanner,
  action : T,
) -> Unit {
  let super_ : Iterator[@JavaLang.JString] = Iterator::from_jobject(self.0)
  super_.for_each_remaining(action)
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.JString?` (`None` for Java `null`).
pub fn Scanner::iter(self : Scanner) -> Iter[@JavaLang.JString?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.JString::from_jobject(x))
    }
  })
}
