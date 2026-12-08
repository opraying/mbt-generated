///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType.Companion>
/// java: androidx.wear.watchface.complications.data.ComplicationType$Companion
pub struct ComplicationType_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationType_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationType_Companion with fn from_jobject(
  obj,
) {
  ComplicationType_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationType_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationType$Companion")
}

///|
pub impl Eq for ComplicationType_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationType_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationType_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationType_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationType_Companion with Eq::{equal, not_equal}

///|
pub extend ComplicationType_Companion with Hash::{hash_combine, hash}

///|
pub extend ComplicationType_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationType_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationType_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationType_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationType_Companion {
  fn as_complication_type_companion(Self) -> ComplicationType_Companion
}

///|
pub impl IsComplicationType_Companion for ComplicationType_Companion with fn as_complication_type_companion(
  self,
) {
  self
}

///|
pub extend ComplicationType_Companion with IsComplicationType_Companion::{
  as_complication_type_companion,
}

///|
pub impl @JavaLang.IsObject for ComplicationType_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationType_Companion with @JavaLang.IsObject::{as_object}

///|
let m_complication_type_companion__from_wire_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType$Companion", b"fromWireType",
  b"(I)Landroidx/wear/watchface/complications/data/ComplicationType;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType.Companion#fromWireType(int)>
pub fn ComplicationType_Companion::from_wire_type(
  self : ComplicationType_Companion,
  wire_type : Int32,
) -> ComplicationType {
  let value = m_complication_type_companion__from_wire_type.invoke_obj_i32(
    self.0,
    wire_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_complication_type_companion__from_wire_type_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType$Companion", b"fromWireTypeList",
  b"([I)Ljava/util/List;", false,
)

///|
/// signature: ([I)Ljava/util/List<Landroidx/wear/watchface/complications/data/ComplicationType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType.Companion#fromWireTypeList(int[])>
pub fn ComplicationType_Companion::from_wire_type_list(
  self : ComplicationType_Companion,
  types : @JniRuntime.JIntArray,
) -> @JavaUtil.List[ComplicationType] {
  let value = m_complication_type_companion__from_wire_type_list.invoke_obj_obj(
    self.0,
    types.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_complication_type_companion__from_wire_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType$Companion", b"fromWireTypes",
  b"([I)[Landroidx/wear/watchface/complications/data/ComplicationType;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType.Companion#fromWireTypes(int[])>
pub fn ComplicationType_Companion::from_wire_types(
  self : ComplicationType_Companion,
  types : @JniRuntime.JIntArray,
) -> @JniRuntime.JObjectArray[ComplicationType] {
  let value = m_complication_type_companion__from_wire_types.invoke_obj_obj(
    self.0,
    types.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_complication_type_companion__to_wire_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType$Companion", b"toWireTypes",
  b"(Ljava/util/Collection;)[I", false,
)

///|
/// signature: (Ljava/util/Collection<+Landroidx/wear/watchface/complications/data/ComplicationType;>;)[I
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType.Companion#toWireTypes(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] ComplicationType_Companion::to_wire_types(
  self : ComplicationType_Companion,
  types : T,
) -> @JniRuntime.JIntArray {
  let value = m_complication_type_companion__to_wire_types.invoke_obj_obj(
    self.0,
    types.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationType_Companion::cast(
  obj : T,
) -> ComplicationType_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
