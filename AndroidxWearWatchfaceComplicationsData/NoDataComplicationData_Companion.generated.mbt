///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NoDataComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.NoDataComplicationData$Companion
pub struct NoDataComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData_Companion with fn from_jobject(
  obj,
) {
  NoDataComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoDataComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NoDataComplicationData$Companion",
  )
}

///|
pub impl Eq for NoDataComplicationData_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoDataComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoDataComplicationData_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoDataComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoDataComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend NoDataComplicationData_Companion with Hash::{hash_combine, hash}

///|
pub extend NoDataComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for NoDataComplicationData_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoDataComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoDataComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoDataComplicationData_Companion {
  fn as_no_data_complication_data_companion(Self) -> NoDataComplicationData_Companion
}

///|
pub impl IsNoDataComplicationData_Companion for NoDataComplicationData_Companion with fn as_no_data_complication_data_companion(
  self,
) {
  self
}

///|
pub extend NoDataComplicationData_Companion with IsNoDataComplicationData_Companion::{
  as_no_data_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for NoDataComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoDataComplicationData_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] NoDataComplicationData_Companion::cast(
  obj : T,
) -> NoDataComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
