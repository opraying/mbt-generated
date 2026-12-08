///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/LinearLayoutCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.InspectionCompanion>
/// java: androidx.appcompat.widget.LinearLayoutCompat$InspectionCompanion
pub struct LinearLayoutCompat_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_InspectionCompanion with fn from_jobject(
  obj,
) {
  LinearLayoutCompat_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/LinearLayoutCompat$InspectionCompanion")
}

///|
pub impl Eq for LinearLayoutCompat_InspectionCompanion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayoutCompat_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayoutCompat_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend LinearLayoutCompat_InspectionCompanion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayoutCompat_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LinearLayoutCompat_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayoutCompat_InspectionCompanion {
  fn as_linear_layout_compat_inspection_companion(Self) -> LinearLayoutCompat_InspectionCompanion
}

///|
pub impl IsLinearLayoutCompat_InspectionCompanion for LinearLayoutCompat_InspectionCompanion with fn as_linear_layout_compat_inspection_companion(
  self,
) {
  self
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with IsLinearLayoutCompat_InspectionCompanion::{
  as_linear_layout_compat_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for LinearLayoutCompat_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for LinearLayoutCompat_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_linear_layout_compat_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/LinearLayoutCompat$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] LinearLayoutCompat_InspectionCompanion::map_properties(
  self : LinearLayoutCompat_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_linear_layout_compat_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_linear_layout_compat_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/LinearLayoutCompat$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.InspectionCompanion#InspectionCompanion()>
pub fn LinearLayoutCompat_InspectionCompanion::new() -> LinearLayoutCompat_InspectionCompanion {
  let made = m_linear_layout_compat_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => LinearLayoutCompat_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutCompat_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_linear_layout_compat_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/LinearLayoutCompat$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/LinearLayoutCompat;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.InspectionCompanion#readProperties(androidx.appcompat.widget.LinearLayoutCompat,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsLinearLayoutCompat, T1 : @AndroidViewInspector.IsPropertyReader] LinearLayoutCompat_InspectionCompanion::read_properties(
  self : LinearLayoutCompat_InspectionCompanion,
  linear_layout_compat : T0,
  property_reader : T1,
) -> Unit {
  m_linear_layout_compat_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    linear_layout_compat.as_linear_layout_compat().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayoutCompat_InspectionCompanion::cast(
  obj : T,
) -> LinearLayoutCompat_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
