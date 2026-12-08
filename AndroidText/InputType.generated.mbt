///|
/// Bit definitions for an integer defining the basic content type of text held in an `Editable` object.
/// Docs: <https://developer.android.com/reference/android/text/InputType>
/// java: android.text.InputType
pub struct InputType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputType with fn from_jobject(obj) {
  InputType(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputType with fn static_class_name() {
  Some(b"android/text/InputType")
}

///|
pub impl Eq for InputType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputType with Eq::{equal, not_equal}

///|
pub extend InputType with Hash::{hash_combine, hash}

///|
pub extend InputType with Show::{output, to_string}

///|
pub impl @debug.Debug for InputType with fn to_repr(self) {
  @debug.Repr::opaque_("InputType", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputType with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputType {
  fn as_input_type(Self) -> InputType
}

///|
pub impl IsInputType for InputType with fn as_input_type(self) {
  self
}

///|
pub extend InputType with IsInputType::{as_input_type}

///|
pub impl @JavaLang.IsObject for InputType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_DATETIME>
pub const InputType_TYPE_CLASS_DATETIME : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_NUMBER>
pub const InputType_TYPE_CLASS_NUMBER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_PHONE>
pub const InputType_TYPE_CLASS_PHONE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_TEXT>
pub const InputType_TYPE_CLASS_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_DATE>
pub const InputType_TYPE_DATETIME_VARIATION_DATE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_NORMAL>
pub const InputType_TYPE_DATETIME_VARIATION_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_TIME>
pub const InputType_TYPE_DATETIME_VARIATION_TIME : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_CLASS>
pub const InputType_TYPE_MASK_CLASS : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_FLAGS>
pub const InputType_TYPE_MASK_FLAGS : Int32 = 16773120

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_VARIATION>
pub const InputType_TYPE_MASK_VARIATION : Int32 = 4080

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NULL>
pub const InputType_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_FLAG_DECIMAL>
pub const InputType_TYPE_NUMBER_FLAG_DECIMAL : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_FLAG_SIGNED>
pub const InputType_TYPE_NUMBER_FLAG_SIGNED : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_VARIATION_NORMAL>
pub const InputType_TYPE_NUMBER_VARIATION_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_VARIATION_PASSWORD>
pub const InputType_TYPE_NUMBER_VARIATION_PASSWORD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_AUTO_COMPLETE>
pub const InputType_TYPE_TEXT_FLAG_AUTO_COMPLETE : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_AUTO_CORRECT>
pub const InputType_TYPE_TEXT_FLAG_AUTO_CORRECT : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_CHARACTERS>
pub const InputType_TYPE_TEXT_FLAG_CAP_CHARACTERS : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_SENTENCES>
pub const InputType_TYPE_TEXT_FLAG_CAP_SENTENCES : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_WORDS>
pub const InputType_TYPE_TEXT_FLAG_CAP_WORDS : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_ENABLE_TEXT_CONVERSION_SUGGESTIONS>
pub const InputType_TYPE_TEXT_FLAG_ENABLE_TEXT_CONVERSION_SUGGESTIONS : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_IME_MULTI_LINE>
pub const InputType_TYPE_TEXT_FLAG_IME_MULTI_LINE : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_MULTI_LINE>
pub const InputType_TYPE_TEXT_FLAG_MULTI_LINE : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_NO_SUGGESTIONS>
pub const InputType_TYPE_TEXT_FLAG_NO_SUGGESTIONS : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_EMAIL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_EMAIL_ADDRESS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_EMAIL_SUBJECT>
pub const InputType_TYPE_TEXT_VARIATION_EMAIL_SUBJECT : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_FILTER>
pub const InputType_TYPE_TEXT_VARIATION_FILTER : Int32 = 176

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_LONG_MESSAGE>
pub const InputType_TYPE_TEXT_VARIATION_LONG_MESSAGE : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_NORMAL>
pub const InputType_TYPE_TEXT_VARIATION_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_PASSWORD : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PERSON_NAME>
pub const InputType_TYPE_TEXT_VARIATION_PERSON_NAME : Int32 = 96

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PHONETIC>
pub const InputType_TYPE_TEXT_VARIATION_PHONETIC : Int32 = 192

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_POSTAL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_POSTAL_ADDRESS : Int32 = 112

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_SHORT_MESSAGE>
pub const InputType_TYPE_TEXT_VARIATION_SHORT_MESSAGE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_URI>
pub const InputType_TYPE_TEXT_VARIATION_URI : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_VISIBLE_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_VISIBLE_PASSWORD : Int32 = 144

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_EDIT_TEXT>
pub const InputType_TYPE_TEXT_VARIATION_WEB_EDIT_TEXT : Int32 = 160

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_EMAIL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_WEB_EMAIL_ADDRESS : Int32 = 208

///|
/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_WEB_PASSWORD : Int32 = 224

///|
pub fn[T : @JniRuntime.JavaObject] InputType::cast(obj : T) -> InputType? {
  @JniRuntime.cast(obj.as_jobject())
}
