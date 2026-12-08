///|
/// signature: Ljava/lang/Enum<Landroid/view/ViewDebug$RecyclerTraceType;>;
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType>
/// java: android.view.ViewDebug$RecyclerTraceType
pub struct ViewDebug_RecyclerTraceType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug_RecyclerTraceType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_RecyclerTraceType with fn from_jobject(
  obj,
) {
  ViewDebug_RecyclerTraceType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug_RecyclerTraceType with fn static_class_name() {
  Some(b"android/view/ViewDebug$RecyclerTraceType")
}

///|
pub impl Eq for ViewDebug_RecyclerTraceType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug_RecyclerTraceType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug_RecyclerTraceType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug_RecyclerTraceType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug_RecyclerTraceType with Eq::{equal, not_equal}

///|
pub extend ViewDebug_RecyclerTraceType with Hash::{hash_combine, hash}

///|
pub extend ViewDebug_RecyclerTraceType with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug_RecyclerTraceType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewDebug_RecyclerTraceType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewDebug_RecyclerTraceType with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug_RecyclerTraceType {
  fn as_view_debug_recycler_trace_type(Self) -> ViewDebug_RecyclerTraceType
}

///|
pub impl IsViewDebug_RecyclerTraceType for ViewDebug_RecyclerTraceType with fn as_view_debug_recycler_trace_type(
  self,
) {
  self
}

///|
pub extend ViewDebug_RecyclerTraceType with IsViewDebug_RecyclerTraceType::{
  as_view_debug_recycler_trace_type,
}

///|
pub impl @JavaIo.IsSerializable for ViewDebug_RecyclerTraceType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ViewDebug_RecyclerTraceType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ViewDebug_RecyclerTraceType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ViewDebug_RecyclerTraceType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ViewDebug_RecyclerTraceType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ViewDebug_RecyclerTraceType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ViewDebug_RecyclerTraceType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug_RecyclerTraceType with @JavaLang.IsObject::{as_object}

///|
let f_view_debug_recycler_trace_type__bind_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"BIND_VIEW", b"Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#BIND_VIEW>
pub fn ViewDebug_RecyclerTraceType::get_bind_view() -> ViewDebug_RecyclerTraceType {
  match f_view_debug_recycler_trace_type__bind_view.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_recycler_trace_type__move_from_active_to_scrap_heap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"MOVE_FROM_ACTIVE_TO_SCRAP_HEAP",
  b"Landroid/view/ViewDebug$RecyclerTraceType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#MOVE_FROM_ACTIVE_TO_SCRAP_HEAP>
pub fn ViewDebug_RecyclerTraceType::get_move_from_active_to_scrap_heap() -> ViewDebug_RecyclerTraceType {
  match
    f_view_debug_recycler_trace_type__move_from_active_to_scrap_heap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_recycler_trace_type__move_to_scrap_heap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"MOVE_TO_SCRAP_HEAP", b"Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#MOVE_TO_SCRAP_HEAP>
pub fn ViewDebug_RecyclerTraceType::get_move_to_scrap_heap() -> ViewDebug_RecyclerTraceType {
  match f_view_debug_recycler_trace_type__move_to_scrap_heap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_recycler_trace_type__new_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"NEW_VIEW", b"Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#NEW_VIEW>
pub fn ViewDebug_RecyclerTraceType::get_new_view() -> ViewDebug_RecyclerTraceType {
  match f_view_debug_recycler_trace_type__new_view.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_recycler_trace_type__recycle_from_active_heap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"RECYCLE_FROM_ACTIVE_HEAP", b"Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#RECYCLE_FROM_ACTIVE_HEAP>
pub fn ViewDebug_RecyclerTraceType::get_recycle_from_active_heap() -> ViewDebug_RecyclerTraceType {
  match
    f_view_debug_recycler_trace_type__recycle_from_active_heap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let f_view_debug_recycler_trace_type__recycle_from_scrap_heap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"RECYCLE_FROM_SCRAP_HEAP", b"Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#RECYCLE_FROM_SCRAP_HEAP>
pub fn ViewDebug_RecyclerTraceType::get_recycle_from_scrap_heap() -> ViewDebug_RecyclerTraceType {
  match
    f_view_debug_recycler_trace_type__recycle_from_scrap_heap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ViewDebug_RecyclerTraceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewDebug_RecyclerTraceType::from_jobject(obj)
  }
}

///|
let m_view_debug_recycler_trace_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"valueOf", b"(Ljava/lang/String;)Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#valueOf(java.lang.String)>
pub fn ViewDebug_RecyclerTraceType::value_of(
  name : String,
) -> ViewDebug_RecyclerTraceType? {
  let args = m_view_debug_recycler_trace_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_view_debug_recycler_trace_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_view_debug_recycler_trace_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ViewDebug_RecyclerTraceType::from_jobject(obj))
  }
}

///|
let m_view_debug_recycler_trace_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug$RecyclerTraceType", b"values", b"()[Landroid/view/ViewDebug$RecyclerTraceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug.RecyclerTraceType#values()>
pub fn ViewDebug_RecyclerTraceType::values() -> @JniRuntime.JObjectArray[
  ViewDebug_RecyclerTraceType,
]? {
  let value = m_view_debug_recycler_trace_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug_RecyclerTraceType::cast(
  obj : T,
) -> ViewDebug_RecyclerTraceType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ViewDebug_RecyclerTraceType::name(
  self : ViewDebug_RecyclerTraceType,
) -> String {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ViewDebug_RecyclerTraceType::ordinal(
  self : ViewDebug_RecyclerTraceType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ViewDebug_RecyclerTraceType::to_string_(
  self : ViewDebug_RecyclerTraceType,
) -> String {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewDebug_RecyclerTraceType::equals(
  self : ViewDebug_RecyclerTraceType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ViewDebug_RecyclerTraceType::hash_code(
  self : ViewDebug_RecyclerTraceType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ViewDebug_RecyclerTraceType::clone(
  self : ViewDebug_RecyclerTraceType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsViewDebug_RecyclerTraceType] ViewDebug_RecyclerTraceType::compare_to(
  self : ViewDebug_RecyclerTraceType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_view_debug_recycler_trace_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ViewDebug_RecyclerTraceType::declaring_class(
  self : ViewDebug_RecyclerTraceType,
) -> @JavaLang.Class[ViewDebug_RecyclerTraceType] {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ViewDebug_RecyclerTraceType::finalize(
  self : ViewDebug_RecyclerTraceType,
) -> Unit {
  let super_ : @JavaLang.Enum[ViewDebug_RecyclerTraceType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
