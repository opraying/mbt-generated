///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer>
/// java: org.json.JSONStringer
pub struct JSONStringer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JSONStringer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JSONStringer with fn from_jobject(obj) {
  JSONStringer(obj)
}

///|
pub impl @JniRuntime.JavaObject for JSONStringer with fn static_class_name() {
  Some(b"org/json/JSONStringer")
}

///|
pub impl Eq for JSONStringer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JSONStringer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JSONStringer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JSONStringer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JSONStringer with Eq::{equal, not_equal}

///|
pub extend JSONStringer with Hash::{hash_combine, hash}

///|
pub extend JSONStringer with Show::{output, to_string}

///|
pub impl @debug.Debug for JSONStringer with fn to_repr(self) {
  @debug.Repr::opaque_("JSONStringer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JSONStringer with @debug.Debug::{to_repr}

///|
pub(open) trait IsJSONStringer {
  fn as_json_stringer(Self) -> JSONStringer
}

///|
pub impl IsJSONStringer for JSONStringer with fn as_json_stringer(self) {
  self
}

///|
pub extend JSONStringer with IsJSONStringer::{as_json_stringer}

///|
pub impl @JavaLang.IsObject for JSONStringer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JSONStringer with @JavaLang.IsObject::{as_object}

///|
let m_json_stringer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"array", b"()Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#array()>
pub fn JSONStringer::array(
  self : JSONStringer,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__array.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__end_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"endArray", b"()Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#endArray()>
pub fn JSONStringer::end_array(
  self : JSONStringer,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__end_array.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__end_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"endObject", b"()Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#endObject()>
pub fn JSONStringer::end_object(
  self : JSONStringer,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__end_object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"key", b"(Ljava/lang/String;)Lorg/json/JSONStringer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#key(java.lang.String)>
pub fn JSONStringer::key(
  self : JSONStringer,
  name : String,
) -> JSONStringer? raise @JniRuntime.JniError {
  let args = m_json_stringer__key.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_stringer__key.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_stringer__key.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#JSONStringer()>
pub fn JSONStringer::new() -> JSONStringer {
  let made = m_json_stringer__new.invoke_new_0()
  match made {
    Some(obj) => JSONStringer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONStringer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_stringer__object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"object", b"()Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#object()>
pub fn JSONStringer::object(
  self : JSONStringer,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#toString()>
pub fn JSONStringer::to_string_(self : JSONStringer) -> String? {
  let value = m_json_stringer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_json_stringer__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"value", b"(Ljava/lang/Object;)Lorg/json/JSONStringer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#value(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JSONStringer::value(
  self : JSONStringer,
  value : T,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__value.invoke_obj_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__value_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"value", b"(Z)Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#value(boolean)>
pub fn JSONStringer::value_bool(
  self : JSONStringer,
  value : Bool,
) -> JSONStringer? raise @JniRuntime.JniError {
  let args = m_json_stringer__value_bool.borrow_args(1)
  args.set_bool(0, value)
  let value = m_json_stringer__value_bool.invoke_obj(self.0, args)
  m_json_stringer__value_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__value_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"value", b"(D)Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#value(double)>
pub fn JSONStringer::value_double(
  self : JSONStringer,
  value : Double,
) -> JSONStringer? raise @JniRuntime.JniError {
  let args = m_json_stringer__value_double.borrow_args(1)
  args.set_f64(0, value)
  let value = m_json_stringer__value_double.invoke_obj(self.0, args)
  m_json_stringer__value_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
let m_json_stringer__value_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONStringer", b"value", b"(J)Lorg/json/JSONStringer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONStringer#value(long)>
pub fn JSONStringer::value_long(
  self : JSONStringer,
  value : Int64,
) -> JSONStringer? raise @JniRuntime.JniError {
  let value = m_json_stringer__value_long.invoke_obj_i64(self.0, value)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JSONStringer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JSONStringer::cast(obj : T) -> JSONStringer? {
  @JniRuntime.cast(obj.as_jobject())
}
