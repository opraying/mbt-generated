///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDisplayPolicies>
/// java: androidx.wear.watchface.complications.data.ComplicationDisplayPolicies
pub struct ComplicationDisplayPolicies(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicies with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicies with fn from_jobject(
  obj,
) {
  ComplicationDisplayPolicies(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicies with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationDisplayPolicies",
  )
}

///|
pub impl Eq for ComplicationDisplayPolicies with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDisplayPolicies with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDisplayPolicies with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDisplayPolicies with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDisplayPolicies with Eq::{equal, not_equal}

///|
pub extend ComplicationDisplayPolicies with Hash::{hash_combine, hash}

///|
pub extend ComplicationDisplayPolicies with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDisplayPolicies with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationDisplayPolicies",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDisplayPolicies with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDisplayPolicies {
  fn as_complication_display_policies(Self) -> ComplicationDisplayPolicies
}

///|
pub impl IsComplicationDisplayPolicies for ComplicationDisplayPolicies with fn as_complication_display_policies(
  self,
) {
  self
}

///|
pub extend ComplicationDisplayPolicies with IsComplicationDisplayPolicies::{
  as_complication_display_policies,
}

///|
pub impl @JavaLang.IsObject for ComplicationDisplayPolicies with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDisplayPolicies with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDisplayPolicies#ALWAYS_DISPLAY>
pub const ComplicationDisplayPolicies_ALWAYS_DISPLAY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDisplayPolicies#DO_NOT_SHOW_WHEN_DEVICE_LOCKED>
pub const ComplicationDisplayPolicies_DO_NOT_SHOW_WHEN_DEVICE_LOCKED : Int32 = 1

///|
let f_complication_display_policies__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDisplayPolicies", b"INSTANCE",
  b"Landroidx/wear/watchface/complications/data/ComplicationDisplayPolicies;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDisplayPolicies#INSTANCE>
pub fn ComplicationDisplayPolicies::get_instance() -> ComplicationDisplayPolicies {
  match f_complication_display_policies__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationDisplayPolicies::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationDisplayPolicies::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDisplayPolicies::cast(
  obj : T,
) -> ComplicationDisplayPolicies? {
  @JniRuntime.cast(obj.as_jobject())
}
