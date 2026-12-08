///|
/// java: androidx.browser.trusted.sharing.ShareData
/// shell: name only
pub struct ShareData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareData with fn from_jobject(obj) {
  ShareData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareData with fn static_class_name() {
  Some(b"androidx/browser/trusted/sharing/ShareData")
}

///|
pub impl Eq for ShareData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareData with Eq::{equal, not_equal}

///|
pub extend ShareData with Hash::{hash_combine, hash}

///|
pub extend ShareData with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareData with fn to_repr(self) {
  @debug.Repr::opaque_("ShareData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShareData with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareData {
  fn as_share_data(Self) -> ShareData
}

///|
pub impl IsShareData for ShareData with fn as_share_data(self) {
  self
}

///|
pub extend ShareData with IsShareData::{as_share_data}
