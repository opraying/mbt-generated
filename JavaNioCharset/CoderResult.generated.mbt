///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult>
/// java: java.nio.charset.CoderResult
pub struct CoderResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoderResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoderResult with fn from_jobject(obj) {
  CoderResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoderResult with fn static_class_name() {
  Some(b"java/nio/charset/CoderResult")
}

///|
pub impl Eq for CoderResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoderResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoderResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoderResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoderResult with Eq::{equal, not_equal}

///|
pub extend CoderResult with Hash::{hash_combine, hash}

///|
pub extend CoderResult with Show::{output, to_string}

///|
pub impl @debug.Debug for CoderResult with fn to_repr(self) {
  @debug.Repr::opaque_("CoderResult", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CoderResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoderResult {
  fn as_coder_result(Self) -> CoderResult
}

///|
pub impl IsCoderResult for CoderResult with fn as_coder_result(self) {
  self
}

///|
pub extend CoderResult with IsCoderResult::{as_coder_result}

///|
pub impl @JavaLang.IsObject for CoderResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoderResult with @JavaLang.IsObject::{as_object}

///|
let f_coder_result__overflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/CoderResult", b"OVERFLOW", b"Ljava/nio/charset/CoderResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#OVERFLOW>
pub fn CoderResult::get_overflow() -> CoderResult? {
  match f_coder_result__overflow.get_static_obj() {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let f_coder_result__underflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/CoderResult", b"UNDERFLOW", b"Ljava/nio/charset/CoderResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#UNDERFLOW>
pub fn CoderResult::get_underflow() -> CoderResult? {
  match f_coder_result__underflow.get_static_obj() {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_coder_result__is_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"isError", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#isError()>
pub fn CoderResult::is_error(self : CoderResult) -> Bool {
  let value = m_coder_result__is_error.invoke_bool_0(self.0)
  value
}

///|
let m_coder_result__is_malformed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"isMalformed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#isMalformed()>
pub fn CoderResult::is_malformed(self : CoderResult) -> Bool {
  let value = m_coder_result__is_malformed.invoke_bool_0(self.0)
  value
}

///|
let m_coder_result__is_overflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"isOverflow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#isOverflow()>
pub fn CoderResult::is_overflow(self : CoderResult) -> Bool {
  let value = m_coder_result__is_overflow.invoke_bool_0(self.0)
  value
}

///|
let m_coder_result__is_underflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"isUnderflow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#isUnderflow()>
pub fn CoderResult::is_underflow(self : CoderResult) -> Bool {
  let value = m_coder_result__is_underflow.invoke_bool_0(self.0)
  value
}

///|
let m_coder_result__is_unmappable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"isUnmappable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#isUnmappable()>
pub fn CoderResult::is_unmappable(self : CoderResult) -> Bool {
  let value = m_coder_result__is_unmappable.invoke_bool_0(self.0)
  value
}

///|
let m_coder_result__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#length()>
pub fn CoderResult::length(self : CoderResult) -> Int32 {
  let value = m_coder_result__length.invoke_i32_0(self.0)
  value
}

///|
let m_coder_result__malformed_for_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"malformedForLength", b"(I)Ljava/nio/charset/CoderResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#malformedForLength(int)>
pub fn CoderResult::malformed_for_length(length : Int32) -> CoderResult? {
  let value = m_coder_result__malformed_for_length.invoke_static_obj_i32(length)
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_coder_result__throw_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"throwException", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#throwException()>
pub fn CoderResult::throw_exception(
  self : CoderResult,
) -> Unit raise @JniRuntime.JniError {
  m_coder_result__throw_exception.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_coder_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#toString()>
pub fn CoderResult::to_string_(self : CoderResult) -> String? {
  let value = m_coder_result__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_coder_result__unmappable_for_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderResult", b"unmappableForLength", b"(I)Ljava/nio/charset/CoderResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderResult#unmappableForLength(int)>
pub fn CoderResult::unmappable_for_length(length : Int32) -> CoderResult? {
  let value = m_coder_result__unmappable_for_length.invoke_static_obj_i32(
    length,
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CoderResult::cast(obj : T) -> CoderResult? {
  @JniRuntime.cast(obj.as_jobject())
}
