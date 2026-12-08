///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData.RangedValueType>
/// java: androidx.wear.watchface.complications.data.RangedValueComplicationData$RangedValueType
pub struct RangedValueComplicationData_RangedValueType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_RangedValueType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_RangedValueType with fn from_jobject(
  obj,
) {
  RangedValueComplicationData_RangedValueType(obj)
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_RangedValueType with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/RangedValueComplicationData$RangedValueType",
  )
}

///|
pub impl Eq for RangedValueComplicationData_RangedValueType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RangedValueComplicationData_RangedValueType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RangedValueComplicationData_RangedValueType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RangedValueComplicationData_RangedValueType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RangedValueComplicationData_RangedValueType with Eq::{
  equal,
  not_equal,
}

///|
pub extend RangedValueComplicationData_RangedValueType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RangedValueComplicationData_RangedValueType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RangedValueComplicationData_RangedValueType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RangedValueComplicationData_RangedValueType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RangedValueComplicationData_RangedValueType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRangedValueComplicationData_RangedValueType {
  fn as_ranged_value_complication_data_ranged_value_type(Self) -> RangedValueComplicationData_RangedValueType
}

///|
pub impl IsRangedValueComplicationData_RangedValueType for RangedValueComplicationData_RangedValueType with fn as_ranged_value_complication_data_ranged_value_type(
  self,
) {
  self
}

///|
pub extend RangedValueComplicationData_RangedValueType with IsRangedValueComplicationData_RangedValueType::{
  as_ranged_value_complication_data_ranged_value_type,
}

///|
pub impl @JavaLang.IsObject for RangedValueComplicationData_RangedValueType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RangedValueComplicationData_RangedValueType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RangedValueComplicationData_RangedValueType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RangedValueComplicationData_RangedValueType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RangedValueComplicationData_RangedValueType::cast(
  obj : T,
) -> RangedValueComplicationData_RangedValueType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.data.RangedValueComplicationData$RangedValueType.annotationType`.
pub fn RangedValueComplicationData_RangedValueType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RangedValueComplicationData_RangedValueType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/watchface/complications/data/RangedValueComplicationData$RangedValueType",
    ],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  RangedValueComplicationData_RangedValueType::from_jobject(__proxy)
}
