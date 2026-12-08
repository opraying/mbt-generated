///|
/// java: androidx.core.view.autofill.AutofillIdCompat
/// shell: name only
pub struct AutofillIdCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutofillIdCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutofillIdCompat with fn from_jobject(obj) {
  AutofillIdCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutofillIdCompat with fn static_class_name() {
  Some(b"androidx/core/view/autofill/AutofillIdCompat")
}

///|
pub impl Eq for AutofillIdCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutofillIdCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutofillIdCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutofillIdCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutofillIdCompat with Eq::{equal, not_equal}

///|
pub extend AutofillIdCompat with Hash::{hash_combine, hash}

///|
pub extend AutofillIdCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for AutofillIdCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutofillIdCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutofillIdCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutofillIdCompat {
  fn as_autofill_id_compat(Self) -> AutofillIdCompat
}

///|
pub impl IsAutofillIdCompat for AutofillIdCompat with fn as_autofill_id_compat(
  self,
) {
  self
}

///|
pub extend AutofillIdCompat with IsAutofillIdCompat::{as_autofill_id_compat}
