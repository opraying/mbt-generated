///|
/// A mapping from String keys to various `Parcelable` values.
/// Docs: <https://developer.android.com/reference/android/os/Bundle>
/// java: android.os.Bundle
pub struct Bundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Bundle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Bundle with fn from_jobject(obj) {
  Bundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Bundle with fn static_class_name() {
  Some(b"android/os/Bundle")
}

///|
pub impl Eq for Bundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Bundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Bundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Bundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Bundle with Eq::{equal, not_equal}

///|
pub extend Bundle with Hash::{hash_combine, hash}

///|
pub extend Bundle with Show::{output, to_string}

///|
pub impl @debug.Debug for Bundle with fn to_repr(self) {
  @debug.Repr::opaque_("Bundle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Bundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsBundle {
  fn as_bundle(Self) -> Bundle
}

///|
pub impl IsBundle for Bundle with fn as_bundle(self) {
  self
}

///|
pub extend Bundle with IsBundle::{as_bundle}

///|
pub impl IsBaseBundle for Bundle with fn as_base_bundle(self) {
  BaseBundle::from_jobject(self.0)
}

///|
pub extend Bundle with IsBaseBundle::{as_base_bundle}

///|
pub impl IsParcelable for Bundle with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend Bundle with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsCloneable for Bundle with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Bundle with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Bundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Bundle with @JavaLang.IsObject::{as_object}

///|
let f_bundle__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Bundle", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/Bundle;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#CREATOR>
pub fn Bundle::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_bundle__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_bundle__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Bundle", b"EMPTY", b"Landroid/os/Bundle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Bundle#EMPTY>
pub fn Bundle::get_empty() -> Bundle? {
  match f_bundle__empty.get_static_obj() {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_bundle__class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getClassLoader", b"()Ljava/lang/ClassLoader;", false,
)

///|
/// Return the ClassLoader currently associated with this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getClassLoader()>
pub fn Bundle::class_loader(self : Bundle) -> @JavaLang.ClassLoader? {
  let value = m_bundle__class_loader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.ClassLoader::from_jobject(obj))
  }
}

///|
let m_bundle__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"clear", b"()V", false,
)

///|
/// Removes all elements from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#clear()>
pub fn Bundle::clear(self : Bundle) -> Unit {
  m_bundle__clear.invoke_void_0(self.0)
}

///|
let m_bundle__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Clones the current Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#clone()>
pub fn Bundle::clone(self : Bundle) -> @JavaLang.Object? {
  let value = m_bundle__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_bundle__deep_copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"deepCopy", b"()Landroid/os/Bundle;", false,
)

///|
/// Make a deep copy of the given bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#deepCopy()>
pub fn Bundle::deep_copy(self : Bundle) -> Bundle? {
  let value = m_bundle__deep_copy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_bundle__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"describeContents", b"()I", false,
)

