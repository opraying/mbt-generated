///|
/// Columns for the "canonical_addresses" table used by MMS and SMS.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CanonicalAddressesColumns>
/// java: android.provider.Telephony$CanonicalAddressesColumns
pub struct Telephony_CanonicalAddressesColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_CanonicalAddressesColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_CanonicalAddressesColumns with fn from_jobject(
  obj,
) {
  Telephony_CanonicalAddressesColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_CanonicalAddressesColumns with fn static_class_name() {
  Some(b"android/provider/Telephony$CanonicalAddressesColumns")
}

///|
pub impl Eq for Telephony_CanonicalAddressesColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_CanonicalAddressesColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_CanonicalAddressesColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_CanonicalAddressesColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_CanonicalAddressesColumns with Eq::{equal, not_equal}

///|
pub extend Telephony_CanonicalAddressesColumns with Hash::{hash_combine, hash}

///|
pub extend Telephony_CanonicalAddressesColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_CanonicalAddressesColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Telephony_CanonicalAddressesColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_CanonicalAddressesColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_CanonicalAddressesColumns {
  fn as_telephony_canonical_addresses_columns(Self) -> Telephony_CanonicalAddressesColumns
}

///|
pub impl IsTelephony_CanonicalAddressesColumns for Telephony_CanonicalAddressesColumns with fn as_telephony_canonical_addresses_columns(
  self,
) {
  self
}

///|
pub extend Telephony_CanonicalAddressesColumns with IsTelephony_CanonicalAddressesColumns::{
  as_telephony_canonical_addresses_columns,
}

///|
pub impl IsBaseColumns for Telephony_CanonicalAddressesColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_CanonicalAddressesColumns with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_CanonicalAddressesColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_CanonicalAddressesColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CanonicalAddressesColumns#ADDRESS>
pub const Telephony_CanonicalAddressesColumns_ADDRESS : String = "address"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_CanonicalAddressesColumns::cast(
  obj : T,
) -> Telephony_CanonicalAddressesColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
