///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatSpinner;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatSpinner.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatSpinner$InspectionCompanion
pub struct AppCompatSpinner_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatSpinner_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatSpinner_InspectionCompanion with fn from_jobject(
  obj,
) {
  AppCompatSpinner_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatSpinner_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatSpinner$InspectionCompanion")
}

///|
pub impl Eq for AppCompatSpinner_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatSpinner_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatSpinner_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatSpinner_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatSpinner_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend AppCompatSpinner_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend AppCompatSpinner_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatSpinner_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatSpinner_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatSpinner_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatSpinner_InspectionCompanion {
  fn as_app_compat_spinner_inspection_companion(Self) -> AppCompatSpinner_InspectionCompanion
}

///|
pub impl IsAppCompatSpinner_InspectionCompanion for AppCompatSpinner_InspectionCompanion with fn as_app_compat_spinner_inspection_companion(
  self,
) {
  self
}

///|
pub extend AppCompatSpinner_InspectionCompanion with IsAppCompatSpinner_InspectionCompanion::{
  as_app_compat_spinner_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatSpinner_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend AppCompatSpinner_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for AppCompatSpinner_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatSpinner_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_compat_spinner_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatSpinner$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatSpinner.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatSpinner_InspectionCompanion::map_properties(
  self : AppCompatSpinner_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_app_compat_spinner_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_app_compat_spinner_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatSpinner$InspectionCompanion", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatSpinner.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatSpinner_InspectionCompanion::new() -> AppCompatSpinner_InspectionCompanion {
  let made = m_app_compat_spinner_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatSpinner_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatSpinner_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_compat_spinner_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatSpinner$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatSpinner.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatSpinner,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatSpinner, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatSpinner_InspectionCompanion::read_properties(
  self : AppCompatSpinner_InspectionCompanion,
  app_compat_spinner : T0,
  property_reader : T1,
) -> Unit {
  m_app_compat_spinner_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    app_compat_spinner.as_app_compat_spinner().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatSpinner_InspectionCompanion::cast(
  obj : T,
) -> AppCompatSpinner_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
