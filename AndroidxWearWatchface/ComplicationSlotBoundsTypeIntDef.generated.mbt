///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsTypeIntDef>
/// java: androidx.wear.watchface.ComplicationSlotBoundsTypeIntDef
pub struct ComplicationSlotBoundsTypeIntDef(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsTypeIntDef with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsTypeIntDef with fn from_jobject(
  obj,
) {
  ComplicationSlotBoundsTypeIntDef(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsTypeIntDef with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotBoundsTypeIntDef")
}

///|
pub impl Eq for ComplicationSlotBoundsTypeIntDef with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotBoundsTypeIntDef with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotBoundsTypeIntDef with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotBoundsTypeIntDef with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotBoundsTypeIntDef with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotBoundsTypeIntDef with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlotBoundsTypeIntDef",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotBoundsTypeIntDef {
  fn as_complication_slot_bounds_type_int_def(Self) -> ComplicationSlotBoundsTypeIntDef
}

///|
pub impl IsComplicationSlotBoundsTypeIntDef for ComplicationSlotBoundsTypeIntDef with fn as_complication_slot_bounds_type_int_def(
  self,
) {
  self
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with IsComplicationSlotBoundsTypeIntDef::{
  as_complication_slot_bounds_type_int_def,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlotBoundsTypeIntDef with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ComplicationSlotBoundsTypeIntDef with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ComplicationSlotBoundsTypeIntDef with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlotBoundsTypeIntDef::cast(
  obj : T,
) -> ComplicationSlotBoundsTypeIntDef? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.ComplicationSlotBoundsTypeIntDef.annotationType`.
pub fn ComplicationSlotBoundsTypeIntDef::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ComplicationSlotBoundsTypeIntDef raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/ComplicationSlotBoundsTypeIntDef"],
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
  ComplicationSlotBoundsTypeIntDef::from_jobject(__proxy)
}
