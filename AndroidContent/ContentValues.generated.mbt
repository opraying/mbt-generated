///|
/// This class is used to store a set of values that the `ContentResolver` can process.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues>
/// java: android.content.ContentValues
pub struct ContentValues(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentValues with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentValues with fn from_jobject(obj) {
  ContentValues(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentValues with fn static_class_name() {
  Some(b"android/content/ContentValues")
}

///|
pub impl Eq for ContentValues with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentValues with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentValues with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentValues with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentValues with Eq::{equal, not_equal}

///|
pub extend ContentValues with Hash::{hash_combine, hash}

///|
pub extend ContentValues with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentValues with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentValues",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentValues with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentValues {
  fn as_content_values(Self) -> ContentValues
}

///|
pub impl IsContentValues for ContentValues with fn as_content_values(self) {
  self
}

///|
pub extend ContentValues with IsContentValues::{as_content_values}

///|
pub impl @AndroidOs.IsParcelable for ContentValues with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ContentValues with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ContentValues with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentValues with @JavaLang.IsObject::{as_object}

///|
let f_content_values__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentValues", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ContentValues;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#CREATOR>
pub fn ContentValues::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_content_values__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#TAG>
pub const ContentValues_TAG : String = "ContentValues"

///|
let m_content_values__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"clear", b"()V", false,
)

///|
/// Removes all values.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#clear()>
pub fn ContentValues::clear(self : ContentValues) -> Unit {
  m_content_values__clear.invoke_void_0(self.0)
}

///|
let m_content_values__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"containsKey", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if this object has the named value.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#containsKey(java.lang.String)>
pub fn ContentValues::contains_key(self : ContentValues, key : String) -> Bool {
  let args = m_content_values__contains_key.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__contains_key.invoke_bool(self.0, args)
  args.drop_locals()
  m_content_values__contains_key.release_args()
  value
}

///|
let m_content_values__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#describeContents()>
pub fn ContentValues::describe_contents(self : ContentValues) -> Int32 {
  let value = m_content_values__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_content_values__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentValues::equals(
  self : ContentValues,
  object : T?,
) -> Bool {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_content_values__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_content_values__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"get", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Gets a value. Valid value types are `String`, `Boolean`, `Number`, and `byte[]` implementations.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#get(java.lang.String)>
pub fn ContentValues::get(
  self : ContentValues,
  key : String,
) -> @JavaLang.Object? {
  let args = m_content_values__get.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsBoolean", b"(Ljava/lang/String;)Ljava/lang/Boolean;",
  false,
)

///|
/// Gets a value and converts it to a Boolean.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsBoolean(java.lang.String)>
pub fn ContentValues::get_as_boolean(
  self : ContentValues,
  key : String,
) -> @JavaLang.Boolean? {
  let args = m_content_values__get_as_boolean.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_boolean.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_boolean.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Boolean::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsByte", b"(Ljava/lang/String;)Ljava/lang/Byte;",
  false,
)

///|
/// Gets a value and converts it to a Byte.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsByte(java.lang.String)>
pub fn ContentValues::get_as_byte(
  self : ContentValues,
  key : String,
) -> @JavaLang.JByte? {
  let args = m_content_values__get_as_byte.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_byte.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_byte.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JByte::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsByteArray", b"(Ljava/lang/String;)[B",
  false,
)

///|
/// Gets a value that is a byte array.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsByteArray(java.lang.String)>
pub fn ContentValues::get_as_byte_array(
  self : ContentValues,
  key : String,
) -> @JniRuntime.JByteArray? {
  let args = m_content_values__get_as_byte_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_byte_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_byte_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsDouble", b"(Ljava/lang/String;)Ljava/lang/Double;",
  false,
)

///|
/// Gets a value and converts it to a Double.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsDouble(java.lang.String)>
pub fn ContentValues::get_as_double(
  self : ContentValues,
  key : String,
) -> @JavaLang.JDouble? {
  let args = m_content_values__get_as_double.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_double.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_double.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JDouble::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsFloat", b"(Ljava/lang/String;)Ljava/lang/Float;",
  false,
)

///|
/// Gets a value and converts it to a Float.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsFloat(java.lang.String)>
pub fn ContentValues::get_as_float(
  self : ContentValues,
  key : String,
) -> @JavaLang.JFloat? {
  let args = m_content_values__get_as_float.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_float.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_float.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JFloat::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsInteger", b"(Ljava/lang/String;)Ljava/lang/Integer;",
  false,
)

///|
/// Gets a value and converts it to an Integer.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsInteger(java.lang.String)>
pub fn ContentValues::get_as_integer(
  self : ContentValues,
  key : String,
) -> @JavaLang.Integer? {
  let args = m_content_values__get_as_integer.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_integer.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_integer.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsLong", b"(Ljava/lang/String;)Ljava/lang/Long;",
  false,
)

///|
/// Gets a value and converts it to a Long.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsLong(java.lang.String)>
pub fn ContentValues::get_as_long(
  self : ContentValues,
  key : String,
) -> @JavaLang.Long? {
  let args = m_content_values__get_as_long.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsShort", b"(Ljava/lang/String;)Ljava/lang/Short;",
  false,
)

///|
/// Gets a value and converts it to a Short.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsShort(java.lang.String)>
pub fn ContentValues::get_as_short(
  self : ContentValues,
  key : String,
) -> @JavaLang.JShort? {
  let args = m_content_values__get_as_short.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_short.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_values__get_as_short.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JShort::from_jobject(obj))
  }
}

///|
let m_content_values__get_as_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"getAsString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Gets a value and converts it to a String.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#getAsString(java.lang.String)>
pub fn ContentValues::get_as_string(
  self : ContentValues,
  key : String,
) -> String? {
  let args = m_content_values__get_as_string.borrow_args(1)
  args.set_string(0, key)
  let value = m_content_values__get_as_string.invoke_string(self.0, args)
  args.drop_locals()
  m_content_values__get_as_string.release_args()
  value
}

///|
let m_content_values__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#hashCode()>
pub fn ContentValues::hash_code(self : ContentValues) -> Int32 {
  let value = m_content_values__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_content_values__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"isEmpty", b"()Z", false,
)

///|
/// Indicates whether this collection is empty.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#isEmpty()>
pub fn ContentValues::is_empty(
  self : ContentValues,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_content_values__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn ContentValues::is_empty_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_values__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a set of all of the keys
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#keySet()>
pub fn ContentValues::key_set(
  self : ContentValues,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_content_values__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_content_values__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"<init>", b"()V", false,
)

///|
/// Creates an empty set of values using the default initial size
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#ContentValues()>
pub fn ContentValues::new() -> ContentValues {
  let made = m_content_values__new.invoke_new_0()
  match made {
    Some(obj) => ContentValues::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentValues::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_values__new_content_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"<init>", b"(Landroid/content/ContentValues;)V",
  false,
)

///|
/// Creates a set of values copied from the given set
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#ContentValues(android.content.ContentValues)>
pub fn[T : IsContentValues] ContentValues::new_content_values(
  from : T,
) -> ContentValues {
  let made = m_content_values__new_content_values.invoke_new_obj(
    from.as_content_values().as_jobject(),
  )
  match made {
    Some(obj) => ContentValues::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentValues::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_values__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"<init>", b"(I)V", false,
)

///|
/// Creates an empty set of values using the given initial size
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#ContentValues(int)>
pub fn ContentValues::new_int(size : Int32) -> ContentValues {
  let made = m_content_values__new_int.invoke_new_i32(size)
  match made {
    Some(obj) => ContentValues::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentValues::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_values__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.String)>
pub fn ContentValues::put(
  self : ContentValues,
  key : String,
  value : String,
) -> Unit {
  let args = m_content_values__put.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  m_content_values__put.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put.release_args()
}

///|
let m_content_values__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"putAll", b"(Landroid/content/ContentValues;)V",
  false,
)

///|
/// Adds all values from the passed in ContentValues.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#putAll(android.content.ContentValues)>
pub fn[T : IsContentValues] ContentValues::put_all(
  self : ContentValues,
  other : T,
) -> Unit {
  m_content_values__put_all.invoke_void_obj(
    self.0,
    other.as_content_values().as_jobject(),
  )
}

///|
let m_content_values__put_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;[B)V", false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20byte[])>
pub fn ContentValues::put_array_byte(
  self : ContentValues,
  key : String,
  value : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_content_values__put_array_byte.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_array_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_array_byte.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Boolean;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Boolean)>
pub fn[T : @JavaLang.IsBoolean] ContentValues::put_boolean(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_boolean.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_boolean().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_boolean.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_boolean.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Byte;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Byte)>
pub fn[T : @JavaLang.IsJByte] ContentValues::put_byte(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_byte.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_j_byte().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_byte.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Double;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Double)>
pub fn[T : @JavaLang.IsJDouble] ContentValues::put_double(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_double.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_j_double().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_double.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_double.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Float;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Float)>
pub fn[T : @JavaLang.IsJFloat] ContentValues::put_float(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_float.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_j_float().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_float.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_float.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Integer;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] ContentValues::put_integer(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_integer.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_integer().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_integer.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_integer.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Long;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Long)>
pub fn[T : @JavaLang.IsLong] ContentValues::put_long(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_long.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_long().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_long.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_long.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__put_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"putNull", b"(Ljava/lang/String;)V", false,
)

///|
/// Adds a null value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#putNull(java.lang.String)>
pub fn ContentValues::put_null(self : ContentValues, key : String) -> Unit {
  let args = m_content_values__put_null.borrow_args(1)
  args.set_string(0, key)
  m_content_values__put_null.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_null.release_args()
}

///|
let m_content_values__put_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"put", b"(Ljava/lang/String;Ljava/lang/Short;)V",
  false,
)

///|
/// Adds a value to the set.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#put(java.lang.String,%20java.lang.Short)>
pub fn[T : @JavaLang.IsJShort] ContentValues::put_short(
  self : ContentValues,
  key : String,
  value : T,
) -> Unit {
  let args = m_content_values__put_short.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_j_short().as_jobject()
  args.set_obj(1, held1)
  m_content_values__put_short.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__put_short.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_values__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"remove", b"(Ljava/lang/String;)V", false,
)

///|
/// Remove a single value.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#remove(java.lang.String)>
pub fn ContentValues::remove(self : ContentValues, key : String) -> Unit {
  let args = m_content_values__remove.borrow_args(1)
  args.set_string(0, key)
  m_content_values__remove.invoke_void(self.0, args)
  args.drop_locals()
  m_content_values__remove.release_args()
}

///|
let m_content_values__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"size", b"()I", false,
)

///|
/// Returns the number of values.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#size()>
pub fn ContentValues::size(self : ContentValues) -> Int32 {
  let value = m_content_values__size.invoke_i32_0(self.0)
  value
}

///|
let m_content_values__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string containing a concise, human-readable description of this object.
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#toString()>
pub fn ContentValues::to_string_(self : ContentValues) -> String? {
  let value = m_content_values__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_content_values__value_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"valueSet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a set of all of the keys and values
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#valueSet()>
pub fn ContentValues::value_set(
  self : ContentValues,
) -> @JavaUtil.Set[@JavaUtil.Map_Entry[@JavaLang.JString, @JavaLang.Object]]? {
  let value = m_content_values__value_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_content_values__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentValues", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentValues#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ContentValues::write_to_parcel(
  self : ContentValues,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_content_values__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentValues::cast(
  obj : T,
) -> ContentValues? {
  @JniRuntime.cast(obj.as_jobject())
}
