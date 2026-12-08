///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Lcom/google/android/material/button/MaterialButton;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.InspectionCompanion>
/// java: com.google.android.material.button.MaterialButton$InspectionCompanion
pub struct MaterialButton_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButton_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_InspectionCompanion with fn from_jobject(
  obj,
) {
  MaterialButton_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_InspectionCompanion with fn static_class_name() {
  Some(b"com/google/android/material/button/MaterialButton$InspectionCompanion")
}

///|
pub impl Eq for MaterialButton_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButton_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButton_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButton_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButton_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend MaterialButton_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend MaterialButton_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButton_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialButton_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButton_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButton_InspectionCompanion {
  fn as_material_button_inspection_companion(Self) -> MaterialButton_InspectionCompanion
}

///|
pub impl IsMaterialButton_InspectionCompanion for MaterialButton_InspectionCompanion with fn as_material_button_inspection_companion(
  self,
) {
  self
}

///|
pub extend MaterialButton_InspectionCompanion with IsMaterialButton_InspectionCompanion::{
  as_material_button_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for MaterialButton_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend MaterialButton_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for MaterialButton_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButton_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_material_button_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButton$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] MaterialButton_InspectionCompanion::map_properties(
  self : MaterialButton_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_material_button_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_material_button_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButton$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.InspectionCompanion#InspectionCompanion()>
pub fn MaterialButton_InspectionCompanion::new() -> MaterialButton_InspectionCompanion {
  let made = m_material_button_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => MaterialButton_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButton_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_material_button_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButton$InspectionCompanion", b"readProperties",
  b"(Lcom/google/android/material/button/MaterialButton;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.InspectionCompanion#readProperties(com.google.android.material.button.MaterialButton,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsMaterialButton, T1 : @AndroidViewInspector.IsPropertyReader] MaterialButton_InspectionCompanion::read_properties(
  self : MaterialButton_InspectionCompanion,
  material_button : T0,
  property_reader : T1,
) -> Unit {
  m_material_button_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    material_button.as_material_button().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButton_InspectionCompanion::cast(
  obj : T,
) -> MaterialButton_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
