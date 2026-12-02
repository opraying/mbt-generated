/// java: android.app.appsearch.GenericDocument
/// shell: name only
pub struct GenericDocument(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for GenericDocument with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for GenericDocument with from_jobject(obj) {
  GenericDocument(obj)
}

pub impl @JniRuntime.JavaObject for GenericDocument with static_class_name() {
  Some(b"android/app/appsearch/GenericDocument")
}

pub impl Eq for GenericDocument with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for GenericDocument with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for GenericDocument with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend GenericDocument with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend GenericDocument with Eq::{equal, not_equal}

pub extend GenericDocument with Hash::{hash_combine, hash}

pub extend GenericDocument with Show::{output, to_string}

pub impl @debug.Debug for GenericDocument with to_repr(self) {
  @debug.Repr::opaque_("GenericDocument", @debug.Repr::literal(self.0.to_string()))
}

pub extend GenericDocument with @debug.Debug::{to_repr}

pub(open) trait IsGenericDocument {
  as_generic_document(Self) -> GenericDocument
}

pub impl IsGenericDocument for GenericDocument with as_generic_document(self) {
  self
}

pub extend GenericDocument with IsGenericDocument::{as_generic_document}

