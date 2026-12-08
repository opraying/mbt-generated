///|
/// java: androidx.wear.watchface.control.IWatchfaceListener
/// shell: name only
pub struct IWatchfaceListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IWatchfaceListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IWatchfaceListener with fn from_jobject(obj) {
  IWatchfaceListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for IWatchfaceListener with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/IWatchfaceListener")
}

///|
pub impl Eq for IWatchfaceListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IWatchfaceListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IWatchfaceListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IWatchfaceListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IWatchfaceListener with Eq::{equal, not_equal}

///|
pub extend IWatchfaceListener with Hash::{hash_combine, hash}

///|
pub extend IWatchfaceListener with Show::{output, to_string}

///|
pub impl @debug.Debug for IWatchfaceListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IWatchfaceListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IWatchfaceListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsIWatchfaceListener {
  fn as_i_watchface_listener(Self) -> IWatchfaceListener
}

///|
pub impl IsIWatchfaceListener for IWatchfaceListener with fn as_i_watchface_listener(
  self,
) {
  self
}

///|
pub extend IWatchfaceListener with IsIWatchfaceListener::{
  as_i_watchface_listener,
}
