/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/AppCompatButton;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatButton.InspectionCompanion>
/// java: androidx.appcompat.widget.AppCompatButton$InspectionCompanion
pub struct AppCompatButton_InspectionCompanion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AppCompatButton_InspectionCompanion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AppCompatButton_InspectionCompanion with from_jobject(obj) {
  AppCompatButton_InspectionCompanion(obj)
}

pub impl @JniRuntime.JavaObject for AppCompatButton_InspectionCompanion with static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatButton$InspectionCompanion")
}

pub impl Eq for AppCompatButton_InspectionCompanion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AppCompatButton_InspectionCompanion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AppCompatButton_InspectionCompanion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AppCompatButton_InspectionCompanion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AppCompatButton_InspectionCompanion with Eq::{equal, not_equal}

pub extend AppCompatButton_InspectionCompanion with Hash::{hash_combine, hash}

pub extend AppCompatButton_InspectionCompanion with Show::{output, to_string}

pub impl @debug.Debug for AppCompatButton_InspectionCompanion with to_repr(self) {
  @debug.Repr::opaque_("AppCompatButton_InspectionCompanion", @debug.Repr::literal(self.0.to_string()))
}

pub extend AppCompatButton_InspectionCompanion with @debug.Debug::{to_repr}

pub(open) trait IsAppCompatButton_InspectionCompanion {
  as_app_compat_button_inspection_companion(Self) -> AppCompatButton_InspectionCompanion
}

pub impl IsAppCompatButton_InspectionCompanion for AppCompatButton_InspectionCompanion with as_app_compat_button_inspection_companion(self) {
  self
}

pub extend AppCompatButton_InspectionCompanion with IsAppCompatButton_InspectionCompanion::{as_app_compat_button_inspection_companion}

pub impl @AndroidViewInspector.IsInspectionCompanion for AppCompatButton_InspectionCompanion with as_inspection_companion(self) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

pub extend AppCompatButton_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{as_inspection_companion}

pub impl @JavaLang.IsObject for AppCompatButton_InspectionCompanion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AppCompatButton_InspectionCompanion with @JavaLang.IsObject::{as_object}

let m_app_compat_button_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/AppCompatButton$InspectionCompanion", b"mapProperties", b"(Landroid/view/inspector/PropertyMapper;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatButton.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] AppCompatButton_InspectionCompanion::map_properties(self : AppCompatButton_InspectionCompanion, property_mapper : T) -> Unit {
  m_app_compat_button_inspection_companion__map_properties.invoke_void_obj(self.0, property_mapper.as_property_mapper().as_jobject())
}

let m_app_compat_button_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/AppCompatButton$InspectionCompanion", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatButton.InspectionCompanion#InspectionCompanion()>
pub fn AppCompatButton_InspectionCompanion::new() -> AppCompatButton_InspectionCompanion {
  let made = m_app_compat_button_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatButton_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatButton_InspectionCompanion::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_app_compat_button_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/AppCompatButton$InspectionCompanion", b"readProperties", b"(Landroidx/appcompat/widget/AppCompatButton;Landroid/view/inspector/PropertyReader;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatButton.InspectionCompanion#readProperties(androidx.appcompat.widget.AppCompatButton,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsAppCompatButton, T1 : @AndroidViewInspector.IsPropertyReader] AppCompatButton_InspectionCompanion::read_properties(self : AppCompatButton_InspectionCompanion, app_compat_button : T0, property_reader : T1) -> Unit {
  let args = m_app_compat_button_inspection_companion__read_properties.borrow_args(2)
  let held0 = app_compat_button.as_app_compat_button().as_jobject()
  args.set_obj(0, held0)
  let held1 = property_reader.as_property_reader().as_jobject()
  args.set_obj(1, held1)
  m_app_compat_button_inspection_companion__read_properties.invoke_void(self.0, args)
  m_app_compat_button_inspection_companion__read_properties.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] AppCompatButton_InspectionCompanion::cast(obj : T) -> AppCompatButton_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}

