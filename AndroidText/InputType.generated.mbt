/// Bit definitions for an integer defining the basic content type of text held in an `Editable` object.
/// Docs: <https://developer.android.com/reference/android/text/InputType>
/// java: android.text.InputType
pub struct InputType(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for InputType with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for InputType with from_jobject(obj) {
  InputType(obj)
}

pub impl @JniRuntime.JavaObject for InputType with static_class_name() {
  Some(b"android/text/InputType")
}

pub impl Eq for InputType with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for InputType with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for InputType with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend InputType with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend InputType with Eq::{equal, not_equal}

pub extend InputType with Hash::{hash_combine, hash}

pub extend InputType with Show::{output, to_string}

pub impl @debug.Debug for InputType with to_repr(self) {
  @debug.Repr::opaque_("InputType", @debug.Repr::literal(self.0.to_string()))
}

pub extend InputType with @debug.Debug::{to_repr}

pub(open) trait IsInputType {
  as_input_type(Self) -> InputType
}

pub impl IsInputType for InputType with as_input_type(self) {
  self
}

pub extend InputType with IsInputType::{as_input_type}

pub impl @JavaLang.IsObject for InputType with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend InputType with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_DATETIME>
pub const InputType_TYPE_CLASS_DATETIME : Int = 4

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_NUMBER>
pub const InputType_TYPE_CLASS_NUMBER : Int = 2

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_PHONE>
pub const InputType_TYPE_CLASS_PHONE : Int = 3

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_CLASS_TEXT>
pub const InputType_TYPE_CLASS_TEXT : Int = 1

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_DATE>
pub const InputType_TYPE_DATETIME_VARIATION_DATE : Int = 16

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_NORMAL>
pub const InputType_TYPE_DATETIME_VARIATION_NORMAL : Int = 0

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_DATETIME_VARIATION_TIME>
pub const InputType_TYPE_DATETIME_VARIATION_TIME : Int = 32

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_CLASS>
pub const InputType_TYPE_MASK_CLASS : Int = 15

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_FLAGS>
pub const InputType_TYPE_MASK_FLAGS : Int = 16773120

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_MASK_VARIATION>
pub const InputType_TYPE_MASK_VARIATION : Int = 4080

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NULL>
pub const InputType_TYPE_NULL : Int = 0

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_FLAG_DECIMAL>
pub const InputType_TYPE_NUMBER_FLAG_DECIMAL : Int = 8192

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_FLAG_SIGNED>
pub const InputType_TYPE_NUMBER_FLAG_SIGNED : Int = 4096

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_VARIATION_NORMAL>
pub const InputType_TYPE_NUMBER_VARIATION_NORMAL : Int = 0

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_NUMBER_VARIATION_PASSWORD>
pub const InputType_TYPE_NUMBER_VARIATION_PASSWORD : Int = 16

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_AUTO_COMPLETE>
pub const InputType_TYPE_TEXT_FLAG_AUTO_COMPLETE : Int = 65536

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_AUTO_CORRECT>
pub const InputType_TYPE_TEXT_FLAG_AUTO_CORRECT : Int = 32768

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_CHARACTERS>
pub const InputType_TYPE_TEXT_FLAG_CAP_CHARACTERS : Int = 4096

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_SENTENCES>
pub const InputType_TYPE_TEXT_FLAG_CAP_SENTENCES : Int = 16384

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_CAP_WORDS>
pub const InputType_TYPE_TEXT_FLAG_CAP_WORDS : Int = 8192

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_ENABLE_TEXT_CONVERSION_SUGGESTIONS>
pub const InputType_TYPE_TEXT_FLAG_ENABLE_TEXT_CONVERSION_SUGGESTIONS : Int = 1048576

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_IME_MULTI_LINE>
pub const InputType_TYPE_TEXT_FLAG_IME_MULTI_LINE : Int = 262144

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_MULTI_LINE>
pub const InputType_TYPE_TEXT_FLAG_MULTI_LINE : Int = 131072

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_FLAG_NO_SUGGESTIONS>
pub const InputType_TYPE_TEXT_FLAG_NO_SUGGESTIONS : Int = 524288

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_EMAIL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_EMAIL_ADDRESS : Int = 32

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_EMAIL_SUBJECT>
pub const InputType_TYPE_TEXT_VARIATION_EMAIL_SUBJECT : Int = 48

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_FILTER>
pub const InputType_TYPE_TEXT_VARIATION_FILTER : Int = 176

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_LONG_MESSAGE>
pub const InputType_TYPE_TEXT_VARIATION_LONG_MESSAGE : Int = 80

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_NORMAL>
pub const InputType_TYPE_TEXT_VARIATION_NORMAL : Int = 0

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_PASSWORD : Int = 128

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PERSON_NAME>
pub const InputType_TYPE_TEXT_VARIATION_PERSON_NAME : Int = 96

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_PHONETIC>
pub const InputType_TYPE_TEXT_VARIATION_PHONETIC : Int = 192

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_POSTAL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_POSTAL_ADDRESS : Int = 112

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_SHORT_MESSAGE>
pub const InputType_TYPE_TEXT_VARIATION_SHORT_MESSAGE : Int = 64

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_URI>
pub const InputType_TYPE_TEXT_VARIATION_URI : Int = 16

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_VISIBLE_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_VISIBLE_PASSWORD : Int = 144

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_EDIT_TEXT>
pub const InputType_TYPE_TEXT_VARIATION_WEB_EDIT_TEXT : Int = 160

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_EMAIL_ADDRESS>
pub const InputType_TYPE_TEXT_VARIATION_WEB_EMAIL_ADDRESS : Int = 208

/// Docs: <https://developer.android.com/reference/android/text/InputType#TYPE_TEXT_VARIATION_WEB_PASSWORD>
pub const InputType_TYPE_TEXT_VARIATION_WEB_PASSWORD : Int = 224

pub fn[T : @JniRuntime.JavaObject] InputType::cast(obj : T) -> InputType? {
  @JniRuntime.cast(obj.as_jobject())
}

