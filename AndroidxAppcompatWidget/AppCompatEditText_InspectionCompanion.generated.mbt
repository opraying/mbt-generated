///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatEditText;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatEditText.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatEditText$InspectionCompanion
pub struct AppCompatEditText_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatEditText_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatEditText_InspectionCompanion with fn from_jobject(
  obj,
) {
  AppCompatEditText_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatEditText_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatEditText$InspectionCompanion")
}

///|
pub impl Eq for AppCompatEditText_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatEditText_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatEditText_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatEditText_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatEditText_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend AppCompatEditText_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend AppCompatEditText_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatEditText_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatEditText_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatEditText_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatEditText_InspectionCompanion {
  fn as_app_compat_edit_text_inspection_companion(Self) -> AppCompatEditText_InspectionCompanion
}

///|
pub impl IsAppCompatEditText_InspectionCompanion for AppCompatEditText_InspectionCompanion with fn as_app_compat_edit_text_inspection_companion(
  self,
) {
  self
}

///|
pub extend AppCompatEditText_InspectionCompanion with IsAppCompatEditText_InspectionCompanion::{
  as_app_compat_edit_text_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatEditText_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend AppCompatEditText_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for AppCompatEditText_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatEditText_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_compat_edit_text_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatEditText$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatEditText.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatEditText_InspectionCompanion::map_properties(
  self : AppCompatEditText_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_app_compat_edit_text_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_app_compat_edit_text_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatEditText$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatEditText.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatEditText_InspectionCompanion::new() -> AppCompatEditText_InspectionCompanion {
  let made = m_app_compat_edit_text_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatEditText_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatEditText_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_compat_edit_text_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatEditText$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/AppCompatEditText;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatEditText.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatEditText,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatEditText, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatEditText_InspectionCompanion::read_properties(
  self : AppCompatEditText_InspectionCompanion,
  app_compat_edit_text : T0,
  property_reader : T1,
) -> Unit {
  m_app_compat_edit_text_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    app_compat_edit_text.as_app_compat_edit_text().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatEditText_InspectionCompanion::cast(
  obj : T,
) -> AppCompatEditText_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
