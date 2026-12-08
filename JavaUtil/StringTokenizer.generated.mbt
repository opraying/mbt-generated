///|
/// The string tokenizer class allows an application to break a string into tokens.
/// signature: Ljava/lang/Object;Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer>
/// java: java.util.StringTokenizer
pub struct StringTokenizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringTokenizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringTokenizer with fn from_jobject(obj) {
  StringTokenizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringTokenizer with fn static_class_name() {
  Some(b"java/util/StringTokenizer")
}

///|
pub impl Eq for StringTokenizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringTokenizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringTokenizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringTokenizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringTokenizer with Eq::{equal, not_equal}

///|
pub extend StringTokenizer with Hash::{hash_combine, hash}

///|
pub extend StringTokenizer with Show::{output, to_string}

///|
pub impl @debug.Debug for StringTokenizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringTokenizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringTokenizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringTokenizer {
  fn as_string_tokenizer(Self) -> StringTokenizer
}

///|
pub impl IsStringTokenizer for StringTokenizer with fn as_string_tokenizer(self) {
  self
}

///|
pub extend StringTokenizer with IsStringTokenizer::{as_string_tokenizer}

///|
pub impl @JavaLang.IsObject for StringTokenizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringTokenizer with @JavaLang.IsObject::{as_object}

///|
pub impl IsEnumeration for StringTokenizer with fn as_enumeration(self) {
  Enumeration::from_jobject(self.0)
}

///|
pub extend StringTokenizer with IsEnumeration::{as_enumeration}

///|
let m_string_tokenizer__count_tokens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"countTokens", b"()I", false,
)

///|
/// Calculates the number of times that this tokenizer's `nextToken` method can be called before it generates an exception.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#countTokens()>
pub fn StringTokenizer::count_tokens(self : StringTokenizer) -> Int32 {
  let value = m_string_tokenizer__count_tokens.invoke_i32_0(self.0)
  value
}

///|
let m_string_tokenizer__has_more_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"hasMoreElements", b"()Z", false,
)

///|
/// Returns the same value as the `hasMoreTokens` method.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#hasMoreElements()>
pub fn StringTokenizer::has_more_elements(self : StringTokenizer) -> Bool {
  let value = m_string_tokenizer__has_more_elements.invoke_bool_0(self.0)
  value
}

///|
let m_string_tokenizer__has_more_tokens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"hasMoreTokens", b"()Z", false,
)

///|
/// Tests if there are more tokens available from this tokenizer's string.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#hasMoreTokens()>
pub fn StringTokenizer::has_more_tokens(self : StringTokenizer) -> Bool {
  let value = m_string_tokenizer__has_more_tokens.invoke_bool_0(self.0)
  value
}

///|
let m_string_tokenizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a string tokenizer for the specified string.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#StringTokenizer(java.lang.String)>
pub fn StringTokenizer::new(str : String) -> StringTokenizer {
  let args = m_string_tokenizer__new.borrow_args(1)
  args.set_string(0, str)
  let made = m_string_tokenizer__new.invoke_new(args)
  args.drop_locals()
  m_string_tokenizer__new.release_args()
  match made {
    Some(obj) => StringTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_tokenizer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a string tokenizer for the specified string.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#StringTokenizer(java.lang.String,%20java.lang.String)>
pub fn StringTokenizer::new_string(
  str : String,
  delim : String,
) -> StringTokenizer {
  let args = m_string_tokenizer__new_string.borrow_args(2)
  args.set_string(0, str)
  args.set_string(1, delim)
  let made = m_string_tokenizer__new_string.invoke_new(args)
  args.drop_locals()
  m_string_tokenizer__new_string.release_args()
  match made {
    Some(obj) => StringTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_tokenizer__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Z)V",
  false,
)

///|
/// Constructs a string tokenizer for the specified string.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#StringTokenizer(java.lang.String,%20java.lang.String,%20boolean)>
pub fn StringTokenizer::new_string_bool(
  str : String,
  delim : String,
  return_delims : Bool,
) -> StringTokenizer {
  let args = m_string_tokenizer__new_string_bool.borrow_args(3)
  args.set_string(0, str)
  args.set_string(1, delim)
  args.set_bool(2, return_delims)
  let made = m_string_tokenizer__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_string_tokenizer__new_string_bool.release_args()
  match made {
    Some(obj) => StringTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_tokenizer__next_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"nextElement", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the same value as the `nextToken` method, except that its declared return value is `Object` rather than `String`.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#nextElement()>
pub fn StringTokenizer::next_element(
  self : StringTokenizer,
) -> @JavaLang.Object? {
  let value = m_string_tokenizer__next_element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_string_tokenizer__next_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"nextToken", b"()Ljava/lang/String;", false,
)

///|
/// Returns the next token from this string tokenizer.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#nextToken()>
pub fn StringTokenizer::next_token(self : StringTokenizer) -> String? {
  let value = m_string_tokenizer__next_token.invoke_string_0(self.0)
  value
}

///|
let m_string_tokenizer__next_token_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringTokenizer", b"nextToken", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the next token in this string tokenizer's string.
/// Docs: <https://developer.android.com/reference/java/util/StringTokenizer#nextToken(java.lang.String)>
pub fn StringTokenizer::next_token_string(
  self : StringTokenizer,
  delim : String,
) -> String? {
  let args = m_string_tokenizer__next_token_string.borrow_args(1)
  args.set_string(0, delim)
  let value = m_string_tokenizer__next_token_string.invoke_string(self.0, args)
  args.drop_locals()
  m_string_tokenizer__next_token_string.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StringTokenizer::cast(
  obj : T,
) -> StringTokenizer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an `Iterator` that traverses the remaining elements covered by this enumeration.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Enumeration#asIterator()>
pub fn StringTokenizer::as_iterator(
  self : StringTokenizer,
) -> Iterator[@JavaLang.Object]? raise @JniRuntime.JniError {
  let super_ : Enumeration[@JavaLang.Object] = Enumeration::from_jobject(self.0)
  super_.as_iterator()
}

///|
/// Iterate this `java.util.Enumeration` with MoonBit `Iter`.
/// Consumes this enumeration: one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.Object?` (`None` for Java `null`).
pub fn StringTokenizer::iter(self : StringTokenizer) -> Iter[@JavaLang.Object?] {
  @JniRuntime.java_enumeration_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.Object::from_jobject(x))
    }
  })
}
