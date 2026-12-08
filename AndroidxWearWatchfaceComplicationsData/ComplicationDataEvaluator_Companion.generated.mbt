///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator.Companion>
/// java: androidx.wear.watchface.complications.data.ComplicationDataEvaluator$Companion
pub struct ComplicationDataEvaluator_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator_Companion with fn from_jobject(
  obj,
) {
  ComplicationDataEvaluator_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator$Companion",
  )
}

///|
pub impl Eq for ComplicationDataEvaluator_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataEvaluator_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataEvaluator_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataEvaluator_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataEvaluator_Companion with Eq::{equal, not_equal}

///|
pub extend ComplicationDataEvaluator_Companion with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataEvaluator_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataEvaluator_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationDataEvaluator_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataEvaluator_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataEvaluator_Companion {
  fn as_complication_data_evaluator_companion(Self) -> ComplicationDataEvaluator_Companion
}

///|
pub impl IsComplicationDataEvaluator_Companion for ComplicationDataEvaluator_Companion with fn as_complication_data_evaluator_companion(
  self,
) {
  self
}

///|
pub extend ComplicationDataEvaluator_Companion with IsComplicationDataEvaluator_Companion::{
  as_complication_data_evaluator_companion,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataEvaluator_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataEvaluator_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_complication_data_evaluator_companion__invalid_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator$Companion",
  b"getINVALID_DATA", b"()Landroid/support/wearable/complications/ComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator.Companion#getINVALID_DATA()>
pub fn ComplicationDataEvaluator_Companion::invalid_data(
  self : ComplicationDataEvaluator_Companion,
) -> @AndroidSupportWearableComplications.ComplicationData {
  let value = m_complication_data_evaluator_companion__invalid_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataEvaluator_Companion::cast(
  obj : T,
) -> ComplicationDataEvaluator_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
