///|
/// signature: Ljava/lang/Object;Landroid/view/inspector/InspectionCompanion<Landroidx/appcompat/widget/SearchView;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.InspectionCompanion>
/// java: androidx.appcompat.widget.SearchView$InspectionCompanion
pub struct SearchView_InspectionCompanion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchView_InspectionCompanion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchView_InspectionCompanion with fn from_jobject(
  obj,
) {
  SearchView_InspectionCompanion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchView_InspectionCompanion with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SearchView$InspectionCompanion")
}

///|
pub impl Eq for SearchView_InspectionCompanion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchView_InspectionCompanion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchView_InspectionCompanion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchView_InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchView_InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend SearchView_InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend SearchView_InspectionCompanion with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchView_InspectionCompanion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchView_InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchView_InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchView_InspectionCompanion {
  fn as_search_view_inspection_companion(Self) -> SearchView_InspectionCompanion
}

///|
pub impl IsSearchView_InspectionCompanion for SearchView_InspectionCompanion with fn as_search_view_inspection_companion(
  self,
) {
  self
}

///|
pub extend SearchView_InspectionCompanion with IsSearchView_InspectionCompanion::{
  as_search_view_inspection_companion,
}

///|
pub impl @AndroidViewInspector.IsInspectionCompanion for SearchView_InspectionCompanion with fn as_inspection_companion(
  self,
) {
  @AndroidViewInspector.InspectionCompanion::from_jobject(self.0)
}

///|
pub extend SearchView_InspectionCompanion with @AndroidViewInspector.IsInspectionCompanion::{
  as_inspection_companion,
}

///|
pub impl @JavaLang.IsObject for SearchView_InspectionCompanion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchView_InspectionCompanion with @JavaLang.IsObject::{as_object}

///|
let m_search_view_inspection_companion__map_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$InspectionCompanion", b"mapProperties",
  b"(Landroid/view/inspector/PropertyMapper;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.InspectionCompanion#mapProperties(android.view.inspector.PropertyMapper)>
pub fn[T : @AndroidViewInspector.IsPropertyMapper] SearchView_InspectionCompanion::map_properties(
  self : SearchView_InspectionCompanion,
  property_mapper : T,
) -> Unit {
  m_search_view_inspection_companion__map_properties.invoke_void_obj(
    self.0,
    property_mapper.as_property_mapper().as_jobject(),
  )
}

///|
let m_search_view_inspection_companion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$InspectionCompanion", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.InspectionCompanion#InspectionCompanion()>
pub fn SearchView_InspectionCompanion::new() -> SearchView_InspectionCompanion {
  let made = m_search_view_inspection_companion__new.invoke_new_0()
  match made {
    Some(obj) => SearchView_InspectionCompanion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchView_InspectionCompanion::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_view_inspection_companion__read_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$InspectionCompanion", b"readProperties",
  b"(Landroidx/appcompat/widget/SearchView;Landroid/view/inspector/PropertyReader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.InspectionCompanion#readProperties(androidx.appcompat.widget.SearchView,%20android.view.inspector.PropertyReader)>
pub fn[T0 : IsSearchView, T1 : @AndroidViewInspector.IsPropertyReader] SearchView_InspectionCompanion::read_properties(
  self : SearchView_InspectionCompanion,
  search_view : T0,
  property_reader : T1,
) -> Unit {
  m_search_view_inspection_companion__read_properties.invoke_void_obj_obj(
    self.0,
    search_view.as_search_view().as_jobject(),
    property_reader.as_property_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchView_InspectionCompanion::cast(
  obj : T,
) -> SearchView_InspectionCompanion? {
  @JniRuntime.cast(obj.as_jobject())
}
