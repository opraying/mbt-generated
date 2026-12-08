///|
/// java: androidx.webkit.internal.AssetHelper
/// shell: name only
pub struct AssetHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetHelper with fn from_jobject(obj) {
  AssetHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetHelper with fn static_class_name() {
  Some(b"androidx/webkit/internal/AssetHelper")
}

///|
pub impl Eq for AssetHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssetHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetHelper with Eq::{equal, not_equal}

///|
pub extend AssetHelper with Hash::{hash_combine, hash}

///|
pub extend AssetHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for AssetHelper with fn to_repr(self) {
  @debug.Repr::opaque_("AssetHelper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AssetHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssetHelper {
  fn as_asset_helper(Self) -> AssetHelper
}

///|
pub impl IsAssetHelper for AssetHelper with fn as_asset_helper(self) {
  self
}

///|
pub extend AssetHelper with IsAssetHelper::{as_asset_helper}
