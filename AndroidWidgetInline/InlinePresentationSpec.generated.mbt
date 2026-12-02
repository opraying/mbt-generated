/// java: android.widget.inline.InlinePresentationSpec
/// shell: name only
pub struct InlinePresentationSpec(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for InlinePresentationSpec with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for InlinePresentationSpec with from_jobject(obj) {
  InlinePresentationSpec(obj)
}

pub impl @JniRuntime.JavaObject for InlinePresentationSpec with static_class_name() {
  Some(b"android/widget/inline/InlinePresentationSpec")
}

pub impl Eq for InlinePresentationSpec with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for InlinePresentationSpec with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for InlinePresentationSpec with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend InlinePresentationSpec with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend InlinePresentationSpec with Eq::{equal, not_equal}

pub extend InlinePresentationSpec with Hash::{hash_combine, hash}

pub extend InlinePresentationSpec with Show::{output, to_string}

pub impl @debug.Debug for InlinePresentationSpec with to_repr(self) {
  @debug.Repr::opaque_("InlinePresentationSpec", @debug.Repr::literal(self.0.to_string()))
}

pub extend InlinePresentationSpec with @debug.Debug::{to_repr}

pub(open) trait IsInlinePresentationSpec {
  as_inline_presentation_spec(Self) -> InlinePresentationSpec
}

pub impl IsInlinePresentationSpec for InlinePresentationSpec with as_inline_presentation_spec(self) {
  self
}

pub extend InlinePresentationSpec with IsInlinePresentationSpec::{as_inline_presentation_spec}

