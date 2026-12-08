///|
/// Sanitizes the Query portion of a URL.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer>
/// java: android.net.UrlQuerySanitizer
pub struct UrlQuerySanitizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer with fn from_jobject(obj) {
  UrlQuerySanitizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer with fn static_class_name() {
  Some(b"android/net/UrlQuerySanitizer")
}

///|
pub impl Eq for UrlQuerySanitizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UrlQuerySanitizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UrlQuerySanitizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UrlQuerySanitizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UrlQuerySanitizer with Eq::{equal, not_equal}

///|
pub extend UrlQuerySanitizer with Hash::{hash_combine, hash}

///|
pub extend UrlQuerySanitizer with Show::{output, to_string}

///|
pub impl @debug.Debug for UrlQuerySanitizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UrlQuerySanitizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UrlQuerySanitizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsUrlQuerySanitizer {
  fn as_url_query_sanitizer(Self) -> UrlQuerySanitizer
}

///|
pub impl IsUrlQuerySanitizer for UrlQuerySanitizer with fn as_url_query_sanitizer(
  self,
) {
  self
}

///|
pub extend UrlQuerySanitizer with IsUrlQuerySanitizer::{as_url_query_sanitizer}

///|
pub impl @JavaLang.IsObject for UrlQuerySanitizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UrlQuerySanitizer with @JavaLang.IsObject::{as_object}

///|
let m_url_query_sanitizer__add_sanitized_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"addSanitizedEntry", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Record a sanitized parameter-value pair.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#addSanitizedEntry(java.lang.String,%20java.lang.String)>
pub fn UrlQuerySanitizer::add_sanitized_entry(
  self : UrlQuerySanitizer,
  parameter : String,
  value : String,
) -> Unit {
  let args = m_url_query_sanitizer__add_sanitized_entry.borrow_args(2)
  args.set_string(0, parameter)
  args.set_string(1, value)
  m_url_query_sanitizer__add_sanitized_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__add_sanitized_entry.release_args()
}

///|
let m_url_query_sanitizer__all_but_nul_and_angle_brackets_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAllButNulAndAngleBracketsLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that allows any special characters except angle brackets ('') and Nul ('\0').
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAllButNulAndAngleBracketsLegal()>
pub fn UrlQuerySanitizer::all_but_nul_and_angle_brackets_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__all_but_nul_and_angle_brackets_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__all_but_nul_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAllButNulLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that allows everything except Nul ('\0') characters.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAllButNulLegal()>
pub fn UrlQuerySanitizer::all_but_nul_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__all_but_nul_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__all_but_whitespace_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAllButWhitespaceLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that allows everything except Nul ('\0') characters, space (' '), and other whitespace characters.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAllButWhitespaceLegal()>
pub fn UrlQuerySanitizer::all_but_whitespace_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__all_but_whitespace_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__all_illegal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAllIllegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that does not allow any special characters, and also does not allow script URLs.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAllIllegal()>
pub fn UrlQuerySanitizer::all_illegal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__all_illegal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__allow_unregistered_paramaters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAllowUnregisteredParamaters", b"()Z", false,
)

///|
/// Get whether or not unregistered parameters are allowed.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAllowUnregisteredParamaters()>
pub fn UrlQuerySanitizer::allow_unregistered_paramaters(
  self : UrlQuerySanitizer,
) -> Bool {
  let value = m_url_query_sanitizer__allow_unregistered_paramaters.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_url_query_sanitizer__amp_and_space_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAmpAndSpaceLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that does not allow any special characters except ampersand ('&') and space (' ').
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAmpAndSpaceLegal()>
pub fn UrlQuerySanitizer::amp_and_space_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__amp_and_space_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__amp_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getAmpLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that does not allow any special characters except ampersand ('&').
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getAmpLegal()>
pub fn UrlQuerySanitizer::amp_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__amp_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"clear", b"()V", false,
)

///|
/// Clear the existing entries.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#clear()>
pub fn UrlQuerySanitizer::clear(self : UrlQuerySanitizer) -> Unit {
  m_url_query_sanitizer__clear.invoke_void_0(self.0)
}

///|
let m_url_query_sanitizer__decode_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"decodeHexDigit", b"(C)I", false,
)

