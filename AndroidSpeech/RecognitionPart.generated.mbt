///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart>
/// java: android.speech.RecognitionPart
pub struct RecognitionPart(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionPart with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionPart with fn from_jobject(obj) {
  RecognitionPart(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionPart with fn static_class_name() {
  Some(b"android/speech/RecognitionPart")
}

///|
pub impl Eq for RecognitionPart with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionPart with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionPart with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionPart with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionPart with Eq::{equal, not_equal}

///|
pub extend RecognitionPart with Hash::{hash_combine, hash}

///|
pub extend RecognitionPart with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionPart with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionPart",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionPart with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionPart {
  fn as_recognition_part(Self) -> RecognitionPart
}

///|
pub impl IsRecognitionPart for RecognitionPart with fn as_recognition_part(self) {
  self
}

///|
pub extend RecognitionPart with IsRecognitionPart::{as_recognition_part}

///|
pub impl @AndroidOs.IsParcelable for RecognitionPart with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RecognitionPart with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RecognitionPart with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionPart with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_HIGH>
pub const RecognitionPart_CONFIDENCE_LEVEL_HIGH : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_LOW>
pub const RecognitionPart_CONFIDENCE_LEVEL_LOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_MEDIUM>
pub const RecognitionPart_CONFIDENCE_LEVEL_MEDIUM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_MEDIUM_HIGH>
pub const RecognitionPart_CONFIDENCE_LEVEL_MEDIUM_HIGH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_MEDIUM_LOW>
pub const RecognitionPart_CONFIDENCE_LEVEL_MEDIUM_LOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CONFIDENCE_LEVEL_UNKNOWN>
pub const RecognitionPart_CONFIDENCE_LEVEL_UNKNOWN : Int32 = 0

///|
let f_recognition_part__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/RecognitionPart", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/speech/RecognitionPart;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#CREATOR>
pub fn RecognitionPart::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_recognition_part__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__confidence_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"getConfidenceLevel", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#getConfidenceLevel()>
pub fn RecognitionPart::confidence_level(
  self : RecognitionPart,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__confidence_level.invoke_i32_0(self.0)
  value
}

///|
pub fn RecognitionPart::confidence_level_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#describeContents()>
pub fn RecognitionPart::describe_contents(
  self : RecognitionPart,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RecognitionPart::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecognitionPart::equals(
  self : RecognitionPart,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_recognition_part__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RecognitionPart::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__formatted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"getFormattedText", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#getFormattedText()>
pub fn RecognitionPart::formatted_text(
  self : RecognitionPart,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__formatted_text.invoke_string_0(self.0)
  value
}

///|
pub fn RecognitionPart::formatted_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#hashCode()>
pub fn RecognitionPart::hash_code(
  self : RecognitionPart,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RecognitionPart::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__raw_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"getRawText", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#getRawText()>
pub fn RecognitionPart::raw_text(
  self : RecognitionPart,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__raw_text.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn RecognitionPart::raw_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"getTimestampMillis", b"()J", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#getTimestampMillis()>
pub fn RecognitionPart::timestamp_millis(
  self : RecognitionPart,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__timestamp_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn RecognitionPart::timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#toString()>
pub fn RecognitionPart::to_string_(
  self : RecognitionPart,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn RecognitionPart::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RecognitionPart::write_to_parcel(
  self : RecognitionPart,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_recognition_part__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RecognitionPart::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionPart::cast(
  obj : T,
) -> RecognitionPart? {
  @JniRuntime.cast(obj.as_jobject())
}
