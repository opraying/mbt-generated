///|
/// java: android.view.autofill.AutofillValue
/// shell: name only
pub struct AutofillValue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutofillValue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutofillValue with fn from_jobject(obj) {
  AutofillValue(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutofillValue with fn static_class_name() {
  Some(b"android/view/autofill/AutofillValue")
}

///|
pub impl Eq for AutofillValue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutofillValue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutofillValue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutofillValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutofillValue with Eq::{equal, not_equal}

///|
pub extend AutofillValue with Hash::{hash_combine, hash}

///|
pub extend AutofillValue with Show::{output, to_string}

///|
pub impl @debug.Debug for AutofillValue with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutofillValue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutofillValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutofillValue {
  fn as_autofill_value(Self) -> AutofillValue
}

///|
pub impl IsAutofillValue for AutofillValue with fn as_autofill_value(self) {
  self
}

///|
pub extend AutofillValue with IsAutofillValue::{as_autofill_value}
