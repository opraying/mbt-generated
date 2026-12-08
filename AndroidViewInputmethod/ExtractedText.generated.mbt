///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText>
/// java: android.view.inputmethod.ExtractedText
pub struct ExtractedText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExtractedText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExtractedText with fn from_jobject(obj) {
  ExtractedText(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExtractedText with fn static_class_name() {
  Some(b"android/view/inputmethod/ExtractedText")
}

///|
pub impl Eq for ExtractedText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExtractedText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExtractedText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtractedText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtractedText with Eq::{equal, not_equal}

///|
pub extend ExtractedText with Hash::{hash_combine, hash}

///|
pub extend ExtractedText with Show::{output, to_string}

///|
pub impl @debug.Debug for ExtractedText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExtractedText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtractedText with @debug.Debug::{to_repr}

///|
pub(open) trait IsExtractedText {
  fn as_extracted_text(Self) -> ExtractedText
}

///|
pub impl IsExtractedText for ExtractedText with fn as_extracted_text(self) {
  self
}

///|
pub extend ExtractedText with IsExtractedText::{as_extracted_text}

///|
pub impl @AndroidOs.IsParcelable for ExtractedText with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ExtractedText with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ExtractedText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtractedText with @JavaLang.IsObject::{as_object}

///|
let f_extracted_text__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/ExtractedText;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#CREATOR>
pub fn ExtractedText::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_extracted_text__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#FLAG_SELECTING>
pub const ExtractedText_FLAG_SELECTING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#FLAG_SINGLE_LINE>
pub const ExtractedText_FLAG_SINGLE_LINE : Int32 = 1

///|
let f_extracted_text__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#flags>
pub fn ExtractedText::get_flags(self : ExtractedText) -> Int32 {
  f_extracted_text__flags.get_i32(self.0)
}

///|
pub fn ExtractedText::set_flags(self : ExtractedText, value : Int32) -> Unit {
  f_extracted_text__flags.set_i32(self.0, value)
}

///|
let f_extracted_text__hint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"hint", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#hint>
pub fn ExtractedText::get_hint(
  self : ExtractedText,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_extracted_text__hint.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ExtractedText::hint_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ExtractedText::set_hint(
  self : ExtractedText,
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_extracted_text__hint.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_extracted_text__partial_end_offset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"partialEndOffset", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#partialEndOffset>
pub fn ExtractedText::get_partial_end_offset(self : ExtractedText) -> Int32 {
  f_extracted_text__partial_end_offset.get_i32(self.0)
}

///|
pub fn ExtractedText::set_partial_end_offset(
  self : ExtractedText,
  value : Int32,
) -> Unit {
  f_extracted_text__partial_end_offset.set_i32(self.0, value)
}

///|
let f_extracted_text__partial_start_offset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"partialStartOffset", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#partialStartOffset>
pub fn ExtractedText::get_partial_start_offset(self : ExtractedText) -> Int32 {
  f_extracted_text__partial_start_offset.get_i32(self.0)
}

///|
pub fn ExtractedText::set_partial_start_offset(
  self : ExtractedText,
  value : Int32,
) -> Unit {
  f_extracted_text__partial_start_offset.set_i32(self.0, value)
}

///|
let f_extracted_text__selection_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"selectionEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#selectionEnd>
pub fn ExtractedText::get_selection_end(self : ExtractedText) -> Int32 {
  f_extracted_text__selection_end.get_i32(self.0)
}

///|
pub fn ExtractedText::set_selection_end(
  self : ExtractedText,
  value : Int32,
) -> Unit {
  f_extracted_text__selection_end.set_i32(self.0, value)
}

///|
let f_extracted_text__selection_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"selectionStart", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#selectionStart>
pub fn ExtractedText::get_selection_start(self : ExtractedText) -> Int32 {
  f_extracted_text__selection_start.get_i32(self.0)
}

///|
pub fn ExtractedText::set_selection_start(
  self : ExtractedText,
  value : Int32,
) -> Unit {
  f_extracted_text__selection_start.set_i32(self.0, value)
}

///|
let f_extracted_text__start_offset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"startOffset", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#startOffset>
pub fn ExtractedText::get_start_offset(self : ExtractedText) -> Int32 {
  f_extracted_text__start_offset.get_i32(self.0)
}

///|
pub fn ExtractedText::set_start_offset(
  self : ExtractedText,
  value : Int32,
) -> Unit {
  f_extracted_text__start_offset.set_i32(self.0, value)
}

///|
let f_extracted_text__text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedText", b"text", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#text>
pub fn ExtractedText::get_text(self : ExtractedText) -> @JavaLang.CharSequence? {
  match f_extracted_text__text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ExtractedText::set_text(self : ExtractedText, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_extracted_text__text.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_extracted_text__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedText", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#describeContents()>
pub fn ExtractedText::describe_contents(self : ExtractedText) -> Int32 {
  let value = m_extracted_text__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_extracted_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedText", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#ExtractedText()>
pub fn ExtractedText::new() -> ExtractedText {
  let made = m_extracted_text__new.invoke_new_0()
  match made {
    Some(obj) => ExtractedText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExtractedText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_extracted_text__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedText", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedText#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ExtractedText::write_to_parcel(
  self : ExtractedText,
  dest : T,
  flags : Int32,
) -> Unit {
  m_extracted_text__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExtractedText::cast(
  obj : T,
) -> ExtractedText? {
  @JniRuntime.cast(obj.as_jobject())
}
