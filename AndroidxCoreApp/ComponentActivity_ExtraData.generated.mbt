///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity.ExtraData>
/// java: androidx.core.app.ComponentActivity$ExtraData
pub struct ComponentActivity_ExtraData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_ExtraData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_ExtraData with fn from_jobject(
  obj,
) {
  ComponentActivity_ExtraData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_ExtraData with fn static_class_name() {
  Some(b"androidx/core/app/ComponentActivity$ExtraData")
}

///|
pub impl Eq for ComponentActivity_ExtraData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentActivity_ExtraData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentActivity_ExtraData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentActivity_ExtraData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentActivity_ExtraData with Eq::{equal, not_equal}

///|
pub extend ComponentActivity_ExtraData with Hash::{hash_combine, hash}

///|
pub extend ComponentActivity_ExtraData with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentActivity_ExtraData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentActivity_ExtraData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentActivity_ExtraData with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentActivity_ExtraData {
  fn as_component_activity_extra_data(Self) -> ComponentActivity_ExtraData
}

///|
pub impl IsComponentActivity_ExtraData for ComponentActivity_ExtraData with fn as_component_activity_extra_data(
  self,
) {
  self
}

///|
pub extend ComponentActivity_ExtraData with IsComponentActivity_ExtraData::{
  as_component_activity_extra_data,
}

///|
pub impl @JavaLang.IsObject for ComponentActivity_ExtraData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentActivity_ExtraData with @JavaLang.IsObject::{as_object}

///|
let m_component_activity_extra_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ComponentActivity$ExtraData", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ComponentActivity.ExtraData#ExtraData()>
pub fn ComponentActivity_ExtraData::new() -> ComponentActivity_ExtraData {
  let made = m_component_activity_extra_data__new.invoke_new_0()
  match made {
    Some(obj) => ComponentActivity_ExtraData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentActivity_ExtraData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentActivity_ExtraData::cast(
  obj : T,
) -> ComponentActivity_ExtraData? {
  @JniRuntime.cast(obj.as_jobject())
}
