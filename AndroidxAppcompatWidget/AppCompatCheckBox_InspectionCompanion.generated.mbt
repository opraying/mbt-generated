///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatCheckBox;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatCheckBox.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatCheckBox$InspectionCompanion
pub struct AppCompatCheckBox_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatCheckBox_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatCheckBox_InspectionCompanion with fn from_jobject(
  obj,
) {
  AppCompatCheckBox_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatCheckBox_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatCheckBox$InspectionCompanion")
}

///|
pub impl Eq for AppCompatCheckBox_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatCheckBox_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatCheckBox_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend AppCompatCheckBox_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend AppCompatCheckBox_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatCheckBox_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatCheckBox_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatCheckBox_InspectionCompanion {
  fn as_app_compat_check_box_inspection_companion(Self) -> AppCompatCheckBox_InspectionCompanion
}

///|
pub impl IsAppCompatCheckBox_InspectionCompanion for AppCompatCheckBox_InspectionCompanion with fn as_app_compat_check_box_inspection_companion(
  self,
) {
  self
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with IsAppCompatCheckBox_InspectionCompanion::{
  as_app_compat_check_box_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatCheckBox_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for AppCompatCheckBox_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatCheckBox_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_compat_check_box_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatCheckBox$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatCheckBox.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatCheckBox_InspectionCompanion::map_properties(
  self : AppCompatCheckBox_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_app_compat_check_box_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_app_compat_check_box_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatCheckBox$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatCheckBox.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatCheckBox_InspectionCompanion::new() -> AppCompatCheckBox_InspectionCompanion {
  let made = m_app_compat_check_box_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatCheckBox_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatCheckBox_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_compat_check_box_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatCheckBox$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/AppCompatCheckBox;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatCheckBox.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatCheckBox,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatCheckBox, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatCheckBox_InspectionCompanion::read_properties(
  self : AppCompatCheckBox_InspectionCompanion,
  app_compat_check_box : T0,
  property_reader : T1,
) -> Unit {
  m_app_compat_check_box_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    app_compat_check_box.as_app_compat_check_box().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatCheckBox_InspectionCompanion::cast(
  obj : T,
) -> AppCompatCheckBox_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
