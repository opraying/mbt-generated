///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatTextView;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatTextView.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatTextView$InspectionCompanion
pub struct AppCompatTextView_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatTextView_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatTextView_InspectionCompanion with fn from_jobject(
  obj,
) {
  AppCompatTextView_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatTextView_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatTextView$InspectionCompanion")
}

///|
pub impl Eq for AppCompatTextView_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatTextView_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatTextView_InspectionCompanion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatTextView_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatTextView_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend AppCompatTextView_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend AppCompatTextView_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatTextView_InspectionCompanion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatTextView_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatTextView_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatTextView_InspectionCompanion {
  fn as_app_compat_text_view_inspection_companion(Self) -> AppCompatTextView_InspectionCompanion
}

///|
pub impl IsAppCompatTextView_InspectionCompanion for AppCompatTextView_InspectionCompanion with fn as_app_compat_text_view_inspection_companion(
  self,
) {
  self
}

///|
pub extend AppCompatTextView_InspectionCompanion with IsAppCompatTextView_InspectionCompanion::{
  as_app_compat_text_view_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatTextView_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend AppCompatTextView_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for AppCompatTextView_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatTextView_InspectionCompanion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_compat_text_view_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatTextView$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatTextView.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatTextView_InspectionCompanion::map_properties(
  self : AppCompatTextView_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_app_compat_text_view_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_app_compat_text_view_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatTextView$InspectionCompanion", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatTextView.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatTextView_InspectionCompanion::new() -> AppCompatTextView_InspectionCompanion {
  let made = m_app_compat_text_view_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatTextView_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatTextView_InspectionCompanion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_app_compat_text_view_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatTextView$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/AppCompatTextView;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatTextView.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatTextView,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatTextView, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatTextView_InspectionCompanion::read_properties(
  self : AppCompatTextView_InspectionCompanion,
  app_compat_text_view : T0,
  property_reader : T1,
) -> Unit {
  m_app_compat_text_view_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    app_compat_text_view.as_app_compat_text_view().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatTextView_InspectionCompanion::cast(
  obj : T,
) -> AppCompatTextView_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
