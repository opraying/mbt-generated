///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty>
/// java: android.view.ViewDebug$ExportedProperty
pub struct ViewDebug_ExportedProperty(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_ExportedProperty with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_ExportedProperty with fn from_jobject(
  obj,
) {
  ViewDebug_ExportedProperty(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_ExportedProperty with fn static_class_name() {
  Some(b"android/view/ViewDebug$ExportedProperty")
}

///|
pub impl Eq for ViewDebug_ExportedProperty with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_ExportedProperty with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_ExportedProperty with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_ExportedProperty with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_ExportedProperty with Eq::{equal, not_equal}

///|
pub extend ViewDebug_ExportedProperty with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_ExportedProperty with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_ExportedProperty with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_ExportedProperty",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_ExportedProperty with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_ExportedProperty {
  fn as_view_debug_exported_property(Self) -> ViewDebug_ExportedProperty
}

///|
pub impl IsViewDebug_ExportedProperty for ViewDebug_ExportedProperty with fn as_view_debug_exported_property(
  self,
) {
  self
}

///|
pub extend ViewDebug_ExportedProperty with IsViewDebug_ExportedProperty::{
  as_view_debug_exported_property,
}

///|
pub impl @JavaLang.IsObject for ViewDebug_ExportedProperty with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_ExportedProperty with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewDebug_ExportedProperty with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewDebug_ExportedProperty with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_view_debug_exported_property__category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"category", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#category()>
pub fn ViewDebug_ExportedProperty::category(
  self : ViewDebug_ExportedProperty,
) -> String? {
  let value = m_view_debug_exported_property__category.invoke_string_0(self.0)
  value
}

///|
let m_view_debug_exported_property__deep_export : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"deepExport", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#deepExport()>
pub fn ViewDebug_ExportedProperty::deep_export(
  self : ViewDebug_ExportedProperty,
) -> Bool {
  let value = m_view_debug_exported_property__deep_export.invoke_bool_0(self.0)
  value
}

///|
let m_view_debug_exported_property__flag_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"flagMapping", b"()[Landroid/view/ViewDebug$FlagToString;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#flagMapping()>
pub fn ViewDebug_ExportedProperty::flag_mapping(
  self : ViewDebug_ExportedProperty,
) -> @JniRuntime.JObjectArray[ViewDebug_FlagToString]? {
  let value = m_view_debug_exported_property__flag_mapping.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_view_debug_exported_property__format_to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"formatToHexString", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#formatToHexString()>
pub fn ViewDebug_ExportedProperty::format_to_hex_string(
  self : ViewDebug_ExportedProperty,
) -> Bool {
  let value = m_view_debug_exported_property__format_to_hex_string.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_debug_exported_property__has_adjacent_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"hasAdjacentMapping", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#hasAdjacentMapping()>
pub fn ViewDebug_ExportedProperty::has_adjacent_mapping(
  self : ViewDebug_ExportedProperty,
) -> Bool {
  let value = m_view_debug_exported_property__has_adjacent_mapping.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_debug_exported_property__index_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"indexMapping", b"()[Landroid/view/ViewDebug$IntToString;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#indexMapping()>
pub fn ViewDebug_ExportedProperty::index_mapping(
  self : ViewDebug_ExportedProperty,
) -> @JniRuntime.JObjectArray[ViewDebug_IntToString]? {
  let value = m_view_debug_exported_property__index_mapping.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_view_debug_exported_property__mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"mapping", b"()[Landroid/view/ViewDebug$IntToString;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#mapping()>
pub fn ViewDebug_ExportedProperty::mapping(
  self : ViewDebug_ExportedProperty,
) -> @JniRuntime.JObjectArray[ViewDebug_IntToString]? {
  let value = m_view_debug_exported_property__mapping.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_view_debug_exported_property__prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"prefix", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#prefix()>
pub fn ViewDebug_ExportedProperty::prefix(
  self : ViewDebug_ExportedProperty,
) -> String? {
  let value = m_view_debug_exported_property__prefix.invoke_string_0(self.0)
  value
}

///|
let m_view_debug_exported_property__resolve_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$ExportedProperty", b"resolveId", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.ExportedProperty#resolveId()>
pub fn ViewDebug_ExportedProperty::resolve_id(
  self : ViewDebug_ExportedProperty,
) -> Bool {
  let value = m_view_debug_exported_property__resolve_id.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_ExportedProperty::cast(
  obj : T,
) -> ViewDebug_ExportedProperty? {
  @JniRuntime.cast(obj.as_jobject())
}
