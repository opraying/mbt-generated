/// java: androidx.browser.trusted.sharing.ShareData
/// shell: name only
pub struct ShareData(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ShareData with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ShareData with from_jobject(obj) {
  ShareData(obj)
}

pub impl @JniRuntime.JavaObject for ShareData with static_class_name() {
  Some(b"androidx/browser/trusted/sharing/ShareData")
}

pub impl Eq for ShareData with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ShareData with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ShareData with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ShareData with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ShareData with Eq::{equal, not_equal}

pub extend ShareData with Hash::{hash_combine, hash}

pub extend ShareData with Show::{output, to_string}

pub impl @debug.Debug for ShareData with to_repr(self) {
  @debug.Repr::opaque_("ShareData", @debug.Repr::literal(self.0.to_string()))
}

pub extend ShareData with @debug.Debug::{to_repr}

pub(open) trait IsShareData {
  as_share_data(Self) -> ShareData
}

pub impl IsShareData for ShareData with as_share_data(self) {
  self
}

pub extend ShareData with IsShareData::{as_share_data}

