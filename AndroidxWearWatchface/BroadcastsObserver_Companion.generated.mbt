/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BroadcastsObserver.Companion>
/// java: androidx.wear.watchface.BroadcastsObserver$Companion
pub struct BroadcastsObserver_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BroadcastsObserver_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BroadcastsObserver_Companion with from_jobject(obj) {
  BroadcastsObserver_Companion(obj)
}

pub impl @JniRuntime.JavaObject for BroadcastsObserver_Companion with static_class_name() {
  Some(b"androidx/wear/watchface/BroadcastsObserver$Companion")
}

pub impl Eq for BroadcastsObserver_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BroadcastsObserver_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BroadcastsObserver_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BroadcastsObserver_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BroadcastsObserver_Companion with Eq::{equal, not_equal}

pub extend BroadcastsObserver_Companion with Hash::{hash_combine, hash}

pub extend BroadcastsObserver_Companion with Show::{output, to_string}

pub impl @debug.Debug for BroadcastsObserver_Companion with to_repr(self) {
  @debug.Repr::opaque_("BroadcastsObserver_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend BroadcastsObserver_Companion with @debug.Debug::{to_repr}

pub(open) trait IsBroadcastsObserver_Companion {
  as_broadcasts_observer_companion(Self) -> BroadcastsObserver_Companion
}

pub impl IsBroadcastsObserver_Companion for BroadcastsObserver_Companion with as_broadcasts_observer_companion(self) {
  self
}

pub extend BroadcastsObserver_Companion with IsBroadcastsObserver_Companion::{as_broadcasts_observer_companion}

pub impl @JavaLang.IsObject for BroadcastsObserver_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BroadcastsObserver_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] BroadcastsObserver_Companion::cast(obj : T) -> BroadcastsObserver_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

