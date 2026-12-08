///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.ScreenShape>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$ScreenShape
pub struct DeviceParametersBuilders_ScreenShape(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_ScreenShape with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_ScreenShape with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_ScreenShape(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_ScreenShape with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DeviceParametersBuilders$ScreenShape")
}

///|
pub impl Eq for DeviceParametersBuilders_ScreenShape with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_ScreenShape with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_ScreenShape with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_ScreenShape with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_ScreenShape with Eq::{equal, not_equal}

///|
pub extend DeviceParametersBuilders_ScreenShape with Hash::{hash_combine, hash}

///|
pub extend DeviceParametersBuilders_ScreenShape with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceParametersBuilders_ScreenShape with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_ScreenShape",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_ScreenShape with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceParametersBuilders_ScreenShape {
  fn as_device_parameters_builders_screen_shape(Self) -> DeviceParametersBuilders_ScreenShape
}

///|
pub impl IsDeviceParametersBuilders_ScreenShape for DeviceParametersBuilders_ScreenShape with fn as_device_parameters_builders_screen_shape(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_ScreenShape with IsDeviceParametersBuilders_ScreenShape::{
  as_device_parameters_builders_screen_shape,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_ScreenShape with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_ScreenShape with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for DeviceParametersBuilders_ScreenShape with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_ScreenShape with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_ScreenShape::cast(
  obj : T,
) -> DeviceParametersBuilders_ScreenShape? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DeviceParametersBuilders$ScreenShape.annotationType`.
pub fn DeviceParametersBuilders_ScreenShape::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> DeviceParametersBuilders_ScreenShape raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DeviceParametersBuilders$ScreenShape"],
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
  DeviceParametersBuilders_ScreenShape::from_jobject(__proxy)
}
