///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult>
/// java: android.view.inputmethod.TextBoundsInfoResult
pub struct TextBoundsInfoResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfoResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfoResult with fn from_jobject(
  obj,
) {
  TextBoundsInfoResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfoResult with fn static_class_name() {
  Some(b"android/view/inputmethod/TextBoundsInfoResult")
}

///|
pub impl Eq for TextBoundsInfoResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextBoundsInfoResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextBoundsInfoResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextBoundsInfoResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextBoundsInfoResult with Eq::{equal, not_equal}

///|
pub extend TextBoundsInfoResult with Hash::{hash_combine, hash}

///|
pub extend TextBoundsInfoResult with Show::{output, to_string}

///|
pub impl @debug.Debug for TextBoundsInfoResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextBoundsInfoResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextBoundsInfoResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextBoundsInfoResult {
  fn as_text_bounds_info_result(Self) -> TextBoundsInfoResult
}

///|
pub impl IsTextBoundsInfoResult for TextBoundsInfoResult with fn as_text_bounds_info_result(
  self,
) {
  self
}

///|
pub extend TextBoundsInfoResult with IsTextBoundsInfoResult::{
  as_text_bounds_info_result,
}

///|
pub impl @JavaLang.IsObject for TextBoundsInfoResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextBoundsInfoResult with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#CODE_CANCELLED>
pub const TextBoundsInfoResult_CODE_CANCELLED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#CODE_FAILED>
pub const TextBoundsInfoResult_CODE_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#CODE_SUCCESS>
pub const TextBoundsInfoResult_CODE_SUCCESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#CODE_UNSUPPORTED>
pub const TextBoundsInfoResult_CODE_UNSUPPORTED : Int32 = 0

///|
let m_text_bounds_info_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfoResult", b"<init>", b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#TextBoundsInfoResult(int)>
pub fn TextBoundsInfoResult::new(
  result_code : Int32,
) -> TextBoundsInfoResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_text_bounds_info_result__new.invoke_new_i32(result_code)
  match made {
    Some(obj) => TextBoundsInfoResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfoResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextBoundsInfoResult::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_result__new_text_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfoResult", b"<init>", b"(ILandroid/view/inputmethod/TextBoundsInfo;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#TextBoundsInfoResult(int,%20android.view.inputmethod.TextBoundsInfo)>
pub fn[T : IsTextBoundsInfo] TextBoundsInfoResult::new_text_bounds_info(
  result_code : Int32,
  text_bounds_info : T?,
) -> TextBoundsInfoResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_bounds_info_result__new_text_bounds_info.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match text_bounds_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_bounds_info().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_text_bounds_info_result__new_text_bounds_info.invoke_new(args)
  m_text_bounds_info_result__new_text_bounds_info.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextBoundsInfoResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfoResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextBoundsInfoResult::new_text_bounds_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_result__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfoResult", b"getResultCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#getResultCode()>
pub fn TextBoundsInfoResult::result_code(
  self : TextBoundsInfoResult,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_result__result_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TextBoundsInfoResult::result_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_result__text_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfoResult", b"getTextBoundsInfo", b"()Landroid/view/inputmethod/TextBoundsInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfoResult#getTextBoundsInfo()>
pub fn TextBoundsInfoResult::text_bounds_info(
  self : TextBoundsInfoResult,
) -> TextBoundsInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_result__text_bounds_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextBoundsInfo::from_jobject(obj))
  }
}

///|
pub fn TextBoundsInfoResult::text_bounds_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextBoundsInfoResult::cast(
  obj : T,
) -> TextBoundsInfoResult? {
  @JniRuntime.cast(obj.as_jobject())
}
