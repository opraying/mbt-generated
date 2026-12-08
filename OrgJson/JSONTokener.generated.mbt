///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener>
/// java: org.json.JSONTokener
pub struct JSONTokener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JSONTokener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JSONTokener with fn from_jobject(obj) {
  JSONTokener(obj)
}

///|
pub impl @JniRuntime.JavaObject for JSONTokener with fn static_class_name() {
  Some(b"org/json/JSONTokener")
}

///|
pub impl Eq for JSONTokener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JSONTokener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JSONTokener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JSONTokener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JSONTokener with Eq::{equal, not_equal}

///|
pub extend JSONTokener with Hash::{hash_combine, hash}

///|
pub extend JSONTokener with Show::{output, to_string}

///|
pub impl @debug.Debug for JSONTokener with fn to_repr(self) {
  @debug.Repr::opaque_("JSONTokener", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JSONTokener with @debug.Debug::{to_repr}

///|
pub(open) trait IsJSONTokener {
  fn as_json_tokener(Self) -> JSONTokener
}

///|
pub impl IsJSONTokener for JSONTokener with fn as_json_tokener(self) {
  self
}

///|
pub extend JSONTokener with IsJSONTokener::{as_json_tokener}

///|
pub impl @JavaLang.IsObject for JSONTokener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JSONTokener with @JavaLang.IsObject::{as_object}

///|
let m_json_tokener__back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"back", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#back()>
pub fn JSONTokener::back(self : JSONTokener) -> Unit {
  m_json_tokener__back.invoke_void_0(self.0)
}

///|
let m_json_tokener__dehexchar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"dehexchar", b"(C)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#dehexchar(char)>
pub fn JSONTokener::dehexchar(hex : UInt16) -> Int32 {
  let args = m_json_tokener__dehexchar.borrow_args(1)
  args.set_u16(0, hex)
  let value = m_json_tokener__dehexchar.invoke_static_i32(args)
  m_json_tokener__dehexchar.release_args()
  value
}

///|
let m_json_tokener__more : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"more", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#more()>
pub fn JSONTokener::more(self : JSONTokener) -> Bool {
  let value = m_json_tokener__more.invoke_bool_0(self.0)
  value
}

///|
let m_json_tokener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#JSONTokener(java.lang.String)>
pub fn JSONTokener::new(in_ : String) -> JSONTokener {
  let args = m_json_tokener__new.borrow_args(1)
  args.set_string(0, in_)
  let made = m_json_tokener__new.invoke_new(args)
  args.drop_locals()
  m_json_tokener__new.release_args()
  match made {
    Some(obj) => JSONTokener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONTokener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_tokener__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"next", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#next()>
pub fn JSONTokener::next(self : JSONTokener) -> UInt16 {
  let value = m_json_tokener__next.invoke_char_0(self.0)
  value
}

///|
let m_json_tokener__next_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"next", b"(C)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#next(char)>
pub fn JSONTokener::next_char(
  self : JSONTokener,
  c : UInt16,
) -> UInt16 raise @JniRuntime.JniError {
  let args = m_json_tokener__next_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_json_tokener__next_char.invoke_char(self.0, args)
  m_json_tokener__next_char.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_tokener__next_clean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"nextClean", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#nextClean()>
pub fn JSONTokener::next_clean(
  self : JSONTokener,
) -> UInt16 raise @JniRuntime.JniError {
  let value = m_json_tokener__next_clean.invoke_char_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_tokener__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"next", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#next(int)>
pub fn JSONTokener::next_int(
  self : JSONTokener,
  length : Int32,
) -> String? raise @JniRuntime.JniError {
  let value = m_json_tokener__next_int.invoke_string_i32(self.0, length)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_tokener__next_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"nextString", b"(C)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#nextString(char)>
pub fn JSONTokener::next_string(
  self : JSONTokener,
  quote : UInt16,
) -> String? raise @JniRuntime.JniError {
  let args = m_json_tokener__next_string.borrow_args(1)
  args.set_u16(0, quote)
  let value = m_json_tokener__next_string.invoke_string(self.0, args)
  m_json_tokener__next_string.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_tokener__next_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"nextTo", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#nextTo(java.lang.String)>
pub fn JSONTokener::next_to(self : JSONTokener, excluded : String) -> String? {
  let args = m_json_tokener__next_to.borrow_args(1)
  args.set_string(0, excluded)
  let value = m_json_tokener__next_to.invoke_string(self.0, args)
  args.drop_locals()
  m_json_tokener__next_to.release_args()
  value
}

///|
let m_json_tokener__next_to_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"nextTo", b"(C)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#nextTo(char)>
pub fn JSONTokener::next_to_char(
  self : JSONTokener,
  excluded : UInt16,
) -> String? {
  let args = m_json_tokener__next_to_char.borrow_args(1)
  args.set_u16(0, excluded)
  let value = m_json_tokener__next_to_char.invoke_string(self.0, args)
  m_json_tokener__next_to_char.release_args()
  value
}

///|
let m_json_tokener__next_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"nextValue", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#nextValue()>
pub fn JSONTokener::next_value(
  self : JSONTokener,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_json_tokener__next_value.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_tokener__skip_past : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"skipPast", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#skipPast(java.lang.String)>
pub fn JSONTokener::skip_past(self : JSONTokener, thru : String) -> Unit {
  let args = m_json_tokener__skip_past.borrow_args(1)
  args.set_string(0, thru)
  m_json_tokener__skip_past.invoke_void(self.0, args)
  args.drop_locals()
  m_json_tokener__skip_past.release_args()
}

///|
let m_json_tokener__skip_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"skipTo", b"(C)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#skipTo(char)>
pub fn JSONTokener::skip_to(self : JSONTokener, to : UInt16) -> UInt16 {
  let args = m_json_tokener__skip_to.borrow_args(1)
  args.set_u16(0, to)
  let value = m_json_tokener__skip_to.invoke_char(self.0, args)
  m_json_tokener__skip_to.release_args()
  value
}

///|
let m_json_tokener__syntax_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"syntaxError", b"(Ljava/lang/String;)Lorg/json/JSONException;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#syntaxError(java.lang.String)>
pub fn JSONTokener::syntax_error(
  self : JSONTokener,
  message : String,
) -> JSONException? {
  let args = m_json_tokener__syntax_error.borrow_args(1)
  args.set_string(0, message)
  let value = m_json_tokener__syntax_error.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_tokener__syntax_error.release_args()
  match value {
    None => None
    Some(obj) => Some(JSONException::from_jobject(obj))
  }
}

///|
let m_json_tokener__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONTokener", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONTokener#toString()>
pub fn JSONTokener::to_string_(self : JSONTokener) -> String? {
  let value = m_json_tokener__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] JSONTokener::cast(obj : T) -> JSONTokener? {
  @JniRuntime.cast(obj.as_jobject())
}
