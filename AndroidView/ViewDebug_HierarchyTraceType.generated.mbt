///|
/// signature: Ljava/lang/Enum<Landroid/view/ViewDebug$HierarchyTraceType;>;
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType>
/// java: android.view.ViewDebug$HierarchyTraceType
pub struct ViewDebug_HierarchyTraceType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_HierarchyTraceType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_HierarchyTraceType with fn from_jobject(
  obj,
) {
  ViewDebug_HierarchyTraceType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_HierarchyTraceType with fn static_class_name() {
  Some(b"android/view/ViewDebug$HierarchyTraceType")
}

///|
pub impl Eq for ViewDebug_HierarchyTraceType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_HierarchyTraceType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_HierarchyTraceType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_HierarchyTraceType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_HierarchyTraceType with Eq::{equal, not_equal}

///|
pub extend ViewDebug_HierarchyTraceType with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_HierarchyTraceType with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_HierarchyTraceType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_HierarchyTraceType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_HierarchyTraceType with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_HierarchyTraceType {
  fn as_view_debug_hierarchy_trace_type(Self) -> ViewDebug_HierarchyTraceType
}

///|
pub impl IsViewDebug_HierarchyTraceType for ViewDebug_HierarchyTraceType with fn as_view_debug_hierarchy_trace_type(
  self,
) {
  self
}

///|
pub extend ViewDebug_HierarchyTraceType with IsViewDebug_HierarchyTraceType::{
  as_view_debug_hierarchy_trace_type,
}

///|
pub impl @JavaIo.IsSerializable for ViewDebug_HierarchyTraceType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ViewDebug_HierarchyTraceType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ViewDebug_HierarchyTraceType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ViewDebug_HierarchyTraceType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ViewDebug_HierarchyTraceType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ViewDebug_HierarchyTraceType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ViewDebug_HierarchyTraceType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_HierarchyTraceType with @JavaLang.IsObject::{as_object}

///|
let f_view_debug_hierarchy_trace_type__build_cache : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"BUILD_CACHE", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#BUILD_CACHE>
pub fn ViewDebug_HierarchyTraceType::get_build_cache() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__build_cache.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__draw : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"DRAW", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#DRAW>
pub fn ViewDebug_HierarchyTraceType::get_draw() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__draw.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__invalidate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"INVALIDATE", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#INVALIDATE>
pub fn ViewDebug_HierarchyTraceType::get_invalidate() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__invalidate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__invalidate_child : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"INVALIDATE_CHILD", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#INVALIDATE_CHILD>
pub fn ViewDebug_HierarchyTraceType::get_invalidate_child() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__invalidate_child.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__invalidate_child_in_parent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"INVALIDATE_CHILD_IN_PARENT", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#INVALIDATE_CHILD_IN_PARENT>
pub fn ViewDebug_HierarchyTraceType::get_invalidate_child_in_parent() -> ViewDebug_HierarchyTraceType {
  match
    f_view_debug_hierarchy_trace_type__invalidate_child_in_parent.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__on_layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"ON_LAYOUT", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#ON_LAYOUT>
pub fn ViewDebug_HierarchyTraceType::get_on_layout() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__on_layout.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__on_measure : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"ON_MEASURE", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#ON_MEASURE>
pub fn ViewDebug_HierarchyTraceType::get_on_measure() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__on_measure.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_hierarchy_trace_type__request_layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"REQUEST_LAYOUT", b"Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#REQUEST_LAYOUT>
pub fn ViewDebug_HierarchyTraceType::get_request_layout() -> ViewDebug_HierarchyTraceType {
  match f_view_debug_hierarchy_trace_type__request_layout.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_HierarchyTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_HierarchyTraceType::from_jobject(obj)
  }
}

///|
let m_view_debug_hierarchy_trace_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"valueOf", b"(Ljava/lang/String;)Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#valueOf(java.lang.String)>
pub fn ViewDebug_HierarchyTraceType::value_of(
  name : String,
) -> ViewDebug_HierarchyTraceType? {
  let args = m_view_debug_hierarchy_trace_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_view_debug_hierarchy_trace_type__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_view_debug_hierarchy_trace_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ViewDebug_HierarchyTraceType::from_jobject(obj))
  }
}

///|
let m_view_debug_hierarchy_trace_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$HierarchyTraceType", b"values", b"()[Landroid/view/ViewDebug$HierarchyTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.HierarchyTraceType#values()>
pub fn ViewDebug_HierarchyTraceType::values() -> @JniRuntime.JObjectArray[
  ViewDebug_HierarchyTraceType,
]? {
  let value = m_view_debug_hierarchy_trace_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_HierarchyTraceType::cast(
  obj : T,
) -> ViewDebug_HierarchyTraceType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ViewDebug_HierarchyTraceType::name(
  self : ViewDebug_HierarchyTraceType,
) -> String {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ViewDebug_HierarchyTraceType::ordinal(
  self : ViewDebug_HierarchyTraceType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ViewDebug_HierarchyTraceType::to_string_(
  self : ViewDebug_HierarchyTraceType,
) -> String {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewDebug_HierarchyTraceType::equals(
  self : ViewDebug_HierarchyTraceType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ViewDebug_HierarchyTraceType::hash_code(
  self : ViewDebug_HierarchyTraceType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ViewDebug_HierarchyTraceType::clone(
  self : ViewDebug_HierarchyTraceType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsViewDebug_HierarchyTraceType] ViewDebug_HierarchyTraceType::compare_to(
  self : ViewDebug_HierarchyTraceType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_view_debug_hierarchy_trace_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ViewDebug_HierarchyTraceType::declaring_class(
  self : ViewDebug_HierarchyTraceType,
) -> @JavaLang.Class[ViewDebug_HierarchyTraceType] {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ViewDebug_HierarchyTraceType::finalize(
  self : ViewDebug_HierarchyTraceType,
) -> Unit {
  let super_ : @JavaLang.Enum[ViewDebug_HierarchyTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
