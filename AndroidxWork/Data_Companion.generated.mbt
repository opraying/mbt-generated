///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Companion>
/// java: androidx.work.Data$Companion
pub struct Data_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Data_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Data_Companion with fn from_jobject(obj) {
  Data_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Data_Companion with fn static_class_name() {
  Some(b"androidx/work/Data$Companion")
}

///|
pub impl Eq for Data_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Data_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Data_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Data_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Data_Companion with Eq::{equal, not_equal}

///|
pub extend Data_Companion with Hash::{hash_combine, hash}

///|
pub extend Data_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Data_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Data_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Data_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsData_Companion {
  fn as_data_companion(Self) -> Data_Companion
}

///|
pub impl IsData_Companion for Data_Companion with fn as_data_companion(self) {
  self
}

///|
pub extend Data_Companion with IsData_Companion::{as_data_companion}

///|
pub impl @JavaLang.IsObject for Data_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Data_Companion with @JavaLang.IsObject::{as_object}

///|
let m_data_companion__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Companion", b"fromByteArray", b"([B)Landroidx/work/Data;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Companion#fromByteArray(byte[])>
pub fn Data_Companion::from_byte_array(
  self : Data_Companion,
  bytes : @JniRuntime.JByteArray,
) -> Data {
  let value = m_data_companion__from_byte_array.invoke_obj_obj(
    self.0,
    bytes.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_data_companion__to_byte_array_internal_v0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Companion", b"toByteArrayInternalV0", b"(Landroidx/work/Data;)[B",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Companion#toByteArrayInternalV0(androidx.work.Data)>
pub fn[T : IsData] Data_Companion::to_byte_array_internal_v0(
  self : Data_Companion,
  data : T,
) -> @JniRuntime.JByteArray {
  let value = m_data_companion__to_byte_array_internal_v0.invoke_obj_obj(
    self.0,
    data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_data_companion__to_byte_array_internal_v1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Companion", b"toByteArrayInternalV1", b"(Landroidx/work/Data;)[B",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Companion#toByteArrayInternalV1(androidx.work.Data)>
pub fn[T : IsData] Data_Companion::to_byte_array_internal_v1(
  self : Data_Companion,
  data : T,
) -> @JniRuntime.JByteArray {
  let value = m_data_companion__to_byte_array_internal_v1.invoke_obj_obj(
    self.0,
    data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Data_Companion::cast(
  obj : T,
) -> Data_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
