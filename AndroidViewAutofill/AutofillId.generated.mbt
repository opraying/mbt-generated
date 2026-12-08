///|
/// java: android.view.autofill.AutofillId
/// shell: name only
pub struct AutofillId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutofillId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutofillId with fn from_jobject(obj) {
  AutofillId(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutofillId with fn static_class_name() {
  Some(b"android/view/autofill/AutofillId")
}

///|
pub impl Eq for AutofillId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutofillId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutofillId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutofillId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutofillId with Eq::{equal, not_equal}

///|
pub extend AutofillId with Hash::{hash_combine, hash}

///|
pub extend AutofillId with Show::{output, to_string}

///|
pub impl @debug.Debug for AutofillId with fn to_repr(self) {
  @debug.Repr::opaque_("AutofillId", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AutofillId with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutofillId {
  fn as_autofill_id(Self) -> AutofillId
}

///|
pub impl IsAutofillId for AutofillId with fn as_autofill_id(self) {
  self
}

///|
pub extend AutofillId with IsAutofillId::{as_autofill_id}
