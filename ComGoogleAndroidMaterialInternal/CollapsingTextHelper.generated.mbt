/// java: com.google.android.material.internal.CollapsingTextHelper
/// shell: name only
pub struct CollapsingTextHelper(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CollapsingTextHelper with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CollapsingTextHelper with from_jobject(obj) {
  CollapsingTextHelper(obj)
}

pub impl @JniRuntime.JavaObject for CollapsingTextHelper with static_class_name() {
  Some(b"com/google/android/material/internal/CollapsingTextHelper")
}

pub impl Eq for CollapsingTextHelper with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CollapsingTextHelper with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CollapsingTextHelper with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CollapsingTextHelper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CollapsingTextHelper with Eq::{equal, not_equal}

pub extend CollapsingTextHelper with Hash::{hash_combine, hash}

pub extend CollapsingTextHelper with Show::{output, to_string}

pub impl @debug.Debug for CollapsingTextHelper with to_repr(self) {
  @debug.Repr::opaque_("CollapsingTextHelper", @debug.Repr::literal(self.0.to_string()))
}

pub extend CollapsingTextHelper with @debug.Debug::{to_repr}

pub(open) trait IsCollapsingTextHelper {
  as_collapsing_text_helper(Self) -> CollapsingTextHelper
}

pub impl IsCollapsingTextHelper for CollapsingTextHelper with as_collapsing_text_helper(self) {
  self
}

pub extend CollapsingTextHelper with IsCollapsingTextHelper::{as_collapsing_text_helper}