///|
/// Report the nature of this Parcelable's contents
/// Docs: <https://developer.android.com/reference/android/os/Bundle#describeContents()>
pub fn Bundle::describe_contents(self : Bundle) -> Int32 {
  let value = m_bundle__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bundle__get_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getBinder", b"(Ljava/lang/String;)Landroid/os/IBinder;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getBinder(java.lang.String)>
pub fn Bundle::get_binder(self : Bundle, key : String?) -> IBinder? {
  let args = m_bundle__get_binder.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_binder.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_binder.release_args()
  match value {
    None => None
    Some(obj) => Some(IBinder::from_jobject(obj))
  }
}

///|
let m_bundle__get_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getBundle", b"(Ljava/lang/String;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getBundle(java.lang.String)>
pub fn Bundle::get_bundle(self : Bundle, key : String?) -> Bundle? {
  let args = m_bundle__get_bundle.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_bundle.release_args()
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_bundle__get_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getByte", b"(Ljava/lang/String;)B", false,
)

///|
/// Returns the value associated with the given key, or (byte) 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getByte(java.lang.String)>
pub fn Bundle::get_byte(self : Bundle, key : String) -> Byte {
  let args = m_bundle__get_byte.borrow_args(1)
  args.set_string(0, key)
  let value = m_bundle__get_byte.invoke_byte(self.0, args)
  args.drop_locals()
  m_bundle__get_byte.release_args()
  value
}

///|
let m_bundle__get_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getByteArray", b"(Ljava/lang/String;)[B", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getByteArray(java.lang.String)>
pub fn Bundle::get_byte_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JByteArray? {
  let args = m_bundle__get_byte_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_byte_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_byte_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_byte_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getByte", b"(Ljava/lang/String;B)Ljava/lang/Byte;", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getByte(java.lang.String,%20byte)>
pub fn Bundle::get_byte_byte(
  self : Bundle,
  key : String,
  default_value : Byte,
) -> @JavaLang.JByte? {
  let args = m_bundle__get_byte_byte.borrow_args(2)
  args.set_string(0, key)
  args.set_byte(1, default_value)
  let value = m_bundle__get_byte_byte.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_byte_byte.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.JByte::from_jobject(obj))
  }
}

///|
let m_bundle__get_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getChar", b"(Ljava/lang/String;)C", false,
)

///|
/// Returns the value associated with the given key, or (char) 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getChar(java.lang.String)>
pub fn Bundle::get_char(self : Bundle, key : String) -> UInt16 {
  let args = m_bundle__get_char.borrow_args(1)
  args.set_string(0, key)
  let value = m_bundle__get_char.invoke_char(self.0, args)
  args.drop_locals()
  m_bundle__get_char.release_args()
  value
}

///|
let m_bundle__get_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getCharArray", b"(Ljava/lang/String;)[C", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getCharArray(java.lang.String)>
pub fn Bundle::get_char_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JCharArray? {
  let args = m_bundle__get_char_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_char_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_char_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_char_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getChar", b"(Ljava/lang/String;C)C", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getChar(java.lang.String,%20char)>
pub fn Bundle::get_char_char(
  self : Bundle,
  key : String,
  default_value : UInt16,
) -> UInt16 {
  let args = m_bundle__get_char_char.borrow_args(2)
  args.set_string(0, key)
  args.set_u16(1, default_value)
  let value = m_bundle__get_char_char.invoke_char(self.0, args)
  args.drop_locals()
  m_bundle__get_char_char.release_args()
  value
}

///|
let m_bundle__get_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getCharSequence", b"(Ljava/lang/String;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getCharSequence(java.lang.String)>
pub fn Bundle::get_char_sequence(
  self : Bundle,
  key : String?,
) -> @JavaLang.CharSequence? {
  let args = m_bundle__get_char_sequence.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_char_sequence.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_char_sequence.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bundle__get_char_sequence_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getCharSequenceArray", b"(Ljava/lang/String;)[Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getCharSequenceArray(java.lang.String)>
pub fn Bundle::get_char_sequence_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let args = m_bundle__get_char_sequence_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_char_sequence_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_char_sequence_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_char_sequence_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getCharSequenceArrayList", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getCharSequenceArrayList(java.lang.String)>
pub fn Bundle::get_char_sequence_array_list(
  self : Bundle,
  key : String?,
) -> @JavaUtil.ArrayList[@JavaLang.CharSequence]? {
  let args = m_bundle__get_char_sequence_array_list.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_char_sequence_array_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_char_sequence_array_list.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_bundle__get_char_sequence_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getCharSequence", b"(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key or if a null value is explicitly associatd with the given
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getCharSequence(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Bundle::get_char_sequence_char_sequence(
  self : Bundle,
  key : String?,
  default_value : T,
) -> @JavaLang.CharSequence? {
  let args = m_bundle__get_char_sequence_char_sequence.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = default_value.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_bundle__get_char_sequence_char_sequence.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_char_sequence_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bundle__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getFloat", b"(Ljava/lang/String;)F", false,
)

///|
/// Returns the value associated with the given key, or 0.0f if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getFloat(java.lang.String)>
pub fn Bundle::get_float(self : Bundle, key : String) -> Float {
  let args = m_bundle__get_float.borrow_args(1)
  args.set_string(0, key)
  let value = m_bundle__get_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_bundle__get_float.release_args()
  value
}

///|
let m_bundle__get_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getFloatArray", b"(Ljava/lang/String;)[F", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getFloatArray(java.lang.String)>
pub fn Bundle::get_float_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JFloatArray? {
  let args = m_bundle__get_float_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_float_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_float_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getFloat", b"(Ljava/lang/String;F)F", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getFloat(java.lang.String,%20float)>
pub fn Bundle::get_float_float(
  self : Bundle,
  key : String,
  default_value : Float,
) -> Float {
  let args = m_bundle__get_float_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, default_value)
  let value = m_bundle__get_float_float.invoke_f32(self.0, args)
  args.drop_locals()
  m_bundle__get_float_float.release_args()
  value
}

///|
let m_bundle__get_integer_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getIntegerArrayList", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getIntegerArrayList(java.lang.String)>
pub fn Bundle::get_integer_array_list(
  self : Bundle,
  key : String?,
) -> @JavaUtil.ArrayList[@JavaLang.Integer]? {
  let args = m_bundle__get_integer_array_list.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_integer_array_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_integer_array_list.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_bundle__get_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelable", b"(Ljava/lang/String;)Landroid/os/Parcelable;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if no mapping of the desired type exists for the given key or a `null` value is explicitly associated with the key.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelable(java.lang.String)>
pub fn Bundle::get_parcelable(self : Bundle, key : String?) -> Parcelable? {
  let args = m_bundle__get_parcelable.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_parcelable.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable.release_args()
  match value {
    None => None
    Some(obj) => Some(Parcelable::from_jobject(obj))
  }
}

///|
let m_bundle__get_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelableArray", b"(Ljava/lang/String;)[Landroid/os/Parcelable;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelableArray(java.lang.String)>
pub fn Bundle::get_parcelable_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JObjectArray[Parcelable]? {
  let args = m_bundle__get_parcelable_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_parcelable_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_parcelable_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelableArray", b"(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelableArray(java.lang.String,%20java.lang.Class)>
pub fn[T] Bundle::get_parcelable_array_class(
  self : Bundle,
  key : String?,
  clazz : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bundle__get_parcelable_array_class.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_bundle__get_parcelable_array_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable_array_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Bundle::get_parcelable_array_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bundle__get_parcelable_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelableArrayList", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if no mapping of the desired type exists for the given key or a `null` value is explicitly associated with the key.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelableArrayList(java.lang.String)>
pub fn Bundle::get_parcelable_array_list(
  self : Bundle,
  key : String?,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  let args = m_bundle__get_parcelable_array_list.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_parcelable_array_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable_array_list.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_bundle__get_parcelable_array_list_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelableArrayList", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelableArrayList(java.lang.String,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Bundle::get_parcelable_array_list_class(
  self : Bundle,
  key : String?,
  clazz : W,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bundle__get_parcelable_array_list_class.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_bundle__get_parcelable_array_list_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable_array_list_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
pub fn Bundle::get_parcelable_array_list_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bundle__get_parcelable_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getParcelable", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the value associated with the given key or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getParcelable(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Bundle::get_parcelable_class(
  self : Bundle,
  key : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bundle__get_parcelable_class.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_bundle__get_parcelable_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_parcelable_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Bundle::get_parcelable_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bundle__get_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSerializable", b"(Ljava/lang/String;)Ljava/io/Serializable;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSerializable(java.lang.String)>
pub fn Bundle::get_serializable(
  self : Bundle,
  key : String?,
) -> @JavaIo.Serializable? {
  let args = m_bundle__get_serializable.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_serializable.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_serializable.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.Serializable::from_jobject(obj))
  }
}

///|
let m_bundle__get_serializable_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSerializable", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T::Ljava/io/Serializable;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSerializable(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Bundle::get_serializable_class(
  self : Bundle,
  key : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bundle__get_serializable_class.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_bundle__get_serializable_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_serializable_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Bundle::get_serializable_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bundle__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getShort", b"(Ljava/lang/String;)S", false,
)

///|
/// Returns the value associated with the given key, or (short) 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getShort(java.lang.String)>
pub fn Bundle::get_short(self : Bundle, key : String) -> Int16 {
  let args = m_bundle__get_short.borrow_args(1)
  args.set_string(0, key)
  let value = m_bundle__get_short.invoke_i16(self.0, args)
  args.drop_locals()
  m_bundle__get_short.release_args()
  value
}

///|
let m_bundle__get_short_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getShortArray", b"(Ljava/lang/String;)[S", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getShortArray(java.lang.String)>
pub fn Bundle::get_short_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JShortArray? {
  let args = m_bundle__get_short_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_short_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_short_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JShortArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_short_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getShort", b"(Ljava/lang/String;S)S", false,
)

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getShort(java.lang.String,%20short)>
pub fn Bundle::get_short_short(
  self : Bundle,
  key : String,
  default_value : Int16,
) -> Int16 {
  let args = m_bundle__get_short_short.borrow_args(2)
  args.set_string(0, key)
  args.set_i16(1, default_value)
  let value = m_bundle__get_short_short.invoke_i16(self.0, args)
  args.drop_locals()
  m_bundle__get_short_short.release_args()
  value
}

///|
let m_bundle__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSize", b"(Ljava/lang/String;)Landroid/util/Size;", false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSize(java.lang.String)>
pub fn Bundle::get_size(self : Bundle, key : String?) -> @AndroidUtil.Size? {
  let args = m_bundle__get_size.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_size.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_size.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Size::from_jobject(obj))
  }
}

///|
let m_bundle__get_size_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSizeF", b"(Ljava/lang/String;)Landroid/util/SizeF;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSizeF(java.lang.String)>
pub fn Bundle::get_size_f(self : Bundle, key : String?) -> @AndroidUtil.SizeF? {
  let args = m_bundle__get_size_f.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_size_f.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_size_f.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SizeF::from_jobject(obj))
  }
}

///|
let m_bundle__get_sparse_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSparseParcelableArray", b"(Ljava/lang/String;)Landroid/util/SparseArray;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)Landroid/util/SparseArray<TT;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSparseParcelableArray(java.lang.String)>
pub fn Bundle::get_sparse_parcelable_array(
  self : Bundle,
  key : String?,
) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? {
  let args = m_bundle__get_sparse_parcelable_array.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_sparse_parcelable_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_sparse_parcelable_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

///|
let m_bundle__get_sparse_parcelable_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getSparseParcelableArray", b"(Ljava/lang/String;Ljava/lang/Class;)Landroid/util/SparseArray;",
  false,
)

///|
/// Returns the value associated with the given key, or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<+TT;>;)Landroid/util/SparseArray<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getSparseParcelableArray(java.lang.String,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Bundle::get_sparse_parcelable_array_class(
  self : Bundle,
  key : String?,
  clazz : W,
) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bundle__get_sparse_parcelable_array_class.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_bundle__get_sparse_parcelable_array_class.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_bundle__get_sparse_parcelable_array_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

///|
pub fn Bundle::get_sparse_parcelable_array_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bundle__get_string_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"getStringArrayList", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/Bundle#getStringArrayList(java.lang.String)>
pub fn Bundle::get_string_array_list(
  self : Bundle,
  key : String?,
) -> @JavaUtil.ArrayList[@JavaLang.JString]? {
  let args = m_bundle__get_string_array_list.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_bundle__get_string_array_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_bundle__get_string_array_list.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_bundle__has_file_descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"hasFileDescriptors", b"()Z", false,
)

///|
/// Reports whether the bundle contains any parcelled file descriptors.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#hasFileDescriptors()>
pub fn Bundle::has_file_descriptors(self : Bundle) -> Bool {
  let value = m_bundle__has_file_descriptors.invoke_bool_0(self.0)
  value
}

///|
let m_bundle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"<init>", b"()V", false,
)

///|
/// Constructs a new, empty Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#Bundle()>
pub fn Bundle::new() -> Bundle {
  let made = m_bundle__new.invoke_new_0()
  match made {
    Some(obj) => Bundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bundle__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"<init>", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Constructs a Bundle containing a copy of the mappings from the given Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#Bundle(android.os.Bundle)>
pub fn[T : IsBundle] Bundle::new_bundle(b : T) -> Bundle {
  let made = m_bundle__new_bundle.invoke_new_obj(b.as_bundle().as_jobject())
  match made {
    Some(obj) => Bundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bundle__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"<init>", b"(Ljava/lang/ClassLoader;)V", false,
)

///|
/// Constructs a new, empty Bundle that uses a specific ClassLoader for instantiating Parcelable and Serializable objects.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#Bundle(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Bundle::new_class_loader(
  loader : T,
) -> Bundle {
  let made = m_bundle__new_class_loader.invoke_new_obj(
    loader.as_class_loader().as_jobject(),
  )
  match made {
    Some(obj) => Bundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bundle__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new, empty Bundle sized to hold the given number of elements.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#Bundle(int)>
pub fn Bundle::new_int(capacity : Int32) -> Bundle {
  let made = m_bundle__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => Bundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bundle__new_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"<init>", b"(Landroid/os/PersistableBundle;)V", false,
)

///|
/// Constructs a Bundle containing a copy of the mappings from the given PersistableBundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#Bundle(android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] Bundle::new_persistable_bundle(b : T) -> Bundle {
  let made = m_bundle__new_persistable_bundle.invoke_new_obj(
    b.as_persistable_bundle().as_jobject(),
  )
  match made {
    Some(obj) => Bundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bundle__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putAll", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Inserts all mappings from the given Bundle into this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putAll(android.os.Bundle)>
pub fn[T : IsBundle] Bundle::put_all(self : Bundle, bundle : T) -> Unit {
  m_bundle__put_all.invoke_void_obj(self.0, bundle.as_bundle().as_jobject())
}

///|
let m_bundle__put_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putBinder", b"(Ljava/lang/String;Landroid/os/IBinder;)V",
  false,
)

///|
/// Inserts an `IBinder` value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putBinder(java.lang.String,%20android.os.IBinder)>
pub fn[T : IsIBinder] Bundle::put_binder(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_binder.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_i_binder().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_binder.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_binder.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putBundle", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Inserts a Bundle value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putBundle(java.lang.String,%20android.os.Bundle)>
pub fn[T : IsBundle] Bundle::put_bundle(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_bundle.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_bundle.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putByte", b"(Ljava/lang/String;B)V", false,
)

///|
/// Inserts a byte value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putByte(java.lang.String,%20byte)>
pub fn Bundle::put_byte(self : Bundle, key : String?, value : Byte) -> Unit {
  let args = m_bundle__put_byte.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_byte(1, value)
  m_bundle__put_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_byte.release_args()
}

///|
let m_bundle__put_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putByteArray", b"(Ljava/lang/String;[B)V", false,
)

///|
/// Inserts a byte array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putByteArray(java.lang.String,%20byte[])>
pub fn Bundle::put_byte_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JByteArray?,
) -> Unit {
  let args = m_bundle__put_byte_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_byte_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_byte_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putChar", b"(Ljava/lang/String;C)V", false,
)

///|
/// Inserts a char value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putChar(java.lang.String,%20char)>
pub fn Bundle::put_char(self : Bundle, key : String?, value : UInt16) -> Unit {
  let args = m_bundle__put_char.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_u16(1, value)
  m_bundle__put_char.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_char.release_args()
}

///|
let m_bundle__put_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putCharArray", b"(Ljava/lang/String;[C)V", false,
)

///|
/// Inserts a char array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putCharArray(java.lang.String,%20char[])>
pub fn Bundle::put_char_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JCharArray?,
) -> Unit {
  let args = m_bundle__put_char_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_char_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_char_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putCharSequence", b"(Ljava/lang/String;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Inserts a CharSequence value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putCharSequence(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Bundle::put_char_sequence(
  self : Bundle,
  key : String?,
  value : T,
) -> Unit {
  let args = m_bundle__put_char_sequence.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = value.to_char_sequence()
  args.set_obj(1, held1)
  m_bundle__put_char_sequence.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_char_sequence_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putCharSequenceArray", b"(Ljava/lang/String;[Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Inserts a CharSequence array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putCharSequenceArray(java.lang.String,%20java.lang.CharSequence[])>
pub fn Bundle::put_char_sequence_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit {
  let args = m_bundle__put_char_sequence_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_char_sequence_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_char_sequence_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_char_sequence_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putCharSequenceArrayList", b"(Ljava/lang/String;Ljava/util/ArrayList;)V",
  false,
)

///|
/// Inserts an ArrayList value into the mapping of this Bundle, replacing any existing value for the given key.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/CharSequence;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putCharSequenceArrayList(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Bundle::put_char_sequence_array_list(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_char_sequence_array_list.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_char_sequence_array_list.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_char_sequence_array_list.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putFloat", b"(Ljava/lang/String;F)V", false,
)

///|
/// Inserts a float value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putFloat(java.lang.String,%20float)>
pub fn Bundle::put_float(self : Bundle, key : String?, value : Float) -> Unit {
  let args = m_bundle__put_float.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_f32(1, value)
  m_bundle__put_float.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_float.release_args()
}

///|
let m_bundle__put_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putFloatArray", b"(Ljava/lang/String;[F)V", false,
)

///|
/// Inserts a float array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putFloatArray(java.lang.String,%20float[])>
pub fn Bundle::put_float_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JFloatArray?,
) -> Unit {
  let args = m_bundle__put_float_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_float_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_float_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_integer_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putIntegerArrayList", b"(Ljava/lang/String;Ljava/util/ArrayList;)V",
  false,
)

///|
/// Inserts an ArrayList value into the mapping of this Bundle, replacing any existing value for the given key.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putIntegerArrayList(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Bundle::put_integer_array_list(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_integer_array_list.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_integer_array_list.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_integer_array_list.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putParcelable", b"(Ljava/lang/String;Landroid/os/Parcelable;)V",
  false,
)

///|
/// Inserts a Parcelable value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putParcelable(java.lang.String,%20android.os.Parcelable)>
pub fn[T : IsParcelable] Bundle::put_parcelable(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_parcelable.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_parcelable.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_parcelable.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putParcelableArray", b"(Ljava/lang/String;[Landroid/os/Parcelable;)V",
  false,
)

///|
/// Inserts an array of Parcelable values into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putParcelableArray(java.lang.String,%20android.os.Parcelable[])>
pub fn Bundle::put_parcelable_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JObjectArray[Parcelable]?,
) -> Unit {
  let args = m_bundle__put_parcelable_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_parcelable_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_parcelable_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_parcelable_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putParcelableArrayList", b"(Ljava/lang/String;Ljava/util/ArrayList;)V",
  false,
)

///|
/// Inserts a List of Parcelable values into the mapping of this Bundle, replacing any existing value for the given key.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<+Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putParcelableArrayList(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Bundle::put_parcelable_array_list(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_parcelable_array_list.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_parcelable_array_list.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_parcelable_array_list.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putSerializable", b"(Ljava/lang/String;Ljava/io/Serializable;)V",
  false,
)

///|
/// Inserts a Serializable value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putSerializable(java.lang.String,%20java.io.Serializable)>
pub fn[T : @JavaIo.IsSerializable] Bundle::put_serializable(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_serializable.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_serializable().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_serializable.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_serializable.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putShort", b"(Ljava/lang/String;S)V", false,
)

///|
/// Inserts a short value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putShort(java.lang.String,%20short)>
pub fn Bundle::put_short(self : Bundle, key : String?, value : Int16) -> Unit {
  let args = m_bundle__put_short.borrow_args(2)
  args.set_string_opt(0, key)
  args.set_i16(1, value)
  m_bundle__put_short.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_short.release_args()
}

///|
let m_bundle__put_short_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putShortArray", b"(Ljava/lang/String;[S)V", false,
)

///|
/// Inserts a short array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putShortArray(java.lang.String,%20short[])>
pub fn Bundle::put_short_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JShortArray?,
) -> Unit {
  let args = m_bundle__put_short_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_short_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_short_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putSize", b"(Ljava/lang/String;Landroid/util/Size;)V",
  false,
)

///|
/// Inserts a Size value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putSize(java.lang.String,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] Bundle::put_size(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_size.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_size().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_size.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_size.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_size_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putSizeF", b"(Ljava/lang/String;Landroid/util/SizeF;)V",
  false,
)

///|
/// Inserts a SizeF value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putSizeF(java.lang.String,%20android.util.SizeF)>
pub fn[T : @AndroidUtil.IsSizeF] Bundle::put_size_f(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_size_f.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_size_f().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_size_f.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_size_f.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_sparse_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putSparseParcelableArray", b"(Ljava/lang/String;Landroid/util/SparseArray;)V",
  false,
)

///|
/// Inserts a SparceArray of Parcelable values into the mapping of this Bundle, replacing any existing value for the given key.
/// signature: (Ljava/lang/String;Landroid/util/SparseArray<+Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putSparseParcelableArray(java.lang.String,%20android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] Bundle::put_sparse_parcelable_array(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_sparse_parcelable_array.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sparse_array().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_sparse_parcelable_array.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_sparse_parcelable_array.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__put_string_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"putStringArrayList", b"(Ljava/lang/String;Ljava/util/ArrayList;)V",
  false,
)

///|
/// Inserts an ArrayList value into the mapping of this Bundle, replacing any existing value for the given key.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Bundle#putStringArrayList(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Bundle::put_string_array_list(
  self : Bundle,
  key : String?,
  value : T?,
) -> Unit {
  let args = m_bundle__put_string_array_list.borrow_args(2)
  args.set_string_opt(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_bundle__put_string_array_list.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__put_string_array_list.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_bundle__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Reads the Parcel contents into this Bundle, typically in order for it to be passed through an IBinder connection.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#readFromParcel(android.os.Parcel)>
pub fn[T : IsParcel] Bundle::read_from_parcel(
  self : Bundle,
  parcel : T,
) -> Unit {
  m_bundle__read_from_parcel.invoke_void_obj(
    self.0,
    parcel.as_parcel().as_jobject(),
  )
}

///|
let m_bundle__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"remove", b"(Ljava/lang/String;)V", false,
)

///|
/// Removes any entry with the given key from the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#remove(java.lang.String)>
pub fn Bundle::remove(self : Bundle, key : String) -> Unit {
  let args = m_bundle__remove.borrow_args(1)
  args.set_string(0, key)
  m_bundle__remove.invoke_void(self.0, args)
  args.drop_locals()
  m_bundle__remove.release_args()
}

///|
let m_bundle__set_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"setClassLoader", b"(Ljava/lang/ClassLoader;)V", false,
)

///|
/// Changes the ClassLoader this Bundle uses when instantiating objects.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#setClassLoader(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Bundle::set_class_loader(
  self : Bundle,
  loader : T,
) -> Unit {
  m_bundle__set_class_loader.invoke_void_obj(
    self.0,
    loader.as_class_loader().as_jobject(),
  )
}

///|
let m_bundle__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the `Bundle` that may be suitable for debugging.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#toString()>
pub fn Bundle::to_string_(self : Bundle) -> String? {
  let value = m_bundle__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_bundle__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Bundle", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Writes the Bundle contents to a Parcel, typically in order for it to be passed through an IBinder connection.
/// Docs: <https://developer.android.com/reference/android/os/Bundle#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] Bundle::write_to_parcel(
  self : Bundle,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_bundle__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Bundle::cast(obj : T) -> Bundle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the number of mappings contained in this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#size()>
pub fn Bundle::size(self : Bundle) -> Int32 {
  self.as_base_bundle().size()
}

///|
/// Returns true if the mapping of this Bundle is empty, false otherwise.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#isEmpty()>
pub fn Bundle::is_empty(self : Bundle) -> Bool {
  self.as_base_bundle().is_empty()
}

///|
/// Returns true if the given key is contained in the mapping of this Bundle.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#containsKey(java.lang.String)>
pub fn Bundle::contains_key(self : Bundle, key : String) -> Bool {
  self.as_base_bundle().contains_key(key)
}

///|
/// Returns the entry with the given key as an object.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#get(java.lang.String)>
pub fn Bundle::get(self : Bundle, key : String) -> @JavaLang.Object? {
  self.as_base_bundle().get(key)
}

///|
/// Returns a Set containing the Strings used as keys in this Bundle.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#keySet()>
pub fn Bundle::key_set(self : Bundle) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_base_bundle().key_set()
}

///|
/// Inserts a Boolean value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBoolean(java.lang.String,%20boolean)>
pub fn Bundle::put_boolean(self : Bundle, key : String?, value : Bool) -> Unit {
  self.as_base_bundle().put_boolean(key, value)
}

///|
/// Inserts an int value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putInt(java.lang.String,%20int)>
pub fn Bundle::put_int(self : Bundle, key : String?, value : Int32) -> Unit {
  self.as_base_bundle().put_int(key, value)
}

///|
/// Inserts a long value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLong(java.lang.String,%20long)>
pub fn Bundle::put_long(self : Bundle, key : String?, value : Int64) -> Unit {
  self.as_base_bundle().put_long(key, value)
}

///|
/// Inserts a double value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDouble(java.lang.String,%20double)>
pub fn Bundle::put_double(self : Bundle, key : String?, value : Double) -> Unit {
  self.as_base_bundle().put_double(key, value)
}

///|
/// Inserts a String value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putString(java.lang.String,%20java.lang.String)>
pub fn Bundle::put_string(
  self : Bundle,
  key : String?,
  value : String?,
) -> Unit {
  self.as_base_bundle().put_string(key, value)
}

///|
/// Inserts a boolean array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putBooleanArray(java.lang.String,%20boolean[])>
pub fn Bundle::put_boolean_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JBooleanArray?,
) -> Unit {
  self.as_base_bundle().put_boolean_array(key, value)
}

///|
/// Inserts an int array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putIntArray(java.lang.String,%20int[])>
pub fn Bundle::put_int_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JIntArray?,
) -> Unit {
  self.as_base_bundle().put_int_array(key, value)
}

///|
/// Inserts a long array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putLongArray(java.lang.String,%20long[])>
pub fn Bundle::put_long_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JLongArray?,
) -> Unit {
  self.as_base_bundle().put_long_array(key, value)
}

///|
/// Inserts a double array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putDoubleArray(java.lang.String,%20double[])>
pub fn Bundle::put_double_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JDoubleArray?,
) -> Unit {
  self.as_base_bundle().put_double_array(key, value)
}

///|
/// Inserts a String array value into the mapping of this Bundle, replacing any existing value for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#putStringArray(java.lang.String,%20java.lang.String[])>
pub fn Bundle::put_string_array(
  self : Bundle,
  key : String?,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_base_bundle().put_string_array(key, value)
}

///|
/// Returns the value associated with the given key, or false if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String)>
pub fn Bundle::get_boolean(self : Bundle, key : String) -> Bool {
  self.as_base_bundle().get_boolean(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBoolean(java.lang.String,%20boolean)>
pub fn Bundle::get_boolean_bool(
  self : Bundle,
  key : String,
  default_value : Bool,
) -> Bool {
  self.as_base_bundle().get_boolean_bool(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String)>
pub fn Bundle::get_int(self : Bundle, key : String) -> Int32 {
  self.as_base_bundle().get_int(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getInt(java.lang.String,%20int)>
pub fn Bundle::get_int_int(
  self : Bundle,
  key : String,
  default_value : Int32,
) -> Int32 {
  self.as_base_bundle().get_int_int(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0L if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String)>
pub fn Bundle::get_long(self : Bundle, key : String) -> Int64 {
  self.as_base_bundle().get_long(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLong(java.lang.String,%20long)>
pub fn Bundle::get_long_long(
  self : Bundle,
  key : String,
  default_value : Int64,
) -> Int64 {
  self.as_base_bundle().get_long_long(key, default_value)
}

///|
/// Returns the value associated with the given key, or 0.0 if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String)>
pub fn Bundle::get_double(self : Bundle, key : String) -> Double {
  self.as_base_bundle().get_double(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDouble(java.lang.String,%20double)>
pub fn Bundle::get_double_double(
  self : Bundle,
  key : String,
  default_value : Double,
) -> Double {
  self.as_base_bundle().get_double_double(key, default_value)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String)>
pub fn Bundle::get_string(self : Bundle, key : String?) -> String? {
  self.as_base_bundle().get_string(key)
}

///|
/// Returns the value associated with the given key, or defaultValue if no mapping of the desired type exists for the given key or if a null value is explicitly associated with the given
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getString(java.lang.String,%20java.lang.String)>
pub fn Bundle::get_string_string(
  self : Bundle,
  key : String?,
  default_value : String,
) -> String? {
  self.as_base_bundle().get_string_string(key, default_value)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getBooleanArray(java.lang.String)>
pub fn Bundle::get_boolean_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JBooleanArray? {
  self.as_base_bundle().get_boolean_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getIntArray(java.lang.String)>
pub fn Bundle::get_int_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JIntArray? {
  self.as_base_bundle().get_int_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getLongArray(java.lang.String)>
pub fn Bundle::get_long_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JLongArray? {
  self.as_base_bundle().get_long_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getDoubleArray(java.lang.String)>
pub fn Bundle::get_double_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JDoubleArray? {
  self.as_base_bundle().get_double_array(key)
}

///|
/// Returns the value associated with the given key, or null if no mapping of the desired type exists for the given key or a null value is explicitly associated with the key.
/// Docs: <https://developer.android.com/reference/android/os/BaseBundle#getStringArray(java.lang.String)>
pub fn Bundle::get_string_array(
  self : Bundle,
  key : String?,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_base_bundle().get_string_array(key)
}