///|
/// Convert a character that represents a hexidecimal digit into an integer.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#decodeHexDigit(char)>
pub fn UrlQuerySanitizer::decode_hex_digit(
  self : UrlQuerySanitizer,
  c : UInt16,
) -> Int32 {
  let args = m_url_query_sanitizer__decode_hex_digit.borrow_args(1)
  args.set_u16(0, c)
  let value = m_url_query_sanitizer__decode_hex_digit.invoke_i32(self.0, args)
  m_url_query_sanitizer__decode_hex_digit.release_args()
  value
}

///|
let m_url_query_sanitizer__get_effective_value_sanitizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getEffectiveValueSanitizer", b"(Ljava/lang/String;)Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  false,
)

///|
/// Get the effective value sanitizer for a parameter.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getEffectiveValueSanitizer(java.lang.String)>
pub fn UrlQuerySanitizer::get_effective_value_sanitizer(
  self : UrlQuerySanitizer,
  parameter : String,
) -> UrlQuerySanitizer_ValueSanitizer? {
  let args = m_url_query_sanitizer__get_effective_value_sanitizer.borrow_args(1)
  args.set_string(0, parameter)
  let value = m_url_query_sanitizer__get_effective_value_sanitizer.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_query_sanitizer__get_effective_value_sanitizer.release_args()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getValue", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Get the value for a parameter in the current sanitized query.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getValue(java.lang.String)>
pub fn UrlQuerySanitizer::get_value(
  self : UrlQuerySanitizer,
  parameter : String,
) -> String? {
  let args = m_url_query_sanitizer__get_value.borrow_args(1)
  args.set_string(0, parameter)
  let value = m_url_query_sanitizer__get_value.invoke_string(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__get_value.release_args()
  value
}

///|
let m_url_query_sanitizer__get_value_sanitizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getValueSanitizer", b"(Ljava/lang/String;)Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  false,
)

///|
/// Get the value sanitizer for a parameter.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getValueSanitizer(java.lang.String)>
pub fn UrlQuerySanitizer::get_value_sanitizer(
  self : UrlQuerySanitizer,
  parameter : String,
) -> UrlQuerySanitizer_ValueSanitizer? {
  let args = m_url_query_sanitizer__get_value_sanitizer.borrow_args(1)
  args.set_string(0, parameter)
  let value = m_url_query_sanitizer__get_value_sanitizer.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_query_sanitizer__get_value_sanitizer.release_args()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__has_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"hasParameter", b"(Ljava/lang/String;)Z", false,
)

///|
/// Check if a parameter exists in the current sanitized query.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#hasParameter(java.lang.String)>
pub fn UrlQuerySanitizer::has_parameter(
  self : UrlQuerySanitizer,
  parameter : String,
) -> Bool {
  let args = m_url_query_sanitizer__has_parameter.borrow_args(1)
  args.set_string(0, parameter)
  let value = m_url_query_sanitizer__has_parameter.invoke_bool(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__has_parameter.release_args()
  value
}

///|
let m_url_query_sanitizer__is_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"isHexDigit", b"(C)Z", false,
)

///|
/// Test if a character is a hexidecimal digit.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#isHexDigit(char)>
pub fn UrlQuerySanitizer::is_hex_digit(
  self : UrlQuerySanitizer,
  c : UInt16,
) -> Bool {
  let args = m_url_query_sanitizer__is_hex_digit.borrow_args(1)
  args.set_u16(0, c)
  let value = m_url_query_sanitizer__is_hex_digit.invoke_bool(self.0, args)
  m_url_query_sanitizer__is_hex_digit.release_args()
  value
}

///|
let m_url_query_sanitizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"<init>", b"()V", false,
)

