///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationPersistencePolicies>
/// java: androidx.wear.watchface.complications.data.ComplicationPersistencePolicies
pub struct ComplicationPersistencePolicies(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicies with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicies with fn from_jobject(
  obj,
) {
  ComplicationPersistencePolicies(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicies with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationPersistencePolicies",
  )
}

///|
pub impl Eq for ComplicationPersistencePolicies with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationPersistencePolicies with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationPersistencePolicies with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationPersistencePolicies with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationPersistencePolicies with Eq::{equal, not_equal}

///|
pub extend ComplicationPersistencePolicies with Hash::{hash_combine, hash}

///|
pub extend ComplicationPersistencePolicies with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationPersistencePolicies with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationPersistencePolicies",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationPersistencePolicies with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationPersistencePolicies {
  fn as_complication_persistence_policies(Self) -> ComplicationPersistencePolicies
}

///|
pub impl IsComplicationPersistencePolicies for ComplicationPersistencePolicies with fn as_complication_persistence_policies(
  self,
) {
  self
}

///|
pub extend ComplicationPersistencePolicies with IsComplicationPersistencePolicies::{
  as_complication_persistence_policies,
}

///|
pub impl @JavaLang.IsObject for ComplicationPersistencePolicies with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationPersistencePolicies with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationPersistencePolicies#CACHING_ALLOWED>
pub const ComplicationPersistencePolicies_CACHING_ALLOWED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationPersistencePolicies#DO_NOT_PERSIST>
pub const ComplicationPersistencePolicies_DO_NOT_PERSIST : Int32 = 1

///|
let f_complication_persistence_policies__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationPersistencePolicies",
  b"INSTANCE", b"Landroidx/wear/watchface/complications/data/ComplicationPersistencePolicies;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationPersistencePolicies#INSTANCE>
pub fn ComplicationPersistencePolicies::get_instance() -> ComplicationPersistencePolicies {
  match f_complication_persistence_policies__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationPersistencePolicies::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationPersistencePolicies::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationPersistencePolicies::cast(
  obj : T,
) -> ComplicationPersistencePolicies? {
  @JniRuntime.cast(obj.as_jobject())
}
