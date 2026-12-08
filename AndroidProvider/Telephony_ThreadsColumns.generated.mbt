///|
/// Columns for the "threads" table used by MMS and SMS.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns>
/// java: android.provider.Telephony$ThreadsColumns
pub struct Telephony_ThreadsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_ThreadsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_ThreadsColumns with fn from_jobject(
  obj,
) {
  Telephony_ThreadsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_ThreadsColumns with fn static_class_name() {
  Some(b"android/provider/Telephony$ThreadsColumns")
}

///|
pub impl Eq for Telephony_ThreadsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_ThreadsColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_ThreadsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_ThreadsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_ThreadsColumns with Eq::{equal, not_equal}

///|
pub extend Telephony_ThreadsColumns with Hash::{hash_combine, hash}

///|
pub extend Telephony_ThreadsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_ThreadsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_ThreadsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_ThreadsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_ThreadsColumns {
  fn as_telephony_threads_columns(Self) -> Telephony_ThreadsColumns
}

///|
pub impl IsTelephony_ThreadsColumns for Telephony_ThreadsColumns with fn as_telephony_threads_columns(
  self,
) {
  self
}

///|
pub extend Telephony_ThreadsColumns with IsTelephony_ThreadsColumns::{
  as_telephony_threads_columns,
}

///|
pub impl IsBaseColumns for Telephony_ThreadsColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_ThreadsColumns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_ThreadsColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_ThreadsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#ARCHIVED>
pub const Telephony_ThreadsColumns_ARCHIVED : String = "archived"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#DATE>
pub const Telephony_ThreadsColumns_DATE : String = "date"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#ERROR>
pub const Telephony_ThreadsColumns_ERROR : String = "error"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#HAS_ATTACHMENT>
pub const Telephony_ThreadsColumns_HAS_ATTACHMENT : String = "has_attachment"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#MESSAGE_COUNT>
pub const Telephony_ThreadsColumns_MESSAGE_COUNT : String = "message_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#READ>
pub const Telephony_ThreadsColumns_READ : String = "read"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#RECIPIENT_IDS>
pub const Telephony_ThreadsColumns_RECIPIENT_IDS : String = "recipient_ids"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#SNIPPET>
pub const Telephony_ThreadsColumns_SNIPPET : String = "snippet"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#SNIPPET_CHARSET>
pub const Telephony_ThreadsColumns_SNIPPET_CHARSET : String = "snippet_cs"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ThreadsColumns#TYPE>
pub const Telephony_ThreadsColumns_TYPE : String = "type"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_ThreadsColumns::cast(
  obj : T,
) -> Telephony_ThreadsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
