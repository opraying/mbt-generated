/// Container for a message (data and object references) that can be sent through an IBinder.
/// Docs: <https://developer.android.com/reference/android/os/Parcel>
/// java: android.os.Parcel
pub struct Parcel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Parcel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Parcel with from_jobject(obj) {
  Parcel(obj)
}

pub impl @JniRuntime.JavaObject for Parcel with static_class_name() {
  Some(b"android/os/Parcel")
}

pub impl Eq for Parcel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Parcel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Parcel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Parcel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Parcel with Eq::{equal, not_equal}

pub extend Parcel with Hash::{hash_combine, hash}

pub extend Parcel with Show::{output, to_string}

pub impl @debug.Debug for Parcel with to_repr(self) {
  @debug.Repr::opaque_("Parcel", @debug.Repr::literal(self.0.to_string()))
}

pub extend Parcel with @debug.Debug::{to_repr}

pub(open) trait IsParcel {
  as_parcel(Self) -> Parcel
}

pub impl IsParcel for Parcel with as_parcel(self) {
  self
}

pub extend Parcel with IsParcel::{as_parcel}

pub impl @JavaLang.IsObject for Parcel with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Parcel with @JavaLang.IsObject::{as_object}

let f_parcel__string_creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/os/Parcel", b"STRING_CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#STRING_CREATOR>
pub fn Parcel::get_string_creator() -> Parcelable_Creator[@JniRuntime.JObject]? {
  match f_parcel__string_creator.get_static_obj() {
    None => None
    Some(obj) => Some(Parcelable_Creator::from_jobject(obj))
  }
}

