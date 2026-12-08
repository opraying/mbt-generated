///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data>
/// java: androidx.work.Data
pub struct Data(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Data with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Data with fn from_jobject(obj) {
  Data(obj)
}

///|
pub impl @JniRuntime.JavaObject for Data with fn static_class_name() {
  Some(b"androidx/work/Data")
}

///|
pub impl Eq for Data with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Data with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Data with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Data with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Data with Eq::{equal, not_equal}

///|
pub extend Data with Hash::{hash_combine, hash}

///|
pub extend Data with Show::{output, to_string}

///|
pub impl @debug.Debug for Data with fn to_repr(self) {
  @debug.Repr::opaque_("Data", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Data with @debug.Debug::{to_repr}

///|
pub(open) trait IsData {
  fn as_data(Self) -> Data
}

///|
pub impl IsData for Data with fn as_data(self) {
  self
}

///|
pub extend Data with IsData::{as_data}

///|
pub impl @JavaLang.IsObject for Data with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Data with @JavaLang.IsObject::{as_object}

///|
let f_data__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Data", b"Companion", b"Landroidx/work/Data$Companion;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#Companion>
pub fn Data::get_companion() -> Data_Companion {
  match f_data__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Data_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Companion::from_jobject(obj)
  }
}

///|
let f_data__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Data", b"EMPTY", b"Landroidx/work/Data;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#EMPTY>
pub fn Data::get_empty() -> Data {
  match f_data__empty.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#MAX_DATA_BYTES>
pub const Data_MAX_DATA_BYTES : Int32 = 10240

///|
let m_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Data::equals(self : Data, other : T?) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_data__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_data__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"fromByteArray", b"([B)Landroidx/work/Data;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#fromByteArray(byte[])>
pub fn Data::from_byte_array(bytes : @JniRuntime.JByteArray) -> Data {
  let value = m_data__from_byte_array.invoke_static_obj_obj(bytes.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_data__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getBoolean", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getBoolean(java.lang.String,%20boolean)>
pub fn Data::get_boolean(
  self : Data,
  key : String,
  default_value : Bool,
) -> Bool {
  let args = m_data__get_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, default_value)
  let value = m_data__get_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_data__get_boolean.release_args()
  value
}

///|
let m_data__get_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getBooleanArray", b"(Ljava/lang/String;)[Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getBooleanArray(java.lang.String)>
pub fn Data::get_boolean_array(
  self : Data,
  key : String,
) -> @JniRuntime.JBooleanArray? {
  let args = m_data__get_boolean_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_boolean_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_boolean_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_data__get_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getByte", b"(Ljava/lang/String;B)B", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getByte(java.lang.String,%20byte)>
pub fn Data::get_byte(self : Data, key : String, default_value : Byte) -> Byte {
  let args = m_data__get_byte.borrow_args(2)
  args.set_string(0, key)
  args.set_byte(1, default_value)
  let value = m_data__get_byte.invoke_byte(self.0, args)
  args.drop_locals()
  m_data__get_byte.release_args()
  value
}

///|
let m_data__get_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getByteArray", b"(Ljava/lang/String;)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getByteArray(java.lang.String)>
pub fn Data::get_byte_array(
  self : Data,
  key : String,
) -> @JniRuntime.JByteArray? {
  let args = m_data__get_byte_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_byte_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_byte_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_data__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getDouble", b"(Ljava/lang/String;D)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getDouble(java.lang.String,%20double)>
pub fn Data::get_double(
  self : Data,
  key : String,
  default_value : Double,
) -> Double {
  let args = m_data__get_double.borrow_args(2)
  args.set_string(0, key)
  args.set_f64(1, default_value)
  let value = m_data__get_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_data__get_double.release_args()
  value
}

///|
let m_data__get_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getDoubleArray", b"(Ljava/lang/String;)[D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getDoubleArray(java.lang.String)>
pub fn Data::get_double_array(
  self : Data,
  key : String,
) -> @JniRuntime.JDoubleArray? {
  let args = m_data__get_double_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_double_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_double_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

///|
let m_data__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getFloat", b"(Ljava/lang/String;F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getFloat(java.lang.String,%20float)>
pub fn Data::get_float(
  self : Data,
  key : String,
  default_value : Float,
) -> Float {
  let args = m_data__get_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, default_value)
  let value = m_data__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_data__get_float.release_args()
  value
}

///|
let m_data__get_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getFloatArray", b"(Ljava/lang/String;)[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getFloatArray(java.lang.String)>
pub fn Data::get_float_array(
  self : Data,
  key : String,
) -> @JniRuntime.JFloatArray? {
  let args = m_data__get_float_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_float_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_float_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_data__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getInt", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getInt(java.lang.String,%20int)>
pub fn Data::get_int(self : Data, key : String, default_value : Int32) -> Int32 {
  let args = m_data__get_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, default_value)
  let value = m_data__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_data__get_int.release_args()
  value
}

///|
let m_data__get_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getIntArray", b"(Ljava/lang/String;)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getIntArray(java.lang.String)>
pub fn Data::get_int_array(self : Data, key : String) -> @JniRuntime.JIntArray? {
  let args = m_data__get_int_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_int_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_int_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_data__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getLong(java.lang.String,%20long)>
pub fn Data::get_long(
  self : Data,
  key : String,
  default_value : Int64,
) -> Int64 {
  let args = m_data__get_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, default_value)
  let value = m_data__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_data__get_long.release_args()
  value
}

///|
let m_data__get_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getLongArray", b"(Ljava/lang/String;)[J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getLongArray(java.lang.String)>
pub fn Data::get_long_array(
  self : Data,
  key : String,
) -> @JniRuntime.JLongArray? {
  let args = m_data__get_long_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_long_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_long_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_data__get_nullable_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getNullableStringArray", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getNullableStringArray(java.lang.String)>
pub fn Data::get_nullable_string_array(
  self : Data,
  key : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_data__get_nullable_string_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_nullable_string_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_nullable_string_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_data__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getString(java.lang.String)>
pub fn Data::get_string(self : Data, key : String) -> String? {
  let args = m_data__get_string.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_data__get_string.release_args()
  value
}

///|
let m_data__get_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getStringArray", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getStringArray(java.lang.String)>
pub fn Data::get_string_array(
  self : Data,
  key : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_data__get_string_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_data__get_string_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data__get_string_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_data__has_key_with_value_of_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"hasKeyWithValueOfType", b"(Ljava/lang/String;Ljava/lang/Class;)Z",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/work/Data#hasKeyWithValueOfType(java.lang.String,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Data::has_key_with_value_of_type(
  self : Data,
  key : String,
  klass : W,
) -> Bool {
  let args = m_data__has_key_with_value_of_type.borrow_args(2)
  args.set_string(0, key)
  let held1 = klass.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_data__has_key_with_value_of_type.invoke_bool(self.0, args)
  args.drop_locals()
  m_data__has_key_with_value_of_type.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#hashCode()>
pub fn Data::hash_code(self : Data) -> Int32 {
  let value = m_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_data__key_value_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"getKeyValueMap", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Data#getKeyValueMap()>
pub fn Data::key_value_map(
  self : Data,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Object] {
  let value = m_data__key_value_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"<init>", b"(Landroidx/work/Data;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#Data(androidx.work.Data)>
pub fn[T : IsData] Data::new(other : T) -> Data {
  let made = m_data__new.invoke_new_obj(other.as_data().as_jobject())
  match made {
    Some(obj) => Data::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;*>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/Data#Data(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] Data::new_map(values : T) -> Data {
  let made = m_data__new_map.invoke_new_obj(values.as_map().as_jobject())
  match made {
    Some(obj) => Data::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#size()>
pub fn Data::size(self : Data) -> Int32 {
  let value = m_data__size.invoke_i32_0(self.0)
  value
}

///|
let m_data__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"toByteArray", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#toByteArray()>
pub fn Data::to_byte_array(self : Data) -> @JniRuntime.JByteArray {
  let value = m_data__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_data__to_byte_array_internal_v0 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"toByteArrayInternalV0", b"(Landroidx/work/Data;)[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#toByteArrayInternalV0(androidx.work.Data)>
pub fn[T : IsData] Data::to_byte_array_internal_v0(
  data : T,
) -> @JniRuntime.JByteArray {
  let value = m_data__to_byte_array_internal_v0.invoke_static_obj_obj(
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
let m_data__to_byte_array_internal_v1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"toByteArrayInternalV1", b"(Landroidx/work/Data;)[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#toByteArrayInternalV1(androidx.work.Data)>
pub fn[T : IsData] Data::to_byte_array_internal_v1(
  data : T,
) -> @JniRuntime.JByteArray {
  let value = m_data__to_byte_array_internal_v1.invoke_static_obj_obj(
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
let m_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data#toString()>
pub fn Data::to_string_(self : Data) -> String {
  let value = m_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Data::cast(obj : T) -> Data? {
  @JniRuntime.cast(obj.as_jobject())
}
