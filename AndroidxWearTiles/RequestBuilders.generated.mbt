/// Builders for request messages used to fetch tiles and resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders>
/// java: androidx.wear.tiles.RequestBuilders
pub struct RequestBuilders(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RequestBuilders with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RequestBuilders with from_jobject(obj) {
  RequestBuilders(obj)
}

pub impl @JniRuntime.JavaObject for RequestBuilders with static_class_name() {
  Some(b"androidx/wear/tiles/RequestBuilders")
}

pub impl Eq for RequestBuilders with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RequestBuilders with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RequestBuilders with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RequestBuilders with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RequestBuilders with Eq::{equal, not_equal}

pub extend RequestBuilders with Hash::{hash_combine, hash}

pub extend RequestBuilders with Show::{output, to_string}

pub impl @debug.Debug for RequestBuilders with to_repr(self) {
  @debug.Repr::opaque_("RequestBuilders", @debug.Repr::literal(self.0.to_string()))
}

pub extend RequestBuilders with @debug.Debug::{to_repr}

pub(open) trait IsRequestBuilders {
  as_request_builders(Self) -> RequestBuilders
}

pub impl IsRequestBuilders for RequestBuilders with as_request_builders(self) {
  self
}

pub extend RequestBuilders with IsRequestBuilders::{as_request_builders}

pub impl @JavaLang.IsObject for RequestBuilders with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RequestBuilders with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] RequestBuilders::cast(obj : T) -> RequestBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}

