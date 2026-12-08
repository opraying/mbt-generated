///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TypeKt>
/// java: androidx.wear.watchface.complications.data.TypeKt
pub struct TypeKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeKt with fn from_jobject(obj) {
  TypeKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TypeKt")
}

///|
pub impl Eq for TypeKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeKt with Eq::{equal, not_equal}

///|
pub extend TypeKt with Hash::{hash_combine, hash}

///|
pub extend TypeKt with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeKt with fn to_repr(self) {
  @debug.Repr::opaque_("TypeKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TypeKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeKt {
  fn as_type_kt(Self) -> TypeKt
}

///|
pub impl IsTypeKt for TypeKt with fn as_type_kt(self) {
  self
}

///|
pub extend TypeKt with IsTypeKt::{as_type_kt}

///|
pub impl @JavaLang.IsObject for TypeKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeKt with @JavaLang.IsObject::{as_object}

///|
let m_type_kt__to_api_complication_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TypeKt", b"toApiComplicationTypes",
  b"([I)[Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TypeKt#toApiComplicationTypes(int[])>
pub fn TypeKt::to_api_complication_types(
  receiver : @JniRuntime.JIntArray,
) -> @JniRuntime.JObjectArray[ComplicationType] {
  let value = m_type_kt__to_api_complication_types.invoke_static_obj_obj(
    receiver.as_jobject(),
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
let m_type_kt__to_wire_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TypeKt", b"toWireTypes", b"(Ljava/util/Collection;)[I",
  true,
)

///|
/// signature: (Ljava/util/Collection<+Landroidx/wear/watchface/complications/data/ComplicationType;>;)[I
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TypeKt#toWireTypes(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] TypeKt::to_wire_types(
  receiver : T,
) -> @JniRuntime.JIntArray {
  let value = m_type_kt__to_wire_types.invoke_static_obj_obj(
    receiver.as_collection().as_jobject(),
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
pub fn[T : @JniRuntime.JavaObject] TypeKt::cast(obj : T) -> TypeKt? {
  @JniRuntime.cast(obj.as_jobject())
}
