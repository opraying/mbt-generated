/// java: androidx.wear.watchface.control.data.HeadlessWatchFaceInstanceParams
/// shell: name only
pub struct HeadlessWatchFaceInstanceParams(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for HeadlessWatchFaceInstanceParams with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for HeadlessWatchFaceInstanceParams with from_jobject(obj) {
  HeadlessWatchFaceInstanceParams(obj)
}

pub impl @JniRuntime.JavaObject for HeadlessWatchFaceInstanceParams with static_class_name() {
  Some(b"androidx/wear/watchface/control/data/HeadlessWatchFaceInstanceParams")
}

pub impl Eq for HeadlessWatchFaceInstanceParams with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for HeadlessWatchFaceInstanceParams with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for HeadlessWatchFaceInstanceParams with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend HeadlessWatchFaceInstanceParams with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend HeadlessWatchFaceInstanceParams with Eq::{equal, not_equal}

pub extend HeadlessWatchFaceInstanceParams with Hash::{hash_combine, hash}

pub extend HeadlessWatchFaceInstanceParams with Show::{output, to_string}

pub impl @debug.Debug for HeadlessWatchFaceInstanceParams with to_repr(self) {
  @debug.Repr::opaque_("HeadlessWatchFaceInstanceParams", @debug.Repr::literal(self.0.to_string()))
}

pub extend HeadlessWatchFaceInstanceParams with @debug.Debug::{to_repr}

pub(open) trait IsHeadlessWatchFaceInstanceParams {
  as_headless_watch_face_instance_params(Self) -> HeadlessWatchFaceInstanceParams
}

pub impl IsHeadlessWatchFaceInstanceParams for HeadlessWatchFaceInstanceParams with as_headless_watch_face_instance_params(self) {
  self
}

pub extend HeadlessWatchFaceInstanceParams with IsHeadlessWatchFaceInstanceParams::{as_headless_watch_face_instance_params}