let m_parcel__append_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"appendFrom", b"(Landroid/os/Parcel;II)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#appendFrom(android.os.Parcel,%20int,%20int)>
pub fn[T : IsParcel] Parcel::append_from(self : Parcel, parcel : T, offset : Int, length : Int) -> Unit {
  let args = m_parcel__append_from.borrow_args(3)
  let held0 = parcel.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  m_parcel__append_from.invoke_void(self.0, args)
  m_parcel__append_from.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__create_binder_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createBinderArray", b"()[Landroid/os/IBinder;", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createBinderArray()>
pub fn Parcel::create_binder_array(self : Parcel) -> @JniRuntime.JObjectArray[IBinder]? {
  let value = m_parcel__create_binder_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_parcel__create_binder_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createBinderArrayList", b"()Ljava/util/ArrayList;", false)
/// Read and return a new ArrayList containing IBinder objects from the parcel that was written with `#writeBinderList` at the current dataPosition().
/// signature: ()Ljava/util/ArrayList<Landroid/os/IBinder;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createBinderArrayList()>
pub fn Parcel::create_binder_array_list(self : Parcel) -> @JavaUtil.ArrayList[IBinder]? {
  let value = m_parcel__create_binder_array_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

let m_parcel__create_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createBooleanArray", b"()[Z", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createBooleanArray()>
pub fn Parcel::create_boolean_array(self : Parcel) -> @JniRuntime.JBooleanArray? {
  let value = m_parcel__create_boolean_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

let m_parcel__create_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createByteArray", b"()[B", false)
/// Read and return a byte[] object from the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createByteArray()>
pub fn Parcel::create_byte_array(self : Parcel) -> @JniRuntime.JByteArray? {
  let value = m_parcel__create_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_parcel__create_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createCharArray", b"()[C", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createCharArray()>
pub fn Parcel::create_char_array(self : Parcel) -> @JniRuntime.JCharArray? {
  let value = m_parcel__create_char_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

let m_parcel__create_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createDoubleArray", b"()[D", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createDoubleArray()>
pub fn Parcel::create_double_array(self : Parcel) -> @JniRuntime.JDoubleArray? {
  let value = m_parcel__create_double_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

let m_parcel__create_fixed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createFixedArray", b"(Ljava/lang/Class;[I)Ljava/lang/Object;", false)
/// Read and return a new multi-dimensional array from a parcel.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;[I)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createFixedArray(java.lang.Class,%20int[])>
pub fn[T : @JniRuntime.JavaObject] Parcel::create_fixed_array(self : Parcel, cls : @JavaLang.Class[T], dimensions : @JniRuntime.JIntArray) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__create_fixed_array.borrow_args(2)
  let held0 = cls.as_jobject()
  args.set_obj(0, held0)
  let held1 = dimensions.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__create_fixed_array.invoke_obj(self.0, args)
  m_parcel__create_fixed_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn Parcel::create_fixed_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__create_fixed_array_creator_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createFixedArray", b"(Ljava/lang/Class;Landroid/os/Parcelable$Creator;[I)Ljava/lang/Object;", false)
/// Read and return a new multi-dimensional array of typed parcelables from a parcel.
/// signature: <T:Ljava/lang/Object;S::Landroid/os/Parcelable;>(Ljava/lang/Class<TT;>;Landroid/os/Parcelable$Creator<TS;>;[I)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createFixedArray(java.lang.Class,%20android.os.Parcelable.Creator,%20int[])>
pub fn[T : @JniRuntime.JavaObject, W : IsParcelable_Creator] Parcel::create_fixed_array_creator_array_int(self : Parcel, cls : @JavaLang.Class[T], c : W, dimensions : @JniRuntime.JIntArray) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__create_fixed_array_creator_array_int.borrow_args(3)
  let held0 = cls.as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_parcelable_creator().as_jobject()
  args.set_obj(1, held1)
  let held2 = dimensions.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel__create_fixed_array_creator_array_int.invoke_obj(self.0, args)
  m_parcel__create_fixed_array_creator_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn Parcel::create_fixed_array_creator_array_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__create_fixed_array_function_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createFixedArray", b"(Ljava/lang/Class;Ljava/util/function/Function;[I)Ljava/lang/Object;", false)
/// Read and return a new multi-dimensional array of typed interfaces from a parcel.
/// signature: <T:Ljava/lang/Object;S::Landroid/os/IInterface;>(Ljava/lang/Class<TT;>;Ljava/util/function/Function<Landroid/os/IBinder;TS;>;[I)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createFixedArray(java.lang.Class,%20java.util.function.Function,%20int[])>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsFunction] Parcel::create_fixed_array_function_array_int(self : Parcel, cls : @JavaLang.Class[T], as_interface : W, dimensions : @JniRuntime.JIntArray) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__create_fixed_array_function_array_int.borrow_args(3)
  let held0 = cls.as_jobject()
  args.set_obj(0, held0)
  let held1 = as_interface.as_function().as_jobject()
  args.set_obj(1, held1)
  let held2 = dimensions.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel__create_fixed_array_function_array_int.invoke_obj(self.0, args)
  m_parcel__create_fixed_array_function_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn Parcel::create_fixed_array_function_array_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__create_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createFloatArray", b"()[F", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createFloatArray()>
pub fn Parcel::create_float_array(self : Parcel) -> @JniRuntime.JFloatArray? {
  let value = m_parcel__create_float_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

let m_parcel__create_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createIntArray", b"()[I", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createIntArray()>
pub fn Parcel::create_int_array(self : Parcel) -> @JniRuntime.JIntArray? {
  let value = m_parcel__create_int_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

let m_parcel__create_interface_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createInterfaceArray", b"(Ljava/util/function/IntFunction;Ljava/util/function/Function;)[Landroid/os/IInterface;", false)
/// Read and return a new array of T (IInterface) from the parcel.
/// signature: <T::Landroid/os/IInterface;>(Ljava/util/function/IntFunction<[TT;>;Ljava/util/function/Function<Landroid/os/IBinder;TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createInterfaceArray(java.util.function.IntFunction,%20java.util.function.Function)>
pub fn[T] Parcel::create_interface_array(self : Parcel, new_array : @JavaUtilFunction.IntFunction[@JniRuntime.JObject], as_interface : @JavaUtilFunction.Function[IBinder, T]) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__create_interface_array.borrow_args(2)
  let held0 = new_array.as_jobject()
  args.set_obj(0, held0)
  let held1 = as_interface.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__create_interface_array.invoke_obj(self.0, args)
  m_parcel__create_interface_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}
pub fn Parcel::create_interface_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__create_interface_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createInterfaceArrayList", b"(Ljava/util/function/Function;)Ljava/util/ArrayList;", false)
/// Read and return a new ArrayList containing T (IInterface) objects from the parcel that was written with `#writeInterfaceList` at the current dataPosition().
/// signature: <T::Landroid/os/IInterface;>(Ljava/util/function/Function<Landroid/os/IBinder;TT;>;)Ljava/util/ArrayList<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createInterfaceArrayList(java.util.function.Function)>
pub fn[T] Parcel::create_interface_array_list(self : Parcel, as_interface : @JavaUtilFunction.Function[IBinder, T]) -> @JavaUtil.ArrayList[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_parcel__create_interface_array_list.invoke_obj_obj(self.0, as_interface.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}
pub fn Parcel::create_interface_array_list_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__create_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createLongArray", b"()[J", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createLongArray()>
pub fn Parcel::create_long_array(self : Parcel) -> @JniRuntime.JLongArray? {
  let value = m_parcel__create_long_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

let m_parcel__create_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createStringArray", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createStringArray()>
pub fn Parcel::create_string_array(self : Parcel) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_parcel__create_string_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_parcel__create_string_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createStringArrayList", b"()Ljava/util/ArrayList;", false)
/// Read and return a new ArrayList containing String objects from the parcel that was written with `#writeStringList` at the current dataPosition().
/// signature: ()Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createStringArrayList()>
pub fn Parcel::create_string_array_list(self : Parcel) -> @JavaUtil.ArrayList[@JavaLang.JString]? {
  let value = m_parcel__create_string_array_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

let m_parcel__create_typed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createTypedArray", b"(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;", false)
/// Read and return a new array containing a particular object type from the parcel at the current dataPosition().
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcelable$Creator<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createTypedArray(android.os.Parcelable.Creator)>
pub fn[T] Parcel::create_typed_array(self : Parcel, c : Parcelable_Creator[T]) -> @JniRuntime.JObjectArray[T]? {
  let value = m_parcel__create_typed_array.invoke_obj_obj(self.0, c.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_parcel__create_typed_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createTypedArrayList", b"(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;", false)
/// Read and return a new ArrayList containing a particular object type from the parcel that was written with `#writeTypedList` at the current dataPosition().
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcelable$Creator<TT;>;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createTypedArrayList(android.os.Parcelable.Creator)>
pub fn[T] Parcel::create_typed_array_list(self : Parcel, c : Parcelable_Creator[T]) -> @JavaUtil.ArrayList[T]? {
  let value = m_parcel__create_typed_array_list.invoke_obj_obj(self.0, c.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

let m_parcel__create_typed_array_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createTypedArrayMap", b"(Landroid/os/Parcelable$Creator;)Landroid/util/ArrayMap;", false)
/// Read into a new `ArrayMap` with string keys items containing a particular object type that were written with `#writeTypedArrayMap(ArrayMap, int)` at the current dataPosition().
/// signature: <T::Landroid/os/Parcelable;>(Landroid/os/Parcelable$Creator<TT;>;)Landroid/util/ArrayMap<Ljava/lang/String;TT;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createTypedArrayMap(android.os.Parcelable.Creator)>
pub fn[T] Parcel::create_typed_array_map(self : Parcel, creator : Parcelable_Creator[T]) -> @AndroidUtil.ArrayMap[@JavaLang.JString, T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_parcel__create_typed_array_map.invoke_obj_obj(self.0, creator.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.ArrayMap::from_jobject(obj))
  }
}
pub fn Parcel::create_typed_array_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__create_typed_sparse_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"createTypedSparseArray", b"(Landroid/os/Parcelable$Creator;)Landroid/util/SparseArray;", false)
/// Read into a new `SparseArray` items containing a particular object type that were written with `#writeTypedSparseArray(SparseArray, int)` at the current dataPosition().
/// signature: <T::Landroid/os/Parcelable;>(Landroid/os/Parcelable$Creator<TT;>;)Landroid/util/SparseArray<TT;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#createTypedSparseArray(android.os.Parcelable.Creator)>
pub fn[T] Parcel::create_typed_sparse_array(self : Parcel, creator : Parcelable_Creator[T]) -> @AndroidUtil.SparseArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_parcel__create_typed_sparse_array.invoke_obj_obj(self.0, creator.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}
pub fn Parcel::create_typed_sparse_array_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__data_avail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"dataAvail", b"()I", false)
/// Returns the amount of data remaining to be read from the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#dataAvail()>
pub fn Parcel::data_avail(self : Parcel) -> Int {
  let value = m_parcel__data_avail.invoke_i32_0(self.0)
  value
}

let m_parcel__data_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"dataCapacity", b"()I", false)
/// Returns the total amount of space in the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#dataCapacity()>
pub fn Parcel::data_capacity(self : Parcel) -> Int {
  let value = m_parcel__data_capacity.invoke_i32_0(self.0)
  value
}

let m_parcel__data_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"dataPosition", b"()I", false)
/// Returns the current position in the parcel data.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#dataPosition()>
pub fn Parcel::data_position(self : Parcel) -> Int {
  let value = m_parcel__data_position.invoke_i32_0(self.0)
  value
}

let m_parcel__data_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"dataSize", b"()I", false)
/// Returns the total amount of data contained in the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#dataSize()>
pub fn Parcel::data_size(self : Parcel) -> Int {
  let value = m_parcel__data_size.invoke_i32_0(self.0)
  value
}

let m_parcel__enforce_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"enforceInterface", b"(Ljava/lang/String;)V", false)
/// Read the header written by writeInterfaceToken and verify it matches the interface name in question.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#enforceInterface(java.lang.String)>
pub fn Parcel::enforce_interface(self : Parcel, interface_name : String) -> Unit {
  let args = m_parcel__enforce_interface.borrow_args(1)
  args.set_string(0, interface_name)
  m_parcel__enforce_interface.invoke_void(self.0, args)
  args.drop_locals()
  m_parcel__enforce_interface.release_args()
}

let m_parcel__enforce_no_data_avail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"enforceNoDataAvail", b"()V", false)
/// Verify there are no bytes left to be read on the Parcel.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#enforceNoDataAvail()>
pub fn Parcel::enforce_no_data_avail(self : Parcel) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_parcel__enforce_no_data_avail.invoke_void_0(self.0)
}
pub fn Parcel::enforce_no_data_avail_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"finalize", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#finalize()>
pub fn Parcel::finalize(self : Parcel) -> Unit raise @JniRuntime.JniError {
  m_parcel__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

let m_parcel__has_file_descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"hasFileDescriptors", b"()Z", false)
/// Report whether the parcel contains any marshalled file descriptors.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#hasFileDescriptors()>
pub fn Parcel::has_file_descriptors(self : Parcel) -> Bool {
  let value = m_parcel__has_file_descriptors.invoke_bool_0(self.0)
  value
}

let m_parcel__has_file_descriptors_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"hasFileDescriptors", b"(II)Z", false)
/// Report whether the parcel contains any marshalled file descriptors in the range defined by `offset` and `length`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#hasFileDescriptors(int,%20int)>
pub fn Parcel::has_file_descriptors_int_int(self : Parcel, offset : Int, length : Int) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__has_file_descriptors_int_int.borrow_args(2)
  args.set_i32(0, offset)
  args.set_i32(1, length)
  let value = m_parcel__has_file_descriptors_int_int.invoke_bool(self.0, args)
  m_parcel__has_file_descriptors_int_int.release_args()
  value
}
pub fn Parcel::has_file_descriptors_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__marshall : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"marshall", b"()[B", false)
/// Returns the raw bytes of the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#marshall()>
pub fn Parcel::marshall(self : Parcel) -> @JniRuntime.JByteArray? {
  let value = m_parcel__marshall.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_parcel__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"obtain", b"()Landroid/os/Parcel;", true)
/// Retrieve a new Parcel object from the pool.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#obtain()>
pub fn Parcel::obtain() -> Parcel {
  let value = m_parcel__obtain.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Parcel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcel::from_jobject(obj)
  }
}

let m_parcel__obtain_i_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"obtain", b"(Landroid/os/IBinder;)Landroid/os/Parcel;", true)
/// Retrieve a new Parcel object from the pool for use with a specific binder.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#obtain(android.os.IBinder)>
pub fn[T : IsIBinder] Parcel::obtain_i_binder(binder : T) -> Parcel raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_parcel__obtain_i_binder.invoke_static_obj_obj(binder.as_i_binder().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Parcel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcel::from_jobject(obj)
  }
}
pub fn Parcel::obtain_i_binder_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readArray", b"(Ljava/lang/ClassLoader;)[Ljava/lang/Object;", false)
/// Read and return a new Object array from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readArray(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_array(self : Parcel, loader : T?) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_array.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_parcel__read_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readArray", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)[Ljava/lang/Object;", false)
/// Same as `#readArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readArray(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, W : @JavaLang.IsClassLoader] Parcel::read_array_class(self : Parcel, loader : W?, clazz : @JavaLang.Class[T]) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_array_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_array_class.invoke_obj(self.0, args)
  m_parcel__read_array_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}
pub fn Parcel::read_array_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readArrayList", b"(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;", false)
/// Read and return a new ArrayList object from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readArrayList(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_array_list(self : Parcel, loader : T?) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_array_list.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

let m_parcel__read_array_list_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readArrayList", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/util/ArrayList;", false)
/// Same as `#readArrayList(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readArrayList(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @JavaLang.IsClass] Parcel::read_array_list_class(self : Parcel, loader : T0?, clazz : T1) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_array_list_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_array_list_class.invoke_obj(self.0, args)
  m_parcel__read_array_list_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}
pub fn Parcel::read_array_list_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_binder_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBinderArray", b"([Landroid/os/IBinder;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBinderArray(android.os.IBinder[])>
pub fn Parcel::read_binder_array(self : Parcel, val : @JniRuntime.JObjectArray[IBinder]) -> Unit {
  m_parcel__read_binder_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_binder_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBinderList", b"(Ljava/util/List;)V", false)
/// Read into the given List items IBinder objects that were written with `#writeBinderList` at the current dataPosition().
/// signature: (Ljava/util/List<Landroid/os/IBinder;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBinderList(java.util.List)>
pub fn[T : @JavaUtil.IsList] Parcel::read_binder_list(self : Parcel, list : T) -> Unit {
  m_parcel__read_binder_list.invoke_void_obj(self.0, list.as_list().as_jobject())
}

let m_parcel__read_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBlob", b"()[B", false)
/// Read a blob of data from the parcel and return it as a byte array.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBlob()>
pub fn Parcel::read_blob(self : Parcel) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_parcel__read_blob.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}
pub fn Parcel::read_blob_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBoolean", b"()Z", false)
/// Read a boolean value from the parcel at the current dataPosition().
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBoolean()>
pub fn Parcel::read_boolean(self : Parcel) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_parcel__read_boolean.invoke_bool_0(self.0)
  value
}
pub fn Parcel::read_boolean_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__read_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBooleanArray", b"([Z)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBooleanArray(boolean[])>
pub fn Parcel::read_boolean_array(self : Parcel, val : @JniRuntime.JBooleanArray) -> Unit {
  m_parcel__read_boolean_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBundle", b"()Landroid/os/Bundle;", false)
/// Read and return a new Bundle object from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBundle()>
pub fn Parcel::read_bundle(self : Parcel) -> Bundle? {
  let value = m_parcel__read_bundle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

let m_parcel__read_bundle_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readBundle", b"(Ljava/lang/ClassLoader;)Landroid/os/Bundle;", false)
/// Read and return a new Bundle object from the parcel at the current dataPosition(), using the given class loader to initialize the class loader of the Bundle for later retrieval of Parcelable
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readBundle(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_bundle_class_loader(self : Parcel, loader : T?) -> Bundle? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_bundle_class_loader.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

let m_parcel__read_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readByte", b"()B", false)
/// Read a byte value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readByte()>
pub fn Parcel::read_byte(self : Parcel) -> Byte {
  let value = m_parcel__read_byte.invoke_byte_0(self.0)
  value
}

let m_parcel__read_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readByteArray", b"([B)V", false)
/// Read a byte[] object from the parcel and copy it into the given byte array.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readByteArray(byte[])>
pub fn Parcel::read_byte_array(self : Parcel, val : @JniRuntime.JByteArray) -> Unit {
  m_parcel__read_byte_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readCharArray", b"([C)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readCharArray(char[])>
pub fn Parcel::read_char_array(self : Parcel, val : @JniRuntime.JCharArray) -> Unit {
  m_parcel__read_char_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readDouble", b"()D", false)
/// Read a double precision floating point value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readDouble()>
pub fn Parcel::read_double(self : Parcel) -> Double {
  let value = m_parcel__read_double.invoke_f64_0(self.0)
  value
}

let m_parcel__read_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readDoubleArray", b"([D)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readDoubleArray(double[])>
pub fn Parcel::read_double_array(self : Parcel, val : @JniRuntime.JDoubleArray) -> Unit {
  m_parcel__read_double_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readException", b"()V", false)
/// Special function for reading an exception result from the header of a parcel, to be used after receiving the result of a transaction.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readException()>
pub fn Parcel::read_exception(self : Parcel) -> Unit {
  m_parcel__read_exception.invoke_void_0(self.0)
}

let m_parcel__read_exception_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readException", b"(ILjava/lang/String;)V", false)
/// Throw an exception with the given message.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readException(int,%20java.lang.String)>
pub fn Parcel::read_exception_int_string(self : Parcel, code : Int, msg : String) -> Unit {
  let args = m_parcel__read_exception_int_string.borrow_args(2)
  args.set_i32(0, code)
  args.set_string(1, msg)
  m_parcel__read_exception_int_string.invoke_void(self.0, args)
  args.drop_locals()
  m_parcel__read_exception_int_string.release_args()
}

let m_parcel__read_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFileDescriptor", b"()Landroid/os/ParcelFileDescriptor;", false)
/// Read a FileDescriptor from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFileDescriptor()>
pub fn Parcel::read_file_descriptor(self : Parcel) -> ParcelFileDescriptor? {
  let value = m_parcel__read_file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

let m_parcel__read_fixed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFixedArray", b"(Ljava/lang/Object;)V", false)
/// Read a new multi-dimensional array from a parcel.
/// signature: <T:Ljava/lang/Object;>(TT;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFixedArray(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Parcel::read_fixed_array(self : Parcel, val : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_parcel__read_fixed_array.invoke_void_obj(self.0, val.as_jobject())
}
pub fn Parcel::read_fixed_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_fixed_array_creator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFixedArray", b"(Ljava/lang/Object;Landroid/os/Parcelable$Creator;)V", false)
/// Read a new multi-dimensional array of typed parcelables from a parcel.
/// signature: <T:Ljava/lang/Object;S::Landroid/os/Parcelable;>(TT;Landroid/os/Parcelable$Creator<TS;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFixedArray(java.lang.Object,%20android.os.Parcelable.Creator)>
pub fn[T : @JniRuntime.JavaObject, W : IsParcelable_Creator] Parcel::read_fixed_array_creator(self : Parcel, val : T, c : W) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_fixed_array_creator.borrow_args(2)
  let held0 = val.as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_parcelable_creator().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_fixed_array_creator.invoke_void(self.0, args)
  m_parcel__read_fixed_array_creator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Parcel::read_fixed_array_creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_fixed_array_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFixedArray", b"(Ljava/lang/Object;Ljava/util/function/Function;)V", false)
/// Read a new multi-dimensional array of typed interfaces from a parcel.
/// signature: <T:Ljava/lang/Object;S::Landroid/os/IInterface;>(TT;Ljava/util/function/Function<Landroid/os/IBinder;TS;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFixedArray(java.lang.Object,%20java.util.function.Function)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtilFunction.IsFunction] Parcel::read_fixed_array_function(self : Parcel, val : T, as_interface : W) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_fixed_array_function.borrow_args(2)
  let held0 = val.as_jobject()
  args.set_obj(0, held0)
  let held1 = as_interface.as_function().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_fixed_array_function.invoke_void(self.0, args)
  m_parcel__read_fixed_array_function.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Parcel::read_fixed_array_function_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFloat", b"()F", false)
/// Read a floating point value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFloat()>
pub fn Parcel::read_float(self : Parcel) -> Float {
  let value = m_parcel__read_float.invoke_f32_0(self.0)
  value
}

let m_parcel__read_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readFloatArray", b"([F)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readFloatArray(float[])>
pub fn Parcel::read_float_array(self : Parcel, val : @JniRuntime.JFloatArray) -> Unit {
  m_parcel__read_float_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_hash_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readHashMap", b"(Ljava/lang/ClassLoader;)Ljava/util/HashMap;", false)
/// Please use `#readBundle(ClassLoader)` instead (whose data must have been written with `#writeBundle`.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readHashMap(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_hash_map(self : Parcel, loader : T?) -> @JavaUtil.HashMap[@JniRuntime.JObject, @JniRuntime.JObject]? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_hash_map.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}

let m_parcel__read_hash_map_class_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readHashMap", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;", false)
/// Same as `#readHashMap(ClassLoader)` but accepts `clazzKey` and `clazzValue` parameter as the types required for each key and value pair.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<+TK;>;Ljava/lang/Class<+TV;>;)Ljava/util/HashMap<TK;TV;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readHashMap(java.lang.ClassLoader,%20java.lang.Class,%20java.lang.Class)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @JavaLang.IsClass, T2 : @JavaLang.IsClass] Parcel::read_hash_map_class_class(self : Parcel, loader : T0?, clazz_key : T1, clazz_value : T2) -> @JavaUtil.HashMap[@JniRuntime.JObject, @JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_hash_map_class_class.borrow_args(3)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz_key.as_class().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz_value.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel__read_hash_map_class_class.invoke_obj(self.0, args)
  m_parcel__read_hash_map_class_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}
pub fn Parcel::read_hash_map_class_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readInt", b"()I", false)
/// Read an integer value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readInt()>
pub fn Parcel::read_int(self : Parcel) -> Int {
  let value = m_parcel__read_int.invoke_i32_0(self.0)
  value
}

let m_parcel__read_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readIntArray", b"([I)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readIntArray(int[])>
pub fn Parcel::read_int_array(self : Parcel, val : @JniRuntime.JIntArray) -> Unit {
  m_parcel__read_int_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_interface_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readInterfaceArray", b"([Landroid/os/IInterface;Ljava/util/function/Function;)V", false)
/// Read an array of T (IInterface) from a parcel.
/// signature: <T::Landroid/os/IInterface;>([TT;Ljava/util/function/Function<Landroid/os/IBinder;TT;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readInterfaceArray(android.os.IInterface[],%20java.util.function.Function)>
pub fn[W : @JavaUtilFunction.IsFunction] Parcel::read_interface_array(self : Parcel, val : @JniRuntime.JObjectArray[IInterface], as_interface : W) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_interface_array.borrow_args(2)
  let held0 = val.as_jobject()
  args.set_obj(0, held0)
  let held1 = as_interface.as_function().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_interface_array.invoke_void(self.0, args)
  m_parcel__read_interface_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Parcel::read_interface_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_interface_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readInterfaceList", b"(Ljava/util/List;Ljava/util/function/Function;)V", false)
/// Read into the given List items IInterface objects that were written with `#writeInterfaceList` at the current dataPosition().
/// signature: <T::Landroid/os/IInterface;>(Ljava/util/List<TT;>;Ljava/util/function/Function<Landroid/os/IBinder;TT;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readInterfaceList(java.util.List,%20java.util.function.Function)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtilFunction.IsFunction] Parcel::read_interface_list(self : Parcel, list : T0, as_interface : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_interface_list.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = as_interface.as_function().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_interface_list.invoke_void(self.0, args)
  m_parcel__read_interface_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn Parcel::read_interface_list_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readList", b"(Ljava/util/List;Ljava/lang/ClassLoader;)V", false)
/// Read into an existing List object from the parcel at the current dataPosition(), using the given class loader to load any enclosed Parcelables.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readList(java.util.List,%20java.lang.ClassLoader)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaLang.IsClassLoader] Parcel::read_list(self : Parcel, out_val : T0, loader : T1?) -> Unit {
  let args = m_parcel__read_list.borrow_args(2)
  let held0 = out_val.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  m_parcel__read_list.invoke_void(self.0, args)
  m_parcel__read_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_parcel__read_list_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readList", b"(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V", false)
/// Same as `#readList(List, ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<-TT;>;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readList(java.util.List,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaLang.IsClassLoader, T2 : @JavaLang.IsClass] Parcel::read_list_class(self : Parcel, out_val : T0, loader : T1?, clazz : T2) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_list_class.borrow_args(3)
  let held0 = out_val.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  m_parcel__read_list_class.invoke_void(self.0, args)
  m_parcel__read_list_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}
pub fn Parcel::read_list_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readLong", b"()J", false)
/// Read a long integer value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readLong()>
pub fn Parcel::read_long(self : Parcel) -> Int64 {
  let value = m_parcel__read_long.invoke_i64_0(self.0)
  value
}

let m_parcel__read_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readLongArray", b"([J)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readLongArray(long[])>
pub fn Parcel::read_long_array(self : Parcel, val : @JniRuntime.JLongArray) -> Unit {
  m_parcel__read_long_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readMap", b"(Ljava/util/Map;Ljava/lang/ClassLoader;)V", false)
/// Please use `#readBundle(ClassLoader)` instead (whose data must have been written with `#writeBundle`.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readMap(java.util.Map,%20java.lang.ClassLoader)>
pub fn[T0 : @JavaUtil.IsMap, T1 : @JavaLang.IsClassLoader] Parcel::read_map(self : Parcel, out_val : T0, loader : T1?) -> Unit {
  let args = m_parcel__read_map.borrow_args(2)
  let held0 = out_val.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  m_parcel__read_map.invoke_void(self.0, args)
  m_parcel__read_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_parcel__read_map_class_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readMap", b"(Ljava/util/Map;Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V", false)
/// Same as `#readMap(Map, ClassLoader)` but accepts `clazzKey` and `clazzValue` parameter as the types required for each key and value pair.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/util/Map<-TK;-TV;>;Ljava/lang/ClassLoader;Ljava/lang/Class<TK;>;Ljava/lang/Class<TV;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readMap(java.util.Map,%20java.lang.ClassLoader,%20java.lang.Class,%20java.lang.Class)>
pub fn[T0 : @JavaUtil.IsMap, T1 : @JavaLang.IsClassLoader, T2 : @JavaLang.IsClass, T3 : @JavaLang.IsClass] Parcel::read_map_class_class(self : Parcel, out_val : T0, loader : T1?, clazz_key : T2, clazz_value : T3) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_map_class_class.borrow_args(4)
  let held0 = out_val.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = clazz_key.as_class().as_jobject()
  args.set_obj(2, held2)
  let held3 = clazz_value.as_class().as_jobject()
  args.set_obj(3, held3)
  m_parcel__read_map_class_class.invoke_void(self.0, args)
  m_parcel__read_map_class_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}
pub fn Parcel::read_map_class_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelable", b"(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;", false)
/// Read and return a new Parcelable from the parcel.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/ClassLoader;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelable(java.lang.ClassLoader)>
pub fn[W : @JavaLang.IsClassLoader] Parcel::read_parcelable(self : Parcel, loader : W?) -> Parcelable? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_parcelable.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(Parcelable::from_jobject(obj))
  }
}

let m_parcel__read_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableArray", b"(Ljava/lang/ClassLoader;)[Landroid/os/Parcelable;", false)
/// Read and return a new Parcelable array from the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableArray(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_parcelable_array(self : Parcel, loader : T?) -> @JniRuntime.JObjectArray[Parcelable]? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_parcelable_array.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

let m_parcel__read_parcelable_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableArray", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)[Ljava/lang/Object;", false)
/// Same as `#readParcelableArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableArray(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, W : @JavaLang.IsClassLoader] Parcel::read_parcelable_array_class(self : Parcel, loader : W?, clazz : @JavaLang.Class[T]) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_parcelable_array_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_parcelable_array_class.invoke_obj(self.0, args)
  m_parcel__read_parcelable_array_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}
pub fn Parcel::read_parcelable_array_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_parcelable_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelable", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;", false)
/// Same as `#readParcelable(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelable(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaLang.IsClassLoader] Parcel::read_parcelable_class(self : Parcel, loader : W?, clazz : @JavaLang.Class[T]) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_parcelable_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_parcelable_class.invoke_obj(self.0, args)
  m_parcel__read_parcelable_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn Parcel::read_parcelable_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_parcelable_creator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableCreator", b"(Ljava/lang/ClassLoader;)Landroid/os/Parcelable$Creator;", false)
/// Read and return a Parcelable.Creator from the parcel.
/// signature: (Ljava/lang/ClassLoader;)Landroid/os/Parcelable$Creator<*>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableCreator(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_parcelable_creator(self : Parcel, loader : T?) -> Parcelable_Creator[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_parcelable_creator.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(Parcelable_Creator::from_jobject(obj))
  }
}
pub fn Parcel::read_parcelable_creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_parcel__read_parcelable_creator_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableCreator", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/os/Parcelable$Creator;", false)
/// Same as `#readParcelableCreator(ClassLoader)` but accepts `clazz` parameter as the required type.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)Landroid/os/Parcelable$Creator<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableCreator(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, W : @JavaLang.IsClassLoader] Parcel::read_parcelable_creator_class(self : Parcel, loader : W?, clazz : @JavaLang.Class[T]) -> Parcelable_Creator[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_parcelable_creator_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_parcelable_creator_class.invoke_obj(self.0, args)
  m_parcel__read_parcelable_creator_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Parcelable_Creator::from_jobject(obj))
  }
}
pub fn Parcel::read_parcelable_creator_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_parcelable_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableList", b"(Ljava/util/List;Ljava/lang/ClassLoader;)Ljava/util/List;", false)
/// Read the list of `Parcelable` objects at the current data position into the given `list`.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/util/List<TT;>;Ljava/lang/ClassLoader;)Ljava/util/List<TT;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableList(java.util.List,%20java.lang.ClassLoader)>
pub fn[T, W : @JavaLang.IsClassLoader] Parcel::read_parcelable_list(self : Parcel, list : @JavaUtil.List[T], cl : W?) -> @JavaUtil.List[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_parcel__read_parcelable_list.borrow_args(2)
  let held0 = list.as_jobject()
  args.set_obj(0, held0)
  let held1 = match cl {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_parcel__read_parcelable_list.invoke_obj(self.0, args)
  m_parcel__read_parcelable_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn Parcel::read_parcelable_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__read_parcelable_list_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readParcelableList", b"(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/util/List;", false)
/// Same as `#readParcelableList(List, ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<TT;>;Ljava/lang/ClassLoader;Ljava/lang/Class<+TT;>;)Ljava/util/List<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readParcelableList(java.util.List,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, T1 : @JavaLang.IsClassLoader, T2 : @JavaLang.IsClass] Parcel::read_parcelable_list_class(self : Parcel, list : @JavaUtil.List[T], cl : T1?, clazz : T2) -> @JavaUtil.List[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_parcelable_list_class.borrow_args(3)
  let held0 = list.as_jobject()
  args.set_obj(0, held0)
  let held1 = match cl {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel__read_parcelable_list_class.invoke_obj(self.0, args)
  m_parcel__read_parcelable_list_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn Parcel::read_parcelable_list_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readPersistableBundle", b"()Landroid/os/PersistableBundle;", false)
/// Read and return a new Bundle object from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readPersistableBundle()>
pub fn Parcel::read_persistable_bundle(self : Parcel) -> PersistableBundle? {
  let value = m_parcel__read_persistable_bundle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PersistableBundle::from_jobject(obj))
  }
}

let m_parcel__read_persistable_bundle_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readPersistableBundle", b"(Ljava/lang/ClassLoader;)Landroid/os/PersistableBundle;", false)
/// Read and return a new Bundle object from the parcel at the current dataPosition(), using the given class loader to initialize the class loader of the Bundle for later retrieval of Parcelable
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readPersistableBundle(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_persistable_bundle_class_loader(self : Parcel, loader : T?) -> PersistableBundle? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_persistable_bundle_class_loader.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(PersistableBundle::from_jobject(obj))
  }
}

let m_parcel__read_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSerializable", b"()Ljava/io/Serializable;", false)
/// Read and return a new Serializable object from the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSerializable()>
pub fn Parcel::read_serializable(self : Parcel) -> @JavaIo.Serializable? {
  let value = m_parcel__read_serializable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.Serializable::from_jobject(obj))
  }
}

let m_parcel__read_serializable_class_loader_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSerializable", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;", false)
/// Same as `#readSerializable()` but accepts `loader` and `clazz` parameters.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSerializable(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaLang.IsClassLoader] Parcel::read_serializable_class_loader_class(self : Parcel, loader : W?, clazz : @JavaLang.Class[T]) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_serializable_class_loader_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_serializable_class_loader_class.invoke_obj(self.0, args)
  m_parcel__read_serializable_class_loader_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn Parcel::read_serializable_class_loader_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSize", b"()Landroid/util/Size;", false)
/// Read a Size from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSize()>
pub fn Parcel::read_size(self : Parcel) -> @AndroidUtil.Size {
  let value = m_parcel__read_size.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Size::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Size::from_jobject(obj)
  }
}

let m_parcel__read_size_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSizeF", b"()Landroid/util/SizeF;", false)
/// Read a SizeF from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSizeF()>
pub fn Parcel::read_size_f(self : Parcel) -> @AndroidUtil.SizeF {
  let value = m_parcel__read_size_f.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.SizeF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.SizeF::from_jobject(obj)
  }
}

let m_parcel__read_sparse_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSparseArray", b"(Ljava/lang/ClassLoader;)Landroid/util/SparseArray;", false)
/// Read and return a new SparseArray object from the parcel at the current dataPosition().
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;)Landroid/util/SparseArray<TT;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSparseArray(java.lang.ClassLoader)>
pub fn[W : @JavaLang.IsClassLoader] Parcel::read_sparse_array(self : Parcel, loader : W?) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_sparse_array.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

let m_parcel__read_sparse_array_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSparseArray", b"(Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/util/SparseArray;", false)
/// Same as `#readSparseArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/ClassLoader;Ljava/lang/Class<+TT;>;)Landroid/util/SparseArray<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSparseArray(java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @JavaLang.IsClass] Parcel::read_sparse_array_class(self : Parcel, loader : T0?, clazz : T1) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__read_sparse_array_class.borrow_args(2)
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel__read_sparse_array_class.invoke_obj(self.0, args)
  m_parcel__read_sparse_array_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}
pub fn Parcel::read_sparse_array_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__read_sparse_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readSparseBooleanArray", b"()Landroid/util/SparseBooleanArray;", false)
/// Read and return a new SparseBooleanArray object from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readSparseBooleanArray()>
pub fn Parcel::read_sparse_boolean_array(self : Parcel) -> @AndroidUtil.SparseBooleanArray? {
  let value = m_parcel__read_sparse_boolean_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseBooleanArray::from_jobject(obj))
  }
}

let m_parcel__read_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readString", b"()Ljava/lang/String;", false)
/// Read a string value from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readString()>
pub fn Parcel::read_string(self : Parcel) -> String? {
  let value = m_parcel__read_string.invoke_string_0(self.0)
  value
}

let m_parcel__read_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readStringArray", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readStringArray(java.lang.String[])>
pub fn Parcel::read_string_array(self : Parcel, val : @JniRuntime.JObjectArray[@JavaLang.JString]) -> Unit {
  m_parcel__read_string_array.invoke_void_obj(self.0, val.as_jobject())
}

let m_parcel__read_string_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readStringList", b"(Ljava/util/List;)V", false)
/// Read into the given List items String objects that were written with `#writeStringList` at the current dataPosition().
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readStringList(java.util.List)>
pub fn[T : @JavaUtil.IsList] Parcel::read_string_list(self : Parcel, list : T) -> Unit {
  m_parcel__read_string_list.invoke_void_obj(self.0, list.as_list().as_jobject())
}

let m_parcel__read_strong_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readStrongBinder", b"()Landroid/os/IBinder;", false)
/// Read an object from the parcel at the current dataPosition().
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readStrongBinder()>
pub fn Parcel::read_strong_binder(self : Parcel) -> IBinder? {
  let value = m_parcel__read_strong_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IBinder::from_jobject(obj))
  }
}

let m_parcel__read_typed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readTypedArray", b"([Ljava/lang/Object;Landroid/os/Parcelable$Creator;)V", false)
/// signature: <T:Ljava/lang/Object;>([TT;Landroid/os/Parcelable$Creator<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readTypedArray(java.lang.Object[],%20android.os.Parcelable.Creator)>
pub fn[W : IsParcelable_Creator] Parcel::read_typed_array(self : Parcel, val : @JniRuntime.JObjectArray[@JavaLang.Object], c : W) -> Unit {
  let args = m_parcel__read_typed_array.borrow_args(2)
  let held0 = val.as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_parcelable_creator().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_typed_array.invoke_void(self.0, args)
  m_parcel__read_typed_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_parcel__read_typed_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readTypedList", b"(Ljava/util/List;Landroid/os/Parcelable$Creator;)V", false)
/// Read into the given List items containing a particular object type that were written with `#writeTypedList` at the current dataPosition().
/// signature: <T:Ljava/lang/Object;>(Ljava/util/List<TT;>;Landroid/os/Parcelable$Creator<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readTypedList(java.util.List,%20android.os.Parcelable.Creator)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsParcelable_Creator] Parcel::read_typed_list(self : Parcel, list : T0, c : T1) -> Unit {
  let args = m_parcel__read_typed_list.borrow_args(2)
  let held0 = list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_parcelable_creator().as_jobject()
  args.set_obj(1, held1)
  m_parcel__read_typed_list.invoke_void(self.0, args)
  m_parcel__read_typed_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_parcel__read_typed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readTypedObject", b"(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;", false)
/// Read and return a typed Parcelable object from a parcel.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcelable$Creator<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readTypedObject(android.os.Parcelable.Creator)>
pub fn[T : @JniRuntime.JavaObject] Parcel::read_typed_object(self : Parcel, c : Parcelable_Creator[T]) -> T? {
  let value = m_parcel__read_typed_object.invoke_obj_obj(self.0, c.as_jobject())
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

let m_parcel__read_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"readValue", b"(Ljava/lang/ClassLoader;)Ljava/lang/Object;", false)
/// Read a typed object from a parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#readValue(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Parcel::read_value(self : Parcel, loader : T?) -> @JavaLang.Object? {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  let value = m_parcel__read_value.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_parcel__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"recycle", b"()V", false)
/// Put a Parcel object back into the pool.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#recycle()>
pub fn Parcel::recycle(self : Parcel) -> Unit {
  m_parcel__recycle.invoke_void_0(self.0)
}

let m_parcel__set_data_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"setDataCapacity", b"(I)V", false)
/// Change the capacity (current available space) of the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#setDataCapacity(int)>
pub fn Parcel::set_data_capacity(self : Parcel, size : Int) -> Unit {
  m_parcel__set_data_capacity.invoke_void_i32(self.0, size)
}

let m_parcel__set_data_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"setDataPosition", b"(I)V", false)
/// Move the current read/write position in the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#setDataPosition(int)>
pub fn Parcel::set_data_position(self : Parcel, pos : Int) -> Unit {
  m_parcel__set_data_position.invoke_void_i32(self.0, pos)
}

let m_parcel__set_data_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"setDataSize", b"(I)V", false)
/// Change the amount of data in the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#setDataSize(int)>
pub fn Parcel::set_data_size(self : Parcel, size : Int) -> Unit {
  m_parcel__set_data_size.invoke_void_i32(self.0, size)
}

let m_parcel__set_propagate_allow_blocking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"setPropagateAllowBlocking", b"()V", false)
/// This method is used by the AIDL compiler for system components.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#setPropagateAllowBlocking()>
pub fn Parcel::set_propagate_allow_blocking(self : Parcel) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_parcel__set_propagate_allow_blocking.invoke_void_0(self.0)
}
pub fn Parcel::set_propagate_allow_blocking_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__unmarshall : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"unmarshall", b"([BII)V", false)
/// Fills the raw bytes of this Parcel with the supplied data.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#unmarshall(byte[],%20int,%20int)>
pub fn Parcel::unmarshall(self : Parcel, data : @JniRuntime.JByteArray, offset : Int, length : Int) -> Unit {
  let args = m_parcel__unmarshall.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  m_parcel__unmarshall.invoke_void(self.0, args)
  m_parcel__unmarshall.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeArray", b"([Ljava/lang/Object;)V", false)
/// Flatten an Object array into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeArray(java.lang.Object[])>
pub fn Parcel::write_array(self : Parcel, val : @JniRuntime.JObjectArray[@JavaLang.Object]?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_binder_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBinderArray", b"([Landroid/os/IBinder;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBinderArray(android.os.IBinder[])>
pub fn Parcel::write_binder_array(self : Parcel, val : @JniRuntime.JObjectArray[IBinder]?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_binder_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_binder_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBinderList", b"(Ljava/util/List;)V", false)
/// Flatten a List containing IBinder objects into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: (Ljava/util/List<Landroid/os/IBinder;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBinderList(java.util.List)>
pub fn[T : @JavaUtil.IsList] Parcel::write_binder_list(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_parcel__write_binder_list.invoke_void_obj(self.0, held0)
}

let m_parcel__write_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBlob", b"([B)V", false)
/// Write a blob of data into the parcel at the current `#dataPosition`, growing `#dataCapacity` if needed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBlob(byte[])>
pub fn Parcel::write_blob(self : Parcel, b : @JniRuntime.JByteArray?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_blob.invoke_void_obj(self.0, held0)
}
pub fn Parcel::write_blob_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__write_blob_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBlob", b"([BII)V", false)
/// Write a blob of data into the parcel at the current `#dataPosition`, growing `#dataCapacity` if needed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBlob(byte[],%20int,%20int)>
pub fn Parcel::write_blob_int_int(self : Parcel, b : @JniRuntime.JByteArray?, offset : Int, len : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__write_blob_int_int.borrow_args(3)
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  m_parcel__write_blob_int_int.invoke_void(self.0, args)
  m_parcel__write_blob_int_int.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn Parcel::write_blob_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBoolean", b"(Z)V", false)
/// Write a boolean value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBoolean(boolean)>
pub fn Parcel::write_boolean(self : Parcel, val : Bool) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_parcel__write_boolean.invoke_void_bool(self.0, val)
}
pub fn Parcel::write_boolean_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__write_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBooleanArray", b"([Z)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBooleanArray(boolean[])>
pub fn Parcel::write_boolean_array(self : Parcel, val : @JniRuntime.JBooleanArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_boolean_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeBundle", b"(Landroid/os/Bundle;)V", false)
/// Flatten a Bundle into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeBundle(android.os.Bundle)>
pub fn[T : IsBundle] Parcel::write_bundle(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_parcel__write_bundle.invoke_void_obj(self.0, held0)
}

let m_parcel__write_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeByte", b"(B)V", false)
/// Write a byte value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeByte(byte)>
pub fn Parcel::write_byte(self : Parcel, val : Byte) -> Unit {
  let args = m_parcel__write_byte.borrow_args(1)
  args.set_byte(0, val)
  m_parcel__write_byte.invoke_void(self.0, args)
  m_parcel__write_byte.release_args()
}

let m_parcel__write_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeByteArray", b"([B)V", false)
/// Write a byte array into the parcel at the current `#dataPosition`, growing `#dataCapacity` if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeByteArray(byte[])>
pub fn Parcel::write_byte_array(self : Parcel, b : @JniRuntime.JByteArray?) -> Unit {
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_byte_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeByteArray", b"([BII)V", false)
/// Write a byte array into the parcel at the current `#dataPosition`, growing `#dataCapacity` if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeByteArray(byte[],%20int,%20int)>
pub fn Parcel::write_byte_array_int_int(self : Parcel, b : @JniRuntime.JByteArray?, offset : Int, len : Int) -> Unit {
  let args = m_parcel__write_byte_array_int_int.borrow_args(3)
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  m_parcel__write_byte_array_int_int.invoke_void(self.0, args)
  m_parcel__write_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeCharArray", b"([C)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeCharArray(char[])>
pub fn Parcel::write_char_array(self : Parcel, val : @JniRuntime.JCharArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_char_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeDouble", b"(D)V", false)
/// Write a double precision floating point value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeDouble(double)>
pub fn Parcel::write_double(self : Parcel, val : Double) -> Unit {
  m_parcel__write_double.invoke_void_f64(self.0, val)
}

let m_parcel__write_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeDoubleArray", b"([D)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeDoubleArray(double[])>
pub fn Parcel::write_double_array(self : Parcel, val : @JniRuntime.JDoubleArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_double_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeException", b"(Ljava/lang/Exception;)V", false)
/// Special function for writing an exception result at the header of a parcel, to be used when returning an exception from a transaction.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] Parcel::write_exception(self : Parcel, e : T) -> Unit {
  m_parcel__write_exception.invoke_void_obj(self.0, e.as_exception().as_jobject())
}

let m_parcel__write_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeFileDescriptor", b"(Ljava/io/FileDescriptor;)V", false)
/// Write a FileDescriptor into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeFileDescriptor(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] Parcel::write_file_descriptor(self : Parcel, val : T) -> Unit {
  m_parcel__write_file_descriptor.invoke_void_obj(self.0, val.as_file_descriptor().as_jobject())
}

let m_parcel__write_fixed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeFixedArray", b"(Ljava/lang/Object;I[I)V", false)
/// Flatten a homogeneous multi-dimensional array with fixed-size.
/// signature: <T:Ljava/lang/Object;>(TT;I[I)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeFixedArray(java.lang.Object,%20int,%20int[])>
pub fn[T : @JniRuntime.JavaObject] Parcel::write_fixed_array(self : Parcel, val : T?, parcelable_flags : Int, dimensions : @JniRuntime.JIntArray) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_parcel__write_fixed_array.borrow_args(3)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  let held2 = dimensions.as_jobject()
  args.set_obj(2, held2)
  m_parcel__write_fixed_array.invoke_void(self.0, args)
  m_parcel__write_fixed_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}
pub fn Parcel::write_fixed_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__write_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeFloat", b"(F)V", false)
/// Write a floating point value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeFloat(float)>
pub fn Parcel::write_float(self : Parcel, val : Float) -> Unit {
  m_parcel__write_float.invoke_void_f32(self.0, val)
}

let m_parcel__write_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeFloatArray", b"([F)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeFloatArray(float[])>
pub fn Parcel::write_float_array(self : Parcel, val : @JniRuntime.JFloatArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_float_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeInt", b"(I)V", false)
/// Write an integer value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeInt(int)>
pub fn Parcel::write_int(self : Parcel, val : Int) -> Unit {
  m_parcel__write_int.invoke_void_i32(self.0, val)
}

let m_parcel__write_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeIntArray", b"([I)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeIntArray(int[])>
pub fn Parcel::write_int_array(self : Parcel, val : @JniRuntime.JIntArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_int_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_interface_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeInterfaceArray", b"([Landroid/os/IInterface;)V", false)
/// Flatten a homogeneous array containing an IInterface type into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/IInterface;>([TT;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeInterfaceArray(android.os.IInterface[])>
pub fn Parcel::write_interface_array(self : Parcel, val : @JniRuntime.JObjectArray[IInterface]?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_interface_array.invoke_void_obj(self.0, held0)
}
pub fn Parcel::write_interface_array_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__write_interface_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeInterfaceList", b"(Ljava/util/List;)V", false)
/// Flatten a `List` containing T (IInterface) objects into this parcel at the current position.
/// signature: <T::Landroid/os/IInterface;>(Ljava/util/List<TT;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeInterfaceList(java.util.List)>
pub fn[W : @JavaUtil.IsList] Parcel::write_interface_list(self : Parcel, val : W?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_parcel__write_interface_list.invoke_void_obj(self.0, held0)
}
pub fn Parcel::write_interface_list_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_parcel__write_interface_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeInterfaceToken", b"(Ljava/lang/String;)V", false)
/// Store or read an IBinder interface token in the parcel at the current `#dataPosition`.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeInterfaceToken(java.lang.String)>
pub fn Parcel::write_interface_token(self : Parcel, interface_name : String) -> Unit {
  let args = m_parcel__write_interface_token.borrow_args(1)
  args.set_string(0, interface_name)
  m_parcel__write_interface_token.invoke_void(self.0, args)
  args.drop_locals()
  m_parcel__write_interface_token.release_args()
}

let m_parcel__write_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeList", b"(Ljava/util/List;)V", false)
/// Flatten a List into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeList(java.util.List)>
pub fn[T : @JavaUtil.IsList] Parcel::write_list(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_parcel__write_list.invoke_void_obj(self.0, held0)
}

let m_parcel__write_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeLong", b"(J)V", false)
/// Write a long integer value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeLong(long)>
pub fn Parcel::write_long(self : Parcel, val : Int64) -> Unit {
  m_parcel__write_long.invoke_void_i64(self.0, val)
}

let m_parcel__write_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeLongArray", b"([J)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeLongArray(long[])>
pub fn Parcel::write_long_array(self : Parcel, val : @JniRuntime.JLongArray?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_long_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeMap", b"(Ljava/util/Map;)V", false)
/// Please use `#writeBundle` instead.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeMap(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] Parcel::write_map(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  m_parcel__write_map.invoke_void_obj(self.0, held0)
}

let m_parcel__write_no_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeNoException", b"()V", false)
/// Special function for writing information at the front of the Parcel indicating that no exception occurred.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeNoException()>
pub fn Parcel::write_no_exception(self : Parcel) -> Unit {
  m_parcel__write_no_exception.invoke_void_0(self.0)
}

let m_parcel__write_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeParcelable", b"(Landroid/os/Parcelable;I)V", false)
/// Flatten the name of the class of the Parcelable and its contents into the parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeParcelable(android.os.Parcelable,%20int)>
pub fn[T : IsParcelable] Parcel::write_parcelable(self : Parcel, p : T?, parcelable_flags : Int) -> Unit {
  let args = m_parcel__write_parcelable.borrow_args(2)
  let held0 = match p {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_parcelable.invoke_void(self.0, args)
  m_parcel__write_parcelable.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeParcelableArray", b"([Landroid/os/Parcelable;I)V", false)
/// Write a heterogeneous array of Parcelable objects into the Parcel.
/// signature: <T::Landroid/os/Parcelable;>([TT;I)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeParcelableArray(android.os.Parcelable[],%20int)>
pub fn Parcel::write_parcelable_array(self : Parcel, value : @JniRuntime.JObjectArray[Parcelable]?, parcelable_flags : Int) -> Unit {
  let args = m_parcel__write_parcelable_array.borrow_args(2)
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_parcelable_array.invoke_void(self.0, args)
  m_parcel__write_parcelable_array.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_parcelable_creator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeParcelableCreator", b"(Landroid/os/Parcelable;)V", false)
/// Flatten the name of the class of the Parcelable into this Parcel.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeParcelableCreator(android.os.Parcelable)>
pub fn[T : IsParcelable] Parcel::write_parcelable_creator(self : Parcel, p : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_parcel__write_parcelable_creator.invoke_void_obj(self.0, p.as_parcelable().as_jobject())
}
pub fn Parcel::write_parcelable_creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_parcel__write_parcelable_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeParcelableList", b"(Ljava/util/List;I)V", false)
/// Flatten a `List` containing arbitrary `Parcelable` objects into this parcel at the current position.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/util/List<TT;>;I)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeParcelableList(java.util.List,%20int)>
pub fn[W : @JavaUtil.IsList] Parcel::write_parcelable_list(self : Parcel, val : W?, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_parcel__write_parcelable_list.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_parcel__write_parcelable_list.invoke_void(self.0, args)
  m_parcel__write_parcelable_list.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn Parcel::write_parcelable_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__write_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writePersistableBundle", b"(Landroid/os/PersistableBundle;)V", false)
/// Flatten a PersistableBundle into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writePersistableBundle(android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] Parcel::write_persistable_bundle(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  m_parcel__write_persistable_bundle.invoke_void_obj(self.0, held0)
}

let m_parcel__write_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeSerializable", b"(Ljava/io/Serializable;)V", false)
/// Write a generic serializable object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeSerializable(java.io.Serializable)>
pub fn[T : @JavaIo.IsSerializable] Parcel::write_serializable(self : Parcel, s : T?) -> Unit {
  let held0 = match s {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_serializable().as_jobject()
  }
  m_parcel__write_serializable.invoke_void_obj(self.0, held0)
}

let m_parcel__write_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeSize", b"(Landroid/util/Size;)V", false)
/// Flatten a Size into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeSize(android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] Parcel::write_size(self : Parcel, val : T) -> Unit {
  m_parcel__write_size.invoke_void_obj(self.0, val.as_size().as_jobject())
}

let m_parcel__write_size_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeSizeF", b"(Landroid/util/SizeF;)V", false)
/// Flatten a SizeF into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeSizeF(android.util.SizeF)>
pub fn[T : @AndroidUtil.IsSizeF] Parcel::write_size_f(self : Parcel, val : T) -> Unit {
  m_parcel__write_size_f.invoke_void_obj(self.0, val.as_size_f().as_jobject())
}

let m_parcel__write_sparse_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeSparseArray", b"(Landroid/util/SparseArray;)V", false)
/// Flatten a generic SparseArray into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// signature: <T:Ljava/lang/Object;>(Landroid/util/SparseArray<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeSparseArray(android.util.SparseArray)>
pub fn[W : @AndroidUtil.IsSparseArray] Parcel::write_sparse_array(self : Parcel, val : W?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sparse_array().as_jobject()
  }
  m_parcel__write_sparse_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_sparse_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeSparseBooleanArray", b"(Landroid/util/SparseBooleanArray;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeSparseBooleanArray(android.util.SparseBooleanArray)>
pub fn[T : @AndroidUtil.IsSparseBooleanArray] Parcel::write_sparse_boolean_array(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sparse_boolean_array().as_jobject()
  }
  m_parcel__write_sparse_boolean_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeString", b"(Ljava/lang/String;)V", false)
/// Write a string value into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeString(java.lang.String)>
pub fn Parcel::write_string(self : Parcel, val : String?) -> Unit {
  let args = m_parcel__write_string.borrow_args(1)
  args.set_string_opt(0, val)
  m_parcel__write_string.invoke_void(self.0, args)
  args.drop_locals()
  m_parcel__write_string.release_args()
}

let m_parcel__write_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeStringArray", b"([Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeStringArray(java.lang.String[])>
pub fn Parcel::write_string_array(self : Parcel, val : @JniRuntime.JObjectArray[@JavaLang.JString]?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_parcel__write_string_array.invoke_void_obj(self.0, held0)
}

let m_parcel__write_string_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeStringList", b"(Ljava/util/List;)V", false)
/// Flatten a List containing String objects into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeStringList(java.util.List)>
pub fn[T : @JavaUtil.IsList] Parcel::write_string_list(self : Parcel, val : T?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_parcel__write_string_list.invoke_void_obj(self.0, held0)
}

let m_parcel__write_strong_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeStrongBinder", b"(Landroid/os/IBinder;)V", false)
/// Write an object into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeStrongBinder(android.os.IBinder)>
pub fn[T : IsIBinder] Parcel::write_strong_binder(self : Parcel, val : T) -> Unit {
  m_parcel__write_strong_binder.invoke_void_obj(self.0, val.as_i_binder().as_jobject())
}

let m_parcel__write_strong_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeStrongInterface", b"(Landroid/os/IInterface;)V", false)
/// Write an object into the parcel at the current dataPosition(), growing dataCapacity() if needed.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeStrongInterface(android.os.IInterface)>
pub fn[T : IsIInterface] Parcel::write_strong_interface(self : Parcel, val : T) -> Unit {
  m_parcel__write_strong_interface.invoke_void_obj(self.0, val.as_i_interface().as_jobject())
}

let m_parcel__write_typed_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedArray", b"([Landroid/os/Parcelable;I)V", false)
/// Flatten a homogeneous array containing a particular object type into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/Parcelable;>([TT;I)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedArray(android.os.Parcelable[],%20int)>
pub fn Parcel::write_typed_array(self : Parcel, val : @JniRuntime.JObjectArray[Parcelable]?, parcelable_flags : Int) -> Unit {
  let args = m_parcel__write_typed_array.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_typed_array.invoke_void(self.0, args)
  m_parcel__write_typed_array.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_typed_array_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedArrayMap", b"(Landroid/util/ArrayMap;I)V", false)
/// Flatten an `ArrayMap` with string keys containing a particular object type into the parcel at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/Parcelable;>(Landroid/util/ArrayMap<Ljava/lang/String;TT;>;I)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedArrayMap(android.util.ArrayMap,%20int)>
pub fn[W : @AndroidUtil.IsArrayMap] Parcel::write_typed_array_map(self : Parcel, val : W?, parcelable_flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_parcel__write_typed_array_map.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_map().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_typed_array_map.invoke_void(self.0, args)
  m_parcel__write_typed_array_map.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn Parcel::write_typed_array_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__write_typed_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedList", b"(Ljava/util/List;)V", false)
/// Flatten a List containing a particular object type into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedList(java.util.List)>
pub fn[W : @JavaUtil.IsList] Parcel::write_typed_list(self : Parcel, val : W?) -> Unit {
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_parcel__write_typed_list.invoke_void_obj(self.0, held0)
}

let m_parcel__write_typed_list_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedList", b"(Ljava/util/List;I)V", false)
/// Flatten a List containing a particular object type into the parcel, at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/util/List<TT;>;I)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedList(java.util.List,%20int)>
pub fn[W : @JavaUtil.IsList] Parcel::write_typed_list_int(self : Parcel, val : W?, parcelable_flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_parcel__write_typed_list_int.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_typed_list_int.invoke_void(self.0, args)
  m_parcel__write_typed_list_int.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn Parcel::write_typed_list_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_parcel__write_typed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedObject", b"(Landroid/os/Parcelable;I)V", false)
/// Flatten the Parcelable object into the parcel.
/// signature: <T::Landroid/os/Parcelable;>(TT;I)V
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedObject(android.os.Parcelable,%20int)>
pub fn[T : @JniRuntime.JavaObject] Parcel::write_typed_object(self : Parcel, val : T?, parcelable_flags : Int) -> Unit {
  let args = m_parcel__write_typed_object.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_typed_object.invoke_void(self.0, args)
  m_parcel__write_typed_object.release_args()
  @JniRuntime.keepalive(held0)
}

let m_parcel__write_typed_sparse_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeTypedSparseArray", b"(Landroid/util/SparseArray;I)V", false)
/// Flatten a `SparseArray` containing a particular object type into the parcel at the current dataPosition() and growing dataCapacity() if needed.
/// signature: <T::Landroid/os/Parcelable;>(Landroid/util/SparseArray<TT;>;I)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeTypedSparseArray(android.util.SparseArray,%20int)>
pub fn[W : @AndroidUtil.IsSparseArray] Parcel::write_typed_sparse_array(self : Parcel, val : W?, parcelable_flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_parcel__write_typed_sparse_array.borrow_args(2)
  let held0 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sparse_array().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_parcel__write_typed_sparse_array.invoke_void(self.0, args)
  m_parcel__write_typed_sparse_array.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn Parcel::write_typed_sparse_array_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_parcel__write_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcel", b"writeValue", b"(Ljava/lang/Object;)V", false)
/// Flatten a generic object in to a parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcel#writeValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Parcel::write_value(self : Parcel, v : T?) -> Unit {
  let held0 = match v {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_parcel__write_value.invoke_void_obj(self.0, held0)
}

pub fn[T : @JniRuntime.JavaObject] Parcel::cast(obj : T) -> Parcel? {
  @JniRuntime.cast(obj.as_jobject())
}

