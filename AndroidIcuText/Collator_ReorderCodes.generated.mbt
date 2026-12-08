///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes>
/// java: android.icu.text.Collator$ReorderCodes
pub struct Collator_ReorderCodes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Collator_ReorderCodes with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Collator_ReorderCodes with fn from_jobject(
  obj,
) {
  Collator_ReorderCodes(obj)
}

///|
pub impl @JniRuntime.JavaObject for Collator_ReorderCodes with fn static_class_name() {
  Some(b"android/icu/text/Collator$ReorderCodes")
}

///|
pub impl Eq for Collator_ReorderCodes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Collator_ReorderCodes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Collator_ReorderCodes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Collator_ReorderCodes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Collator_ReorderCodes with Eq::{equal, not_equal}

///|
pub extend Collator_ReorderCodes with Hash::{hash_combine, hash}

///|
pub extend Collator_ReorderCodes with Show::{output, to_string}

///|
pub impl @debug.Debug for Collator_ReorderCodes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Collator_ReorderCodes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Collator_ReorderCodes with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollator_ReorderCodes {
  fn as_collator_reorder_codes(Self) -> Collator_ReorderCodes
}

///|
pub impl IsCollator_ReorderCodes for Collator_ReorderCodes with fn as_collator_reorder_codes(
  self,
) {
  self
}

///|
pub extend Collator_ReorderCodes with IsCollator_ReorderCodes::{
  as_collator_reorder_codes,
}

///|
pub impl @JavaLang.IsObject for Collator_ReorderCodes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Collator_ReorderCodes with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#CURRENCY>
pub const Collator_ReorderCodes_CURRENCY : Int32 = 4099

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#DEFAULT>
pub const Collator_ReorderCodes_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#DIGIT>
pub const Collator_ReorderCodes_DIGIT : Int32 = 4100

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#FIRST>
pub const Collator_ReorderCodes_FIRST : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#NONE>
pub const Collator_ReorderCodes_NONE : Int32 = 103

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#OTHERS>
pub const Collator_ReorderCodes_OTHERS : Int32 = 103

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#PUNCTUATION>
pub const Collator_ReorderCodes_PUNCTUATION : Int32 = 4097

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#SPACE>
pub const Collator_ReorderCodes_SPACE : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator.ReorderCodes#SYMBOL>
pub const Collator_ReorderCodes_SYMBOL : Int32 = 4098

///|
pub fn[T : @JniRuntime.JavaObject] Collator_ReorderCodes::cast(
  obj : T,
) -> Collator_ReorderCodes? {
  @JniRuntime.cast(obj.as_jobject())
}
