///|
/// The contract between the provider of contact records on the device's SIM cards and applications.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract>
/// java: android.provider.SimPhonebookContract
pub struct SimPhonebookContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract with fn from_jobject(
  obj,
) {
  SimPhonebookContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract with fn static_class_name() {
  Some(b"android/provider/SimPhonebookContract")
}

///|
pub impl Eq for SimPhonebookContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimPhonebookContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimPhonebookContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimPhonebookContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimPhonebookContract with Eq::{equal, not_equal}

///|
pub extend SimPhonebookContract with Hash::{hash_combine, hash}

///|
pub extend SimPhonebookContract with Show::{output, to_string}

///|
pub impl @debug.Debug for SimPhonebookContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimPhonebookContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimPhonebookContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimPhonebookContract {
  fn as_sim_phonebook_contract(Self) -> SimPhonebookContract
}

///|
pub impl IsSimPhonebookContract for SimPhonebookContract with fn as_sim_phonebook_contract(
  self,
) {
  self
}

///|
pub extend SimPhonebookContract with IsSimPhonebookContract::{
  as_sim_phonebook_contract,
}

///|
pub impl @JavaLang.IsObject for SimPhonebookContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimPhonebookContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract#AUTHORITY>
pub const SimPhonebookContract_AUTHORITY : String = "com.android.simphonebook"

///|
let f_sim_phonebook_contract__authority_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/SimPhonebookContract", b"AUTHORITY_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract#AUTHORITY_URI>
pub fn SimPhonebookContract::get_authority_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_sim_phonebook_contract__authority_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn SimPhonebookContract::authority_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SimPhonebookContract::cast(
  obj : T,
) -> SimPhonebookContract? {
  @JniRuntime.cast(obj.as_jobject())
}
