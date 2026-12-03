/// java: androidx.wear.watchface.control.IWatchfaceReadyListener
/// shell: name only
pub struct IWatchfaceReadyListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IWatchfaceReadyListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IWatchfaceReadyListener with from_jobject(obj) {
  IWatchfaceReadyListener(obj)
}

pub impl @JniRuntime.JavaObject for IWatchfaceReadyListener with static_class_name() {
  Some(b"androidx/wear/watchface/control/IWatchfaceReadyListener")
}

pub impl Eq for IWatchfaceReadyListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IWatchfaceReadyListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IWatchfaceReadyListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IWatchfaceReadyListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IWatchfaceReadyListener with Eq::{equal, not_equal}

pub extend IWatchfaceReadyListener with Hash::{hash_combine, hash}

pub extend IWatchfaceReadyListener with Show::{output, to_string}

pub impl @debug.Debug for IWatchfaceReadyListener with to_repr(self) {
  @debug.Repr::opaque_("IWatchfaceReadyListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend IWatchfaceReadyListener with @debug.Debug::{to_repr}

pub(open) trait IsIWatchfaceReadyListener {
  as_i_watchface_ready_listener(Self) -> IWatchfaceReadyListener
}

pub impl IsIWatchfaceReadyListener for IWatchfaceReadyListener with as_i_watchface_ready_listener(self) {
  self
}

pub extend IWatchfaceReadyListener with IsIWatchfaceReadyListener::{as_i_watchface_ready_listener}

