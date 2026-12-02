/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/Toolbar;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.InspectionCompanion>
/// java: androidx.appcompat.widget.Toolbar$InspectionCompanion
pub struct Toolbar_InspectionCompanion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Toolbar_InspectionCompanion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Toolbar_InspectionCompanion with from_jobject(obj) {
  Toolbar_InspectionCompanion(obj)
}

pub impl @JniRuntime.JavaObject for Toolbar_InspectionCompanion with static_class_name() {
  Some(b"androidx/appcompat/widget/Toolbar$InspectionCompanion")
}

pub impl Eq for Toolbar_InspectionCompanion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Toolbar_InspectionCompanion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Toolbar_InspectionCompanion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Toolbar_InspectionCompanion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Toolbar_InspectionCompanion with Eq::{equal, not_equal}

pub extend Toolbar_InspectionCompanion with Hash::{hash_combine, hash}

pub extend Toolbar_InspectionCompanion with Show::{output, to_string}

pub impl @debug.Debug for Toolbar_InspectionCompanion with to_repr(self) {
  @debug.Repr::opaque_("Toolbar_InspectionCompanion", @debug.Repr::literal(self.0.to_string()))
}

pub extend Toolbar_InspectionCompanion with @debug.Debug::{to_repr}

pub(open) trait IsToolbar_InspectionCompanion {
  as_toolbar_inspection_companion(Self) -> Toolbar_InspectionCompanion
}

pub impl IsToolbar_InspectionCompanion for Toolbar_InspectionCompanion with as_toolbar_inspection_companion(self) {
  self
}

pub extend Toolbar_InspectionCompanion with IsToolbar_InspectionCompanion::{as_toolbar_inspection_companion}

pub impl @AndroidViewInspector.IsInspectionCompanion for Toolbar_InspectionCompanion with as_inspection_companion(self) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

pub extend Toolbar_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{as_inspection_companion}

pub impl @JavaLang.IsObject for Toolbar_InspectionCompanion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Toolbar_InspectionCompanion with @JavaLang.IsObject::{as_object}

let m_toolbar_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/Toolbar$InspectionCompanion", b"mapProperties", b"(Landroid/view/inspector/PropertyMapper;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] Toolbar_InspectionCompanion::map_properties(self : Toolbar_InspectionCompanion, property_mapper : T) -> Unit {
  m_toolbar_inspection_companion__map_properties.invoke_void_obj(self.0, property_mapper.as_property_mapper().as_jobject())
}

let m_toolbar_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/Toolbar$InspectionCompanion", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.InspectionCompanion#InspectionCompanion()>
pub fn Toolbar_InspectionCompanion::new() -> Toolbar_InspectionCompanion {
  let made = m_toolbar_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => Toolbar_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_InspectionCompanion::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_toolbar_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/Toolbar$InspectionCompanion", b"readProperties", b"(Landroidx/appcompat/widget/Toolbar;Landroid/view/inspector/PropertyReader;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.InspectionCompanion#readProperties(androidx.appcompat.widget.Toolbar,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsToolbar, T1 : @AndroidViewInspector.IsPropertyReader] Toolbar_InspectionCompanion::read_properties(self : Toolbar_InspectionCompanion, toolbar : T0, property_reader : T1) -> Unit {
  let args = m_toolbar_inspection_companion__read_properties.borrow_args(2)
  let held0 = toolbar.as_toolbar().as_jobject()
  args.set_obj(0, held0)
  let held1 = property_reader.as_property_reader().as_jobject()
  args.set_obj(1, held1)
  m_toolbar_inspection_companion__read_properties.invoke_void(self.0, args)
  m_toolbar_inspection_companion__read_properties.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Toolbar_InspectionCompanion::cast(obj : T) -> Toolbar_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}

