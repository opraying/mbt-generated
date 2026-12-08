///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatRadioButton;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatRadioButton.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatRadioButton$InspectionCompanion
pub struct AppCompatRadioButton_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatRadioButton_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatRadioButton_InspectionCompanion with fn from_jobject(
  obj,
) {
  AppCompatRadioButton_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatRadioButton_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatRadioButton$InspectionCompanion")
}

///|
pub impl Eq for AppCompatRadioButton_InspectionCompanion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatRadioButton_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatRadioButton_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend AppCompatRadioButton_InspectionCompanion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AppCompatRadioButton_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatRadioButton_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatRadioButton_InspectionCompanion {
  fn as_app_compat_radio_button_inspection_companion(Self) -> AppCompatRadioButton_InspectionCompanion
}

///|
pub impl IsAppCompatRadioButton_InspectionCompanion for AppCompatRadioButton_InspectionCompanion with fn as_app_compat_radio_button_inspection_companion(
  self,
) {
  self
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with IsAppCompatRadioButton_InspectionCompanion::{
  as_app_compat_radio_button_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatRadioButton_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for AppCompatRadioButton_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatRadioButton_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_compat_radio_button_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatRadioButton$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatRadioButton.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatRadioButton_InspectionCompanion::map_properties(
  self : AppCompatRadioButton_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_app_compat_radio_button_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_app_compat_radio_button_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatRadioButton$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatRadioButton.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatRadioButton_InspectionCompanion::new() -> AppCompatRadioButton_InspectionCompanion {
  let made = m_app_compat_radio_button_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatRadioButton_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatRadioButton_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_compat_radio_button_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatRadioButton$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatRadioButton.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatRadioButton,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatRadioButton, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatRadioButton_InspectionCompanion::read_properties(
  self : AppCompatRadioButton_InspectionCompanion,
  app_compat_radio_button : T0,
  property_reader : T1,
) -> Unit {
  m_app_compat_radio_button_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    app_compat_radio_button.as_app_compat_radio_button().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatRadioButton_InspectionCompanion::cast(
  obj : T,
) -> AppCompatRadioButton_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
