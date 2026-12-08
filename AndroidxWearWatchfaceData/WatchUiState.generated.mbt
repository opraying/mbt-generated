///|
/// java: androidx.wear.watchface.data.WatchUiState
/// shell: name only
pub struct WatchUiState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchUiState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchUiState with fn from_jobject(obj) {
  WatchUiState(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchUiState with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/WatchUiState")
}

///|
pub impl Eq for WatchUiState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchUiState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchUiState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchUiState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchUiState with Eq::{equal, not_equal}

///|
pub extend WatchUiState with Hash::{hash_combine, hash}

///|
pub extend WatchUiState with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchUiState with fn to_repr(self) {
  @debug.Repr::opaque_("WatchUiState", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchUiState with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchUiState {
  fn as_watch_ui_state(Self) -> WatchUiState
}

///|
pub impl IsWatchUiState for WatchUiState with fn as_watch_ui_state(self) {
  self
}

///|
pub extend WatchUiState with IsWatchUiState::{as_watch_ui_state}
