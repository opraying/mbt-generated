///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText>
/// java: android.view.inputmethod.SurroundingText
pub struct SurroundingText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurroundingText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurroundingText with fn from_jobject(obj) {
  SurroundingText(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurroundingText with fn static_class_name() {
  Some(b"android/view/inputmethod/SurroundingText")
}

///|
pub impl Eq for SurroundingText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurroundingText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurroundingText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurroundingText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurroundingText with Eq::{equal, not_equal}

///|
pub extend SurroundingText with Hash::{hash_combine, hash}

///|
pub extend SurroundingText with Show::{output, to_string}

///|
pub impl @debug.Debug for SurroundingText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurroundingText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurroundingText with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurroundingText {
  fn as_surrounding_text(Self) -> SurroundingText
}

///|
pub impl IsSurroundingText for SurroundingText with fn as_surrounding_text(self) {
  self
}

///|
pub extend SurroundingText with IsSurroundingText::{as_surrounding_text}

///|
pub impl @AndroidOs.IsParcelable for SurroundingText with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SurroundingText with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SurroundingText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurroundingText with @JavaLang.IsObject::{as_object}

///|
let f_surrounding_text__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/SurroundingText", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/SurroundingText;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#CREATOR>
pub fn SurroundingText::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_surrounding_text__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SurroundingText::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#describeContents()>
pub fn SurroundingText::describe_contents(
  self : SurroundingText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_surrounding_text__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SurroundingText::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"<init>", b"(Ljava/lang/CharSequence;III)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#SurroundingText(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SurroundingText::new(
  text : T,
  selection_start : Int32,
  selection_end : Int32,
  offset : Int32,
) -> SurroundingText raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_surrounding_text__new.borrow_args(4)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, selection_start)
  args.set_i32(2, selection_end)
  args.set_i32(3, offset)
  let made = m_surrounding_text__new.invoke_new(args)
  m_surrounding_text__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SurroundingText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurroundingText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SurroundingText::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"getOffset", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#getOffset()>
pub fn SurroundingText::offset(
  self : SurroundingText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_surrounding_text__offset.invoke_i32_0(self.0)
  value
}

///|
pub fn SurroundingText::offset_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"getSelectionEnd", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#getSelectionEnd()>
pub fn SurroundingText::selection_end(
  self : SurroundingText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_surrounding_text__selection_end.invoke_i32_0(self.0)
  value
}

///|
pub fn SurroundingText::selection_end_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"getSelectionStart", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#getSelectionStart()>
pub fn SurroundingText::selection_start(
  self : SurroundingText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_surrounding_text__selection_start.invoke_i32_0(self.0)
  value
}

///|
pub fn SurroundingText::selection_start_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#getText()>
pub fn SurroundingText::text(
  self : SurroundingText,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_surrounding_text__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn SurroundingText::text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surrounding_text__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SurroundingText", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SurroundingText#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SurroundingText::write_to_parcel(
  self : SurroundingText,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_surrounding_text__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SurroundingText::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurroundingText::cast(
  obj : T,
) -> SurroundingText? {
  @JniRuntime.cast(obj.as_jobject())
}
