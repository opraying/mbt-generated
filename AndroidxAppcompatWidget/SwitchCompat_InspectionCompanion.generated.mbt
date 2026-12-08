///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/SwitchCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat.InspectionCompanion>
/// java: androidx.appcompat.widget.SwitchCompat$InspectionCompanion
pub struct SwitchCompat_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwitchCompat_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwitchCompat_InspectionCompanion with fn from_jobject(
  obj,
) {
  SwitchCompat_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwitchCompat_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SwitchCompat$InspectionCompanion")
}

///|
pub impl Eq for SwitchCompat_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SwitchCompat_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwitchCompat_InspectionCompanion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwitchCompat_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwitchCompat_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend SwitchCompat_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend SwitchCompat_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for SwitchCompat_InspectionCompanion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SwitchCompat_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwitchCompat_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwitchCompat_InspectionCompanion {
  fn as_switch_compat_inspection_companion(Self) -> SwitchCompat_InspectionCompanion
}

///|
pub impl IsSwitchCompat_InspectionCompanion for SwitchCompat_InspectionCompanion with fn as_switch_compat_inspection_companion(
  self,
) {
  self
}

///|
pub extend SwitchCompat_InspectionCompanion with IsSwitchCompat_InspectionCompanion::{
  as_switch_compat_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for SwitchCompat_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend SwitchCompat_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for SwitchCompat_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwitchCompat_InspectionCompanion with @JavaLang.IsObject::{as_object}

///|
let m_switch_compat_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] SwitchCompat_InspectionCompanion::map_properties(
  self : SwitchCompat_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_switch_compat_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_switch_compat_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat$InspectionCompanion", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat.InspectionCompanion#InspectionCompanion()>
pub fn SwitchCompat_InspectionCompanion::new() -> SwitchCompat_InspectionCompanion {
  let made = m_switch_compat_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => SwitchCompat_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchCompat_InspectionCompanion::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_compat_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/SwitchCompat;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat.InspectionCompanion#readProperties(androidx.appcompat.widget.SwitchCompat,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsSwitchCompat, T1 : @AndroidViewInspector.IsPropertyReader] SwitchCompat_InspectionCompanion::read_properties(
  self : SwitchCompat_InspectionCompanion,
  switch_compat : T0,
  property_reader : T1,
) -> Unit {
  m_switch_compat_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    switch_compat.as_switch_compat().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SwitchCompat_InspectionCompanion::cast(
  obj : T,
) -> SwitchCompat_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
