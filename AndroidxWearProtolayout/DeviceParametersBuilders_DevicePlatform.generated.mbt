///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DevicePlatform>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$DevicePlatform
pub struct DeviceParametersBuilders_DevicePlatform(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DevicePlatform with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DevicePlatform with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_DevicePlatform(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DevicePlatform with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DeviceParametersBuilders$DevicePlatform")
}

///|
pub impl Eq for DeviceParametersBuilders_DevicePlatform with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_DevicePlatform with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_DevicePlatform with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with Eq::{equal, not_equal}

///|
pub extend DeviceParametersBuilders_DevicePlatform with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersBuilders_DevicePlatform with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_DevicePlatform",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceParametersBuilders_DevicePlatform {
  fn as_device_parameters_builders_device_platform(Self) -> DeviceParametersBuilders_DevicePlatform
}

///|
pub impl IsDeviceParametersBuilders_DevicePlatform for DeviceParametersBuilders_DevicePlatform with fn as_device_parameters_builders_device_platform(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with IsDeviceParametersBuilders_DevicePlatform::{
  as_device_parameters_builders_device_platform,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_DevicePlatform with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for DeviceParametersBuilders_DevicePlatform with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_DevicePlatform with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_DevicePlatform::cast(
  obj : T,
) -> DeviceParametersBuilders_DevicePlatform? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DeviceParametersBuilders$DevicePlatform.annotationType`.
pub fn DeviceParametersBuilders_DevicePlatform::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> DeviceParametersBuilders_DevicePlatform raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DeviceParametersBuilders$DevicePlatform"],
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
  DeviceParametersBuilders_DevicePlatform::from_jobject(__proxy)
}
