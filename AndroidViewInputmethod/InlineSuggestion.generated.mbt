///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion>
/// java: android.view.inputmethod.InlineSuggestion
pub struct InlineSuggestion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineSuggestion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestion with fn from_jobject(obj) {
  InlineSuggestion(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestion with fn static_class_name() {
  Some(b"android/view/inputmethod/InlineSuggestion")
}

///|
pub impl Eq for InlineSuggestion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineSuggestion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineSuggestion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineSuggestion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineSuggestion with Eq::{equal, not_equal}

///|
pub extend InlineSuggestion with Hash::{hash_combine, hash}

///|
pub extend InlineSuggestion with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineSuggestion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineSuggestion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineSuggestion with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineSuggestion {
  fn as_inline_suggestion(Self) -> InlineSuggestion
}

///|
pub impl IsInlineSuggestion for InlineSuggestion with fn as_inline_suggestion(
  self,
) {
  self
}

///|
pub extend InlineSuggestion with IsInlineSuggestion::{as_inline_suggestion}

///|
pub impl @AndroidOs.IsParcelable for InlineSuggestion with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InlineSuggestion with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InlineSuggestion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InlineSuggestion with @JavaLang.IsObject::{as_object}

///|
let f_inline_suggestion__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InlineSuggestion;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#CREATOR>
pub fn InlineSuggestion::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_inline_suggestion__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestion::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#describeContents()>
pub fn InlineSuggestion::describe_contents(
  self : InlineSuggestion,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestion::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InlineSuggestion::equals(
  self : InlineSuggestion,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_inline_suggestion__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn InlineSuggestion::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#hashCode()>
pub fn InlineSuggestion::hash_code(
  self : InlineSuggestion,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestion::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"inflate", b"(Landroid/content/Context;Landroid/util/Size;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Landroid/content/Context;Landroid/util/Size;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/widget/inline/InlineContentView;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#inflate(android.content.Context,%20android.util.Size,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsSize,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] InlineSuggestion::inflate(
  self : InlineSuggestion,
  context : T0,
  size : T1,
  callback_executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_inline_suggestion__inflate.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback_executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_inline_suggestion__inflate.invoke_void(self.0, args)
  m_inline_suggestion__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn InlineSuggestion::inflate_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"getInfo", b"()Landroid/view/inputmethod/InlineSuggestionInfo;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#getInfo()>
pub fn InlineSuggestion::info(
  self : InlineSuggestion,
) -> InlineSuggestionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion__info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionInfo::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestion::info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#toString()>
pub fn InlineSuggestion::to_string_(
  self : InlineSuggestion,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn InlineSuggestion::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestion", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestion#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InlineSuggestion::write_to_parcel(
  self : InlineSuggestion,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_inline_suggestion__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InlineSuggestion::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InlineSuggestion::cast(
  obj : T,
) -> InlineSuggestion? {
  @JniRuntime.cast(obj.as_jobject())
}
