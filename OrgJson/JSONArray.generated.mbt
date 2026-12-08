///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray>
/// java: org.json.JSONArray
pub struct JSONArray(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JSONArray with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JSONArray with fn from_jobject(obj) {
  JSONArray(obj)
}

///|
pub impl @JniRuntime.JavaObject for JSONArray with fn static_class_name() {
  Some(b"org/json/JSONArray")
}

///|
pub impl Eq for JSONArray with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JSONArray with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JSONArray with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JSONArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JSONArray with Eq::{equal, not_equal}

///|
pub extend JSONArray with Hash::{hash_combine, hash}

///|
pub extend JSONArray with Show::{output, to_string}

///|
pub impl @debug.Debug for JSONArray with fn to_repr(self) {
  @debug.Repr::opaque_("JSONArray", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JSONArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsJSONArray {
  fn as_json_array(Self) -> JSONArray
}

///|
pub impl IsJSONArray for JSONArray with fn as_json_array(self) {
  self
}

///|
pub extend JSONArray with IsJSONArray::{as_json_array}

///|
pub impl @JavaLang.IsObject for JSONArray with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JSONArray with @JavaLang.IsObject::{as_object}

///|
let m_json_array__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONArray::equals(
  self : JSONArray,
  o : T,
) -> Bool {
  let value = m_json_array__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_json_array__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#get(int)>
pub fn JSONArray::get(
  self : JSONArray,
  index : Int32,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_json_array__get.invoke_obj_i32(self.0, index)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_array__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getBoolean", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getBoolean(int)>
pub fn JSONArray::get_boolean(
  self : JSONArray,
  index : Int32,
) -> Bool raise @JniRuntime.JniError {
  let value = m_json_array__get_boolean.invoke_bool_i32(self.0, index)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getDouble(int)>
pub fn JSONArray::get_double(
  self : JSONArray,
  index : Int32,
) -> Double raise @JniRuntime.JniError {
  let value = m_json_array__get_double.invoke_f64_i32(self.0, index)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getInt(int)>
pub fn JSONArray::get_int(
  self : JSONArray,
  index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_json_array__get_int.invoke_i32_i32(self.0, index)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__get_json_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getJSONArray", b"(I)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getJSONArray(int)>
pub fn JSONArray::get_json_array(
  self : JSONArray,
  index : Int32,
) -> JSONArray? raise @JniRuntime.JniError {
  let value = m_json_array__get_json_array.invoke_obj_i32(self.0, index)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__get_json_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getJSONObject", b"(I)Lorg/json/JSONObject;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getJSONObject(int)>
pub fn JSONArray::get_json_object(
  self : JSONArray,
  index : Int32,
) -> JSONObject? raise @JniRuntime.JniError {
  let value = m_json_array__get_json_object.invoke_obj_i32(self.0, index)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONObject::from_jobject(obj))
  }
}

///|
let m_json_array__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getLong(int)>
pub fn JSONArray::get_long(
  self : JSONArray,
  index : Int32,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_json_array__get_long.invoke_i64_i32(self.0, index)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#getString(int)>
pub fn JSONArray::get_string(
  self : JSONArray,
  index : Int32,
) -> String? raise @JniRuntime.JniError {
  let value = m_json_array__get_string.invoke_string_i32(self.0, index)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#hashCode()>
pub fn JSONArray::hash_code(self : JSONArray) -> Int32 {
  let value = m_json_array__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_json_array__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"isNull", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#isNull(int)>
pub fn JSONArray::is_null(self : JSONArray, index : Int32) -> Bool {
  let value = m_json_array__is_null.invoke_bool_i32(self.0, index)
  value
}

///|
let m_json_array__join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"join", b"(Ljava/lang/String;)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#join(java.lang.String)>
pub fn JSONArray::join(
  self : JSONArray,
  separator : String,
) -> String? raise @JniRuntime.JniError {
  let args = m_json_array__join.borrow_args(1)
  args.set_string(0, separator)
  let value = m_json_array__join.invoke_string(self.0, args)
  args.drop_locals()
  m_json_array__join.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_array__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#length()>
pub fn JSONArray::length(self : JSONArray) -> Int32 {
  let value = m_json_array__length.invoke_i32_0(self.0)
  value
}

///|
let m_json_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#JSONArray()>
pub fn JSONArray::new() -> JSONArray {
  let made = m_json_array__new.invoke_new_0()
  match made {
    Some(obj) => JSONArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_array__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"<init>", b"(Ljava/util/Collection;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#JSONArray(java.util.Collection)>
pub fn JSONArray::new_collection(copy_from : @JniRuntime.JObject) -> JSONArray {
  let made = m_json_array__new_collection.invoke_new_obj(copy_from.as_jobject())
  match made {
    Some(obj) => JSONArray::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONArray::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_array__new_json_tokener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"<init>", b"(Lorg/json/JSONTokener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#JSONArray(org.json.JSONTokener)>
pub fn[T : IsJSONTokener] JSONArray::new_json_tokener(
  read_from : T,
) -> JSONArray raise @JniRuntime.JniError {
  let made = m_json_array__new_json_tokener.invoke_new_obj(
    read_from.as_json_tokener().as_jobject(),
  )
  match made {
    Some(obj) => JSONArray::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_array__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#JSONArray(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONArray::new_object(
  array : T,
) -> JSONArray raise @JniRuntime.JniError {
  let made = m_json_array__new_object.invoke_new_obj(
    array.as_object().as_jobject(),
  )
  match made {
    Some(obj) => JSONArray::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_array__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#JSONArray(java.lang.String)>
pub fn JSONArray::new_string(
  json : String,
) -> JSONArray raise @JniRuntime.JniError {
  let args = m_json_array__new_string.borrow_args(1)
  args.set_string(0, json)
  let made = m_json_array__new_string.invoke_new(args)
  args.drop_locals()
  m_json_array__new_string.release_args()
  match made {
    Some(obj) => JSONArray::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_array__opt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"opt", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#opt(int)>
pub fn JSONArray::opt(self : JSONArray, index : Int32) -> @JavaLang.Object? {
  let value = m_json_array__opt.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_array__opt_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optBoolean", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optBoolean(int)>
pub fn JSONArray::opt_boolean(self : JSONArray, index : Int32) -> Bool {
  let value = m_json_array__opt_boolean.invoke_bool_i32(self.0, index)
  value
}

///|
let m_json_array__opt_boolean_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optBoolean", b"(IZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optBoolean(int,%20boolean)>
pub fn JSONArray::opt_boolean_bool(
  self : JSONArray,
  index : Int32,
  fallback : Bool,
) -> Bool {
  let args = m_json_array__opt_boolean_bool.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, fallback)
  let value = m_json_array__opt_boolean_bool.invoke_bool(self.0, args)
  m_json_array__opt_boolean_bool.release_args()
  value
}

///|
let m_json_array__opt_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optDouble(int)>
pub fn JSONArray::opt_double(self : JSONArray, index : Int32) -> Double {
  let value = m_json_array__opt_double.invoke_f64_i32(self.0, index)
  value
}

///|
let m_json_array__opt_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optDouble", b"(ID)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optDouble(int,%20double)>
pub fn JSONArray::opt_double_double(
  self : JSONArray,
  index : Int32,
  fallback : Double,
) -> Double {
  let args = m_json_array__opt_double_double.borrow_args(2)
  args.set_i32(0, index)
  args.set_f64(1, fallback)
  let value = m_json_array__opt_double_double.invoke_f64(self.0, args)
  m_json_array__opt_double_double.release_args()
  value
}

///|
let m_json_array__opt_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optInt(int)>
pub fn JSONArray::opt_int(self : JSONArray, index : Int32) -> Int32 {
  let value = m_json_array__opt_int.invoke_i32_i32(self.0, index)
  value
}

///|
let m_json_array__opt_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optInt", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optInt(int,%20int)>
pub fn JSONArray::opt_int_int(
  self : JSONArray,
  index : Int32,
  fallback : Int32,
) -> Int32 {
  let value = m_json_array__opt_int_int.invoke_i32_i32_i32(
    self.0,
    index,
    fallback,
  )
  value
}

///|
let m_json_array__opt_json_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optJSONArray", b"(I)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optJSONArray(int)>
pub fn JSONArray::opt_json_array(self : JSONArray, index : Int32) -> JSONArray? {
  let value = m_json_array__opt_json_array.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__opt_json_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optJSONObject", b"(I)Lorg/json/JSONObject;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optJSONObject(int)>
pub fn JSONArray::opt_json_object(
  self : JSONArray,
  index : Int32,
) -> JSONObject? {
  let value = m_json_array__opt_json_object.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(JSONObject::from_jobject(obj))
  }
}

///|
let m_json_array__opt_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optLong(int)>
pub fn JSONArray::opt_long(self : JSONArray, index : Int32) -> Int64 {
  let value = m_json_array__opt_long.invoke_i64_i32(self.0, index)
  value
}

///|
let m_json_array__opt_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optLong", b"(IJ)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optLong(int,%20long)>
pub fn JSONArray::opt_long_long(
  self : JSONArray,
  index : Int32,
  fallback : Int64,
) -> Int64 {
  let args = m_json_array__opt_long_long.borrow_args(2)
  args.set_i32(0, index)
  args.set_i64(1, fallback)
  let value = m_json_array__opt_long_long.invoke_i64(self.0, args)
  m_json_array__opt_long_long.release_args()
  value
}

///|
let m_json_array__opt_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optString(int)>
pub fn JSONArray::opt_string(self : JSONArray, index : Int32) -> String? {
  let value = m_json_array__opt_string.invoke_string_i32(self.0, index)
  value
}

///|
let m_json_array__opt_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"optString", b"(ILjava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#optString(int,%20java.lang.String)>
pub fn JSONArray::opt_string_string(
  self : JSONArray,
  index : Int32,
  fallback : String,
) -> String? {
  let args = m_json_array__opt_string_string.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, fallback)
  let value = m_json_array__opt_string_string.invoke_string(self.0, args)
  args.drop_locals()
  m_json_array__opt_string_string.release_args()
  value
}

///|
let m_json_array__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(Ljava/lang/Object;)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONArray::put(
  self : JSONArray,
  value : T,
) -> JSONArray? {
  let value = m_json_array__put.invoke_obj_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(Z)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(boolean)>
pub fn JSONArray::put_bool(self : JSONArray, value : Bool) -> JSONArray? {
  let args = m_json_array__put_bool.borrow_args(1)
  args.set_bool(0, value)
  let value = m_json_array__put_bool.invoke_obj(self.0, args)
  m_json_array__put_bool.release_args()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(D)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(double)>
pub fn JSONArray::put_double(
  self : JSONArray,
  value : Double,
) -> JSONArray? raise @JniRuntime.JniError {
  let args = m_json_array__put_double.borrow_args(1)
  args.set_f64(0, value)
  let value = m_json_array__put_double.invoke_obj(self.0, args)
  m_json_array__put_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(I)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int)>
pub fn JSONArray::put_int(self : JSONArray, value : Int32) -> JSONArray? {
  let value = m_json_array__put_int.invoke_obj_i32(self.0, value)
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(IZ)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int,%20boolean)>
pub fn JSONArray::put_int_bool(
  self : JSONArray,
  index : Int32,
  value : Bool,
) -> JSONArray? raise @JniRuntime.JniError {
  let args = m_json_array__put_int_bool.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, value)
  let value = m_json_array__put_int_bool.invoke_obj(self.0, args)
  m_json_array__put_int_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(ID)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int,%20double)>
pub fn JSONArray::put_int_double(
  self : JSONArray,
  index : Int32,
  value : Double,
) -> JSONArray? raise @JniRuntime.JniError {
  let args = m_json_array__put_int_double.borrow_args(2)
  args.set_i32(0, index)
  args.set_f64(1, value)
  let value = m_json_array__put_int_double.invoke_obj(self.0, args)
  m_json_array__put_int_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(II)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int,%20int)>
pub fn JSONArray::put_int_int(
  self : JSONArray,
  index : Int32,
  value : Int32,
) -> JSONArray? raise @JniRuntime.JniError {
  let value = m_json_array__put_int_int.invoke_obj_i32_i32(self.0, index, value)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(IJ)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int,%20long)>
pub fn JSONArray::put_int_long(
  self : JSONArray,
  index : Int32,
  value : Int64,
) -> JSONArray? raise @JniRuntime.JniError {
  let args = m_json_array__put_int_long.borrow_args(2)
  args.set_i32(0, index)
  args.set_i64(1, value)
  let value = m_json_array__put_int_long.invoke_obj(self.0, args)
  m_json_array__put_int_long.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(ILjava/lang/Object;)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONArray::put_int_object(
  self : JSONArray,
  index : Int32,
  value : T,
) -> JSONArray? raise @JniRuntime.JniError {
  let value = m_json_array__put_int_object.invoke_obj_i32_obj(
    self.0,
    index,
    value.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"put", b"(J)Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#put(long)>
pub fn JSONArray::put_long(self : JSONArray, value : Int64) -> JSONArray? {
  let value = m_json_array__put_long.invoke_obj_i64(self.0, value)
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_array__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"remove", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#remove(int)>
pub fn JSONArray::remove(self : JSONArray, index : Int32) -> @JavaLang.Object? {
  let value = m_json_array__remove.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_array__to_json_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"toJSONObject", b"(Lorg/json/JSONArray;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#toJSONObject(org.json.JSONArray)>
pub fn[T : IsJSONArray] JSONArray::to_json_object(
  self : JSONArray,
  names : T,
) -> JSONObject? raise @JniRuntime.JniError {
  let value = m_json_array__to_json_object.invoke_obj_obj(
    self.0,
    names.as_json_array().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONObject::from_jobject(obj))
  }
}

///|
let m_json_array__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#toString()>
pub fn JSONArray::to_string_(self : JSONArray) -> String? {
  let value = m_json_array__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_json_array__to_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONArray", b"toString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONArray#toString(int)>
pub fn JSONArray::to_string_int(
  self : JSONArray,
  indent_spaces : Int32,
) -> String? raise @JniRuntime.JniError {
  let value = m_json_array__to_string_int.invoke_string_i32(
    self.0,
    indent_spaces,
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] JSONArray::cast(obj : T) -> JSONArray? {
  @JniRuntime.cast(obj.as_jobject())
}
