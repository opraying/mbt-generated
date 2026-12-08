///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsReceiver.Companion>
/// java: androidx.wear.watchface.BroadcastsReceiver$Companion
pub struct BroadcastsReceiver_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_Companion with fn from_jobject(
  obj,
) {
  BroadcastsReceiver_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastsReceiver_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/BroadcastsReceiver$Companion")
}

///|
pub impl Eq for BroadcastsReceiver_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastsReceiver_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastsReceiver_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastsReceiver_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastsReceiver_Companion with Eq::{equal, not_equal}

///|
pub extend BroadcastsReceiver_Companion with Hash::{hash_combine, hash}

///|
pub extend BroadcastsReceiver_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastsReceiver_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastsReceiver_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastsReceiver_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastsReceiver_Companion {
  fn as_broadcasts_receiver_companion(Self) -> BroadcastsReceiver_Companion
}

///|
pub impl IsBroadcastsReceiver_Companion for BroadcastsReceiver_Companion with fn as_broadcasts_receiver_companion(
  self,
) {
  self
}

///|
pub extend BroadcastsReceiver_Companion with IsBroadcastsReceiver_Companion::{
  as_broadcasts_receiver_companion,
}

///|
pub impl @JavaLang.IsObject for BroadcastsReceiver_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastsReceiver_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastsReceiver_Companion::cast(
  obj : T,
) -> BroadcastsReceiver_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
