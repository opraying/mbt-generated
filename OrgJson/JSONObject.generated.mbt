///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject>
/// java: org.json.JSONObject
pub struct JSONObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JSONObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JSONObject with fn from_jobject(obj) {
  JSONObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for JSONObject with fn static_class_name() {
  Some(b"org/json/JSONObject")
}

///|
pub impl Eq for JSONObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JSONObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JSONObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JSONObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JSONObject with Eq::{equal, not_equal}

///|
pub extend JSONObject with Hash::{hash_combine, hash}

///|
pub extend JSONObject with Show::{output, to_string}

///|
pub impl @debug.Debug for JSONObject with fn to_repr(self) {
  @debug.Repr::opaque_("JSONObject", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JSONObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsJSONObject {
  fn as_json_object(Self) -> JSONObject
}

///|
pub impl IsJSONObject for JSONObject with fn as_json_object(self) {
  self
}

///|
pub extend JSONObject with IsJSONObject::{as_json_object}

///|
pub impl @JavaLang.IsObject for JSONObject with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JSONObject with @JavaLang.IsObject::{as_object}

///|
let f_json_object__null : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"org/json/JSONObject", b"NULL", b"Ljava/lang/Object;", true,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#NULL>
pub fn JSONObject::get_null() -> @JavaLang.Object {
  match f_json_object__null.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_json_object__accumulate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"accumulate", b"(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#accumulate(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONObject::accumulate(
  self : JSONObject,
  name : String,
  value : T?,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__accumulate.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_json_object__accumulate.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__accumulate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"append", b"(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#append(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONObject::append(
  self : JSONObject,
  name : String,
  value : T?,
) -> JSONObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_json_object__append.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_json_object__append.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__append.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
pub fn JSONObject::append_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_json_object__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"get", b"(Ljava/lang/String;)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#get(java.lang.String)>
pub fn JSONObject::get(
  self : JSONObject,
  name : String,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let args = m_json_object__get.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__get.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
let m_json_object__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getBoolean", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getBoolean(java.lang.String)>
pub fn JSONObject::get_boolean(
  self : JSONObject,
  name : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_json_object__get_boolean.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_json_object__get_boolean.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_object__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getDouble", b"(Ljava/lang/String;)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getDouble(java.lang.String)>
pub fn JSONObject::get_double(
  self : JSONObject,
  name : String,
) -> Double raise @JniRuntime.JniError {
  let args = m_json_object__get_double.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_json_object__get_double.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_object__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getInt", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getInt(java.lang.String)>
pub fn JSONObject::get_int(
  self : JSONObject,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_json_object__get_int.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_json_object__get_int.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_object__get_json_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getJSONArray", b"(Ljava/lang/String;)Lorg/json/JSONArray;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getJSONArray(java.lang.String)>
pub fn JSONObject::get_json_array(
  self : JSONObject,
  name : String,
) -> JSONArray raise @JniRuntime.JniError {
  let args = m_json_object__get_json_array.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_json_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__get_json_array.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONArray::from_jobject(obj)
  }
}

///|
let m_json_object__get_json_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getJSONObject", b"(Ljava/lang/String;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getJSONObject(java.lang.String)>
pub fn JSONObject::get_json_object(
  self : JSONObject,
  name : String,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__get_json_object.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_json_object.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__get_json_object.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getLong", b"(Ljava/lang/String;)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getLong(java.lang.String)>
pub fn JSONObject::get_long(
  self : JSONObject,
  name : String,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_json_object__get_long.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_json_object__get_long.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_json_object__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#getString(java.lang.String)>
pub fn JSONObject::get_string(
  self : JSONObject,
  name : String,
) -> String raise @JniRuntime.JniError {
  let args = m_json_object__get_string.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_object__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_json_object__get_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__has : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"has", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#has(java.lang.String)>
pub fn JSONObject::has(self : JSONObject, name : String?) -> Bool {
  let args = m_json_object__has.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__has.invoke_bool(self.0, args)
  args.drop_locals()
  m_json_object__has.release_args()
  value
}

///|
let m_json_object__is_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"isNull", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#isNull(java.lang.String)>
pub fn JSONObject::is_null(self : JSONObject, name : String?) -> Bool {
  let args = m_json_object__is_null.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__is_null.invoke_bool(self.0, args)
  args.drop_locals()
  m_json_object__is_null.release_args()
  value
}

///|
let m_json_object__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"keys", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#keys()>
pub fn JSONObject::keys(self : JSONObject) -> @JniRuntime.JObject {
  let value = m_json_object__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_json_object__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#length()>
pub fn JSONObject::length(self : JSONObject) -> Int32 {
  let value = m_json_object__length.invoke_i32_0(self.0)
  value
}

///|
let m_json_object__names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"names", b"()Lorg/json/JSONArray;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#names()>
pub fn JSONObject::names(self : JSONObject) -> JSONArray? {
  let value = m_json_object__names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#JSONObject()>
pub fn JSONObject::new() -> JSONObject {
  let made = m_json_object__new.invoke_new_0()
  match made {
    Some(obj) => JSONObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_object__new_json_object_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"<init>", b"(Lorg/json/JSONObject;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#JSONObject(org.json.JSONObject,%20java.lang.String[])>
pub fn[T : IsJSONObject] JSONObject::new_json_object_array_string(
  copy_from : T,
  names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__new_json_object_array_string.borrow_args(2)
  let held0 = copy_from.as_json_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = names.as_jobject()
  args.set_obj(1, held1)
  let made = m_json_object__new_json_object_array_string.invoke_new(args)
  m_json_object__new_json_object_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => JSONObject::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_object__new_json_tokener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"<init>", b"(Lorg/json/JSONTokener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#JSONObject(org.json.JSONTokener)>
pub fn[T : IsJSONTokener] JSONObject::new_json_tokener(
  read_from : T,
) -> JSONObject raise @JniRuntime.JniError {
  let made = m_json_object__new_json_tokener.invoke_new_obj(
    read_from.as_json_tokener().as_jobject(),
  )
  match made {
    Some(obj) => JSONObject::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_object__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#JSONObject(java.util.Map)>
pub fn JSONObject::new_map(copy_from : @JniRuntime.JObject) -> JSONObject {
  let made = m_json_object__new_map.invoke_new_obj(copy_from.as_jobject())
  match made {
    Some(obj) => JSONObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_object__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#JSONObject(java.lang.String)>
pub fn JSONObject::new_string(
  json : String,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__new_string.borrow_args(1)
  args.set_string(0, json)
  let made = m_json_object__new_string.invoke_new(args)
  args.drop_locals()
  m_json_object__new_string.release_args()
  match made {
    Some(obj) => JSONObject::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_json_object__number_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"numberToString", b"(Ljava/lang/Number;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#numberToString(java.lang.Number)>
pub fn[T : @JavaLang.IsNumber] JSONObject::number_to_string(
  number : T,
) -> String raise @JniRuntime.JniError {
  let value = m_json_object__number_to_string.invoke_static_string_obj(
    number.as_number().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__opt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"opt", b"(Ljava/lang/String;)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#opt(java.lang.String)>
pub fn JSONObject::opt(self : JSONObject, name : String?) -> @JavaLang.Object? {
  let args = m_json_object__opt.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__opt.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_object__opt_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optBoolean", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optBoolean(java.lang.String)>
pub fn JSONObject::opt_boolean(self : JSONObject, name : String?) -> Bool {
  let args = m_json_object__opt_boolean.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_boolean.invoke_bool(self.0, args)
  args.drop_locals()
  m_json_object__opt_boolean.release_args()
  value
}

///|
let m_json_object__opt_boolean_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optBoolean", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optBoolean(java.lang.String,%20boolean)>
pub fn JSONObject::opt_boolean_bool(
  self : JSONObject,
  name : String?,
  fallback : Bool,
) -> Bool {
  let args = m_json_object__opt_boolean_bool.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_bool(1, fallback)
  let value = m_json_object__opt_boolean_bool.invoke_bool(self.0, args)
  args.drop_locals()
  m_json_object__opt_boolean_bool.release_args()
  value
}

///|
let m_json_object__opt_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optDouble", b"(Ljava/lang/String;)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optDouble(java.lang.String)>
pub fn JSONObject::opt_double(self : JSONObject, name : String?) -> Double {
  let args = m_json_object__opt_double.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_json_object__opt_double.release_args()
  value
}

///|
let m_json_object__opt_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optDouble", b"(Ljava/lang/String;D)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optDouble(java.lang.String,%20double)>
pub fn JSONObject::opt_double_double(
  self : JSONObject,
  name : String?,
  fallback : Double,
) -> Double {
  let args = m_json_object__opt_double_double.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_f64(1, fallback)
  let value = m_json_object__opt_double_double.invoke_f64(self.0, args)
  args.drop_locals()
  m_json_object__opt_double_double.release_args()
  value
}

///|
let m_json_object__opt_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optInt", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optInt(java.lang.String)>
pub fn JSONObject::opt_int(self : JSONObject, name : String?) -> Int32 {
  let args = m_json_object__opt_int.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_json_object__opt_int.release_args()
  value
}

///|
let m_json_object__opt_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optInt", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optInt(java.lang.String,%20int)>
pub fn JSONObject::opt_int_int(
  self : JSONObject,
  name : String?,
  fallback : Int32,
) -> Int32 {
  let args = m_json_object__opt_int_int.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_i32(1, fallback)
  let value = m_json_object__opt_int_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_json_object__opt_int_int.release_args()
  value
}

///|
let m_json_object__opt_json_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optJSONArray", b"(Ljava/lang/String;)Lorg/json/JSONArray;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optJSONArray(java.lang.String)>
pub fn JSONObject::opt_json_array(
  self : JSONObject,
  name : String?,
) -> JSONArray? {
  let args = m_json_object__opt_json_array.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_json_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__opt_json_array.release_args()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_object__opt_json_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optJSONObject", b"(Ljava/lang/String;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optJSONObject(java.lang.String)>
pub fn JSONObject::opt_json_object(
  self : JSONObject,
  name : String?,
) -> JSONObject? {
  let args = m_json_object__opt_json_object.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_json_object.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__opt_json_object.release_args()
  match value {
    None => None
    Some(obj) => Some(JSONObject::from_jobject(obj))
  }
}

///|
let m_json_object__opt_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optLong", b"(Ljava/lang/String;)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optLong(java.lang.String)>
pub fn JSONObject::opt_long(self : JSONObject, name : String?) -> Int64 {
  let args = m_json_object__opt_long.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_json_object__opt_long.release_args()
  value
}

///|
let m_json_object__opt_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optLong", b"(Ljava/lang/String;J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optLong(java.lang.String,%20long)>
pub fn JSONObject::opt_long_long(
  self : JSONObject,
  name : String?,
  fallback : Int64,
) -> Int64 {
  let args = m_json_object__opt_long_long.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_i64(1, fallback)
  let value = m_json_object__opt_long_long.invoke_i64(self.0, args)
  args.drop_locals()
  m_json_object__opt_long_long.release_args()
  value
}

///|
let m_json_object__opt_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optString(java.lang.String)>
pub fn JSONObject::opt_string(self : JSONObject, name : String?) -> String {
  let args = m_json_object__opt_string.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__opt_string.invoke_string(self.0, args)
  args.drop_locals()
  m_json_object__opt_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__opt_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"optString", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#optString(java.lang.String,%20java.lang.String)>
pub fn JSONObject::opt_string_string(
  self : JSONObject,
  name : String?,
  fallback : String,
) -> String {
  let args = m_json_object__opt_string_string.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_string(1, fallback)
  let value = m_json_object__opt_string_string.invoke_string(self.0, args)
  args.drop_locals()
  m_json_object__opt_string_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"put", b"(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#put(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONObject::put(
  self : JSONObject,
  name : String,
  value : T?,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_json_object__put.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__put_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"put", b"(Ljava/lang/String;Z)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#put(java.lang.String,%20boolean)>
pub fn JSONObject::put_bool(
  self : JSONObject,
  name : String,
  value : Bool,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put_bool.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, value)
  let value = m_json_object__put_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"put", b"(Ljava/lang/String;D)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#put(java.lang.String,%20double)>
pub fn JSONObject::put_double(
  self : JSONObject,
  name : String,
  value : Double,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put_double.borrow_args(2)
  args.set_string(0, name)
  args.set_f64(1, value)
  let value = m_json_object__put_double.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"put", b"(Ljava/lang/String;I)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#put(java.lang.String,%20int)>
pub fn JSONObject::put_int(
  self : JSONObject,
  name : String,
  value : Int32,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, value)
  let value = m_json_object__put_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put_int.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"put", b"(Ljava/lang/String;J)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#put(java.lang.String,%20long)>
pub fn JSONObject::put_long(
  self : JSONObject,
  name : String,
  value : Int64,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, value)
  let value = m_json_object__put_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put_long.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__put_opt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"putOpt", b"(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#putOpt(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONObject::put_opt(
  self : JSONObject,
  name : String?,
  value : T?,
) -> JSONObject raise @JniRuntime.JniError {
  let args = m_json_object__put_opt.borrow_args(2)
  args.set_string_opt(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_json_object__put_opt.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__put_opt.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      JSONObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JSONObject::from_jobject(obj)
  }
}

///|
let m_json_object__quote : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"quote", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#quote(java.lang.String)>
pub fn JSONObject::quote(data : String?) -> String {
  let args = m_json_object__quote.borrow_args(1)
  args.set_string_opt(0, data)
  let value = m_json_object__quote.invoke_static_string(args)
  args.drop_locals()
  m_json_object__quote.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"remove", b"(Ljava/lang/String;)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#remove(java.lang.String)>
pub fn JSONObject::remove(
  self : JSONObject,
  name : String?,
) -> @JavaLang.Object? {
  let args = m_json_object__remove.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_json_object__remove.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_object__remove.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_json_object__to_json_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"toJSONArray", b"(Lorg/json/JSONArray;)Lorg/json/JSONArray;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#toJSONArray(org.json.JSONArray)>
pub fn[T : IsJSONArray] JSONObject::to_json_array(
  self : JSONObject,
  names : T?,
) -> JSONArray? raise @JniRuntime.JniError {
  let held0 = match names {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_json_array().as_jobject()
  }
  let value = m_json_object__to_json_array.invoke_obj_obj(self.0, held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONArray::from_jobject(obj))
  }
}

///|
let m_json_object__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#toString()>
pub fn JSONObject::to_string_(self : JSONObject) -> String {
  let value = m_json_object__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__to_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"toString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#toString(int)>
pub fn JSONObject::to_string_int(
  self : JSONObject,
  indent_spaces : Int32,
) -> String raise @JniRuntime.JniError {
  let value = m_json_object__to_string_int.invoke_string_i32(
    self.0,
    indent_spaces,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_json_object__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONObject", b"wrap", b"(Ljava/lang/Object;)Ljava/lang/Object;", true,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONObject#wrap(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONObject::wrap(o : T?) -> @JavaLang.Object? {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_json_object__wrap.invoke_static_obj_obj(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JSONObject::cast(obj : T) -> JSONObject? {
  @JniRuntime.cast(obj.as_jobject())
}