///|
/// Constructs a UrlQuerySanitizer.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#UrlQuerySanitizer()>
pub fn UrlQuerySanitizer::new() -> UrlQuerySanitizer {
  let made = m_url_query_sanitizer__new.invoke_new_0()
  match made {
    Some(obj) => UrlQuerySanitizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UrlQuerySanitizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_query_sanitizer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a UrlQuerySanitizer and parses a URL.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#UrlQuerySanitizer(java.lang.String)>
pub fn UrlQuerySanitizer::new_string(url : String) -> UrlQuerySanitizer {
  let args = m_url_query_sanitizer__new_string.borrow_args(1)
  args.set_string(0, url)
  let made = m_url_query_sanitizer__new_string.invoke_new(args)
  args.drop_locals()
  m_url_query_sanitizer__new_string.release_args()
  match made {
    Some(obj) => UrlQuerySanitizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UrlQuerySanitizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_query_sanitizer__parameter_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getParameterList", b"()Ljava/util/List;", false,
)

///|
/// An array list of all of the parameter-value pairs in the sanitized query, in the order they appeared in the query.
/// signature: ()Ljava/util/List<Landroid/net/UrlQuerySanitizer$ParameterValuePair;>;
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getParameterList()>
pub fn UrlQuerySanitizer::parameter_list(
  self : UrlQuerySanitizer,
) -> @JavaUtil.List[UrlQuerySanitizer_ParameterValuePair]? {
  let value = m_url_query_sanitizer__parameter_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__parameter_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getParameterSet", b"()Ljava/util/Set;", false,
)

///|
/// Get a set of all of the parameters found in the sanitized query.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getParameterSet()>
pub fn UrlQuerySanitizer::parameter_set(
  self : UrlQuerySanitizer,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_url_query_sanitizer__parameter_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__parse_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"parseEntry", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Parse an escaped parameter-value pair.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#parseEntry(java.lang.String,%20java.lang.String)>
pub fn UrlQuerySanitizer::parse_entry(
  self : UrlQuerySanitizer,
  parameter : String,
  value : String,
) -> Unit {
  let args = m_url_query_sanitizer__parse_entry.borrow_args(2)
  args.set_string(0, parameter)
  args.set_string(1, value)
  m_url_query_sanitizer__parse_entry.invoke_void(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__parse_entry.release_args()
}

///|
let m_url_query_sanitizer__parse_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"parseQuery", b"(Ljava/lang/String;)V", false,
)

///|
/// Parse a query. A query string is any number of parameter-value clauses separated by any non-zero number of ampersands.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#parseQuery(java.lang.String)>
pub fn UrlQuerySanitizer::parse_query(
  self : UrlQuerySanitizer,
  query : String,
) -> Unit {
  let args = m_url_query_sanitizer__parse_query.borrow_args(1)
  args.set_string(0, query)
  m_url_query_sanitizer__parse_query.invoke_void(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__parse_query.release_args()
}

///|
let m_url_query_sanitizer__parse_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"parseUrl", b"(Ljava/lang/String;)V", false,
)

///|
/// Parse the query parameters out of an encoded URL.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#parseUrl(java.lang.String)>
pub fn UrlQuerySanitizer::parse_url(
  self : UrlQuerySanitizer,
  url : String,
) -> Unit {
  let args = m_url_query_sanitizer__parse_url.borrow_args(1)
  args.set_string(0, url)
  m_url_query_sanitizer__parse_url.invoke_void(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__parse_url.release_args()
}

///|
let m_url_query_sanitizer__prefer_first_repeated_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getPreferFirstRepeatedParameter", b"()Z", false,
)

///|
/// Get whether or not the first occurrence of a repeated parameter is preferred.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getPreferFirstRepeatedParameter()>
pub fn UrlQuerySanitizer::prefer_first_repeated_parameter(
  self : UrlQuerySanitizer,
) -> Bool {
  let value = m_url_query_sanitizer__prefer_first_repeated_parameter.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_url_query_sanitizer__register_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"registerParameter", b"(Ljava/lang/String;Landroid/net/UrlQuerySanitizer$ValueSanitizer;)V",
  false,
)

///|
/// Register a value sanitizer for a particular parameter.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#registerParameter(java.lang.String,%20android.net.UrlQuerySanitizer.ValueSanitizer)>
pub fn[T : IsUrlQuerySanitizer_ValueSanitizer] UrlQuerySanitizer::register_parameter(
  self : UrlQuerySanitizer,
  parameter : String,
  value_sanitizer : T,
) -> Unit {
  let args = m_url_query_sanitizer__register_parameter.borrow_args(2)
  args.set_string(0, parameter)
  let held1 = value_sanitizer
    .as_url_query_sanitizer_value_sanitizer()
    .as_jobject()
  args.set_obj(1, held1)
  m_url_query_sanitizer__register_parameter.invoke_void(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__register_parameter.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_url_query_sanitizer__register_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"registerParameters", b"([Ljava/lang/String;Landroid/net/UrlQuerySanitizer$ValueSanitizer;)V",
  false,
)

///|
/// Register a value sanitizer for an array of parameters.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#registerParameters(java.lang.String[],%20android.net.UrlQuerySanitizer.ValueSanitizer)>
pub fn[T : IsUrlQuerySanitizer_ValueSanitizer] UrlQuerySanitizer::register_parameters(
  self : UrlQuerySanitizer,
  parameters : @JniRuntime.JObjectArray[@JavaLang.JString],
  value_sanitizer : T,
) -> Unit {
  m_url_query_sanitizer__register_parameters.invoke_void_obj_obj(
    self.0,
    parameters.as_jobject(),
    value_sanitizer.as_url_query_sanitizer_value_sanitizer().as_jobject(),
  )
}

///|
let m_url_query_sanitizer__set_allow_unregistered_paramaters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"setAllowUnregisteredParamaters", b"(Z)V", false,
)

///|
/// Set whether or not unregistered parameters are allowed.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#setAllowUnregisteredParamaters(boolean)>
pub fn UrlQuerySanitizer::set_allow_unregistered_paramaters(
  self : UrlQuerySanitizer,
  allow_unregistered_paramaters : Bool,
) -> Unit {
  m_url_query_sanitizer__set_allow_unregistered_paramaters.invoke_void_bool(
    self.0,
    allow_unregistered_paramaters,
  )
}

///|
let m_url_query_sanitizer__set_prefer_first_repeated_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"setPreferFirstRepeatedParameter", b"(Z)V",
  false,
)

///|
/// Set whether or not the first occurrence of a repeated parameter is preferred.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#setPreferFirstRepeatedParameter(boolean)>
pub fn UrlQuerySanitizer::set_prefer_first_repeated_parameter(
  self : UrlQuerySanitizer,
  prefer_first_repeated_parameter : Bool,
) -> Unit {
  m_url_query_sanitizer__set_prefer_first_repeated_parameter.invoke_void_bool(
    self.0,
    prefer_first_repeated_parameter,
  )
}

///|
let m_url_query_sanitizer__set_unregistered_parameter_value_sanitizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"setUnregisteredParameterValueSanitizer", b"(Landroid/net/UrlQuerySanitizer$ValueSanitizer;)V",
  false,
)

///|
/// Set the value sanitizer used when processing unregistered parameter values.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#setUnregisteredParameterValueSanitizer(android.net.UrlQuerySanitizer.ValueSanitizer)>
pub fn[T : IsUrlQuerySanitizer_ValueSanitizer] UrlQuerySanitizer::set_unregistered_parameter_value_sanitizer(
  self : UrlQuerySanitizer,
  sanitizer : T,
) -> Unit {
  m_url_query_sanitizer__set_unregistered_parameter_value_sanitizer.invoke_void_obj(
    self.0,
    sanitizer.as_url_query_sanitizer_value_sanitizer().as_jobject(),
  )
}

///|
let m_url_query_sanitizer__space_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getSpaceLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that does not allow any special characters except space (' ').
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getSpaceLegal()>
pub fn UrlQuerySanitizer::space_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__space_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__unescape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"unescape", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#unescape(java.lang.String)>
pub fn UrlQuerySanitizer::unescape(
  self : UrlQuerySanitizer,
  string : String,
) -> String? {
  let args = m_url_query_sanitizer__unescape.borrow_args(1)
  args.set_string(0, string)
  let value = m_url_query_sanitizer__unescape.invoke_string(self.0, args)
  args.drop_locals()
  m_url_query_sanitizer__unescape.release_args()
  value
}

///|
let m_url_query_sanitizer__unregistered_parameter_value_sanitizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getUnregisteredParameterValueSanitizer", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  false,
)

///|
/// Get the current value sanitizer used when processing unregistered parameter values.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getUnregisteredParameterValueSanitizer()>
pub fn UrlQuerySanitizer::unregistered_parameter_value_sanitizer(
  self : UrlQuerySanitizer,
) -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__unregistered_parameter_value_sanitizer.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__url_and_space_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getUrlAndSpaceLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that allows all the characters used by encoded URLs and allows spaces, which are not technically legal in encoded URLs, but commonly appear anyway.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getUrlAndSpaceLegal()>
pub fn UrlQuerySanitizer::url_and_space_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__url_and_space_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
let m_url_query_sanitizer__url_legal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer", b"getUrlLegal", b"()Landroid/net/UrlQuerySanitizer$ValueSanitizer;",
  true,
)

///|
/// Return a value sanitizer that allows all the characters used by encoded URLs.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer#getUrlLegal()>
pub fn UrlQuerySanitizer::url_legal() -> UrlQuerySanitizer_ValueSanitizer? {
  let value = m_url_query_sanitizer__url_legal.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UrlQuerySanitizer_ValueSanitizer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UrlQuerySanitizer::cast(
  obj : T,
) -> UrlQuerySanitizer? {
  @JniRuntime.cast(obj.as_jobject())
}
