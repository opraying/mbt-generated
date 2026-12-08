///|
/// Helper for accessing features in `Parcel`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat>
/// java: androidx.core.os.ParcelCompat
pub struct ParcelCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelCompat with fn from_jobject(obj) {
  ParcelCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelCompat with fn static_class_name() {
  Some(b"androidx/core/os/ParcelCompat")
}

///|
pub impl Eq for ParcelCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelCompat with Eq::{equal, not_equal}

///|
pub extend ParcelCompat with Hash::{hash_combine, hash}

///|
pub extend ParcelCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelCompat with fn to_repr(self) {
  @debug.Repr::opaque_("ParcelCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ParcelCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelCompat {
  fn as_parcel_compat(Self) -> ParcelCompat
}

///|
pub impl IsParcelCompat for ParcelCompat with fn as_parcel_compat(self) {
  self
}

///|
pub extend ParcelCompat with IsParcelCompat::{as_parcel_compat}

///|
pub impl @JavaLang.IsObject for ParcelCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelCompat with @JavaLang.IsObject::{as_object}

///|
let m_parcel_compat__read_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readArray", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)[Ljava/lang/Object;",
  true,
)

///|
/// Same as `Parcel#readArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)[Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readArray(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
  T2 : @JavaLang.IsClass,
] ParcelCompat::read_array(
  in_ : T0,
  loader : T1,
  clazz : T2,
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let args = m_parcel_compat__read_array.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_array.invoke_static_obj(args)
  m_parcel_compat__read_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_array_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readArrayList", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/util/ArrayList;",
  true,
)

///|
/// Same as `Parcel#readArrayList(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readArrayList(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
  T2 : @JavaLang.IsClass,
] ParcelCompat::read_array_list(
  in_ : T0,
  loader : T1,
  clazz : T2,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  let args = m_parcel_compat__read_array_list.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_array_list.invoke_static_obj(args)
  m_parcel_compat__read_array_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readBoolean", b"(Landroid/os/Parcel;)Z", true,
)

///|
/// Read a boolean value from the parcel at the current `Parcel#dataPosition()`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readBoolean(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ParcelCompat::read_boolean(in_ : T) -> Bool {
  let value = m_parcel_compat__read_boolean.invoke_static_bool_obj(
    in_.as_parcel().as_jobject(),
  )
  value
}

///|
let m_parcel_compat__read_hash_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readHashMap", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;",
  true,
)

///|
/// Same as `Parcel#readHashMap(ClassLoader)` but accepts `clazzKey` and `clazzValue` parameter as the types required for each key and value pair.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<+TK;>;Ljava/lang/Class<+TV;>;)Ljava/util/HashMap<TK;TV;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readHashMap(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
  T2 : @JavaLang.IsClass,
  T3 : @JavaLang.IsClass,
] ParcelCompat::read_hash_map(
  in_ : T0,
  loader : T1,
  clazz_key : T2,
  clazz_value : T3,
) -> @JavaUtil.HashMap[@JniRuntime.JObject, @JniRuntime.JObject]? {
  let args = m_parcel_compat__read_hash_map.borrow_args(4)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz_key.as_class().as_jobject()
  args.set_obj(2, held2)
  let held3 = clazz_value.as_class().as_jobject()
  args.set_obj(3, held3)
  let value = m_parcel_compat__read_hash_map.invoke_static_obj(args)
  m_parcel_compat__read_hash_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readList", b"(Landroid/os/Parcel;Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V",
  true,
)

///|
/// Same as `Parcel#readList(List, ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/util/List<-TT;>;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readList(android.os.Parcel,%20java.util.List,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaUtil.IsList,
  T2 : @JavaLang.IsClassLoader,
  T3 : @JavaLang.IsClass,
] ParcelCompat::read_list(
  in_ : T0,
  out_val : T1,
  loader : T2,
  clazz : T3,
) -> Unit {
  let args = m_parcel_compat__read_list.borrow_args(4)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_val.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = loader.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let held3 = clazz.as_class().as_jobject()
  args.set_obj(3, held3)
  m_parcel_compat__read_list.invoke_static_void(args)
  m_parcel_compat__read_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_parcel_compat__read_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readMap", b"(Landroid/os/Parcel;Ljava/util/Map;Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)V",
  true,
)

///|
/// Same as `Parcel#readMap(Map, ClassLoader)` but accepts `clazzKey` and `clazzValue` parameter as the types required for each key and value pair.
/// signature: <K:Ljava/lang/Object;V:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/util/Map<-TK;-TV;>;Ljava/lang/ClassLoader;Ljava/lang/Class<TK;>;Ljava/lang/Class<TV;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readMap(android.os.Parcel,%20java.util.Map,%20java.lang.ClassLoader,%20java.lang.Class,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaUtil.IsMap,
  T2 : @JavaLang.IsClassLoader,
  T3 : @JavaLang.IsClass,
  T4 : @JavaLang.IsClass,
] ParcelCompat::read_map(
  in_ : T0,
  out_val : T1,
  loader : T2,
  clazz_key : T3,
  clazz_value : T4,
) -> Unit {
  let args = m_parcel_compat__read_map.borrow_args(5)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_val.as_map().as_jobject()
  args.set_obj(1, held1)
  let held2 = loader.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let held3 = clazz_key.as_class().as_jobject()
  args.set_obj(3, held3)
  let held4 = clazz_value.as_class().as_jobject()
  args.set_obj(4, held4)
  m_parcel_compat__read_map.invoke_static_void(args)
  m_parcel_compat__read_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_parcel_compat__read_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readParcelable", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/os/Parcelable;",
  true,
)

///|
/// Same as `Parcel#readParcelable(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T::Landroid/os/Parcelable;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readParcelable(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
] ParcelCompat::read_parcelable(
  in_ : T0,
  loader : T1,
  clazz : @JavaLang.Class[T],
) -> T? {
  let args = m_parcel_compat__read_parcelable.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_parcelable.invoke_static_obj(args)
  m_parcel_compat__read_parcelable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_parcelable_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readParcelableArray", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)[Ljava/lang/Object;",
  true,
)

///|
/// Same as `Parcel#readParcelableArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readParcelableArray(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] ParcelCompat::read_parcelable_array(
  in_ : T0,
  loader : T1,
  clazz : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  let args = m_parcel_compat__read_parcelable_array.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_parcelable_array.invoke_static_obj(args)
  m_parcel_compat__read_parcelable_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_parcelable_array_typed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readParcelableArrayTyped", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)[Landroid/os/Parcelable;",
  true,
)

///|
/// Same as `Parcel#readParcelableArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)[Landroid/os/Parcelable;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readParcelableArrayTyped(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
  T2 : @JavaLang.IsClass,
] ParcelCompat::read_parcelable_array_typed(
  in_ : T0,
  loader : T1,
  clazz : T2,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable]? {
  let args = m_parcel_compat__read_parcelable_array_typed.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_parcelable_array_typed.invoke_static_obj(
    args,
  )
  m_parcel_compat__read_parcelable_array_typed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_parcelable_creator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readParcelableCreator", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// Same as `Parcel#readParcelableCreator(ClassLoader)` but accepts `clazz` parameter as the required type.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)Landroid/os/Parcelable$Creator<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readParcelableCreator(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, T0 : @AndroidOs.IsParcel, T1 : @JavaLang.IsClassLoader] ParcelCompat::read_parcelable_creator(
  in_ : T0,
  loader : T1,
  clazz : @JavaLang.Class[T],
) -> @AndroidOs.Parcelable_Creator[T]? {
  let args = m_parcel_compat__read_parcelable_creator.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_parcelable_creator.invoke_static_obj(args)
  m_parcel_compat__read_parcelable_creator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_parcelable_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readParcelableList", b"(Landroid/os/Parcel;Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/util/List;",
  true,
)

///|
/// Same as `Parcel#readParcelableList(List, ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/util/List<TT;>;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)Ljava/util/List<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readParcelableList(android.os.Parcel,%20java.util.List,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[T, T0 : @AndroidOs.IsParcel, T2 : @JavaLang.IsClassLoader] ParcelCompat::read_parcelable_list(
  in_ : T0,
  list : @JavaUtil.List[T],
  cl : T2,
  clazz : @JavaLang.Class[T],
) -> @JavaUtil.List[T]? {
  let args = m_parcel_compat__read_parcelable_list.borrow_args(4)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = list.as_jobject()
  args.set_obj(1, held1)
  let held2 = cl.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let held3 = clazz.as_jobject()
  args.set_obj(3, held3)
  let value = m_parcel_compat__read_parcelable_list.invoke_static_obj(args)
  m_parcel_compat__read_parcelable_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readSerializable", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/io/Serializable;",
  true,
)

///|
/// Same as `Parcel#readSerializable()` but accepts `loader` parameter as the primary classLoader for resolving the Serializable class; and `clazz` parameter as the required type.
/// signature: <T::Ljava/io/Serializable;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readSerializable(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
] ParcelCompat::read_serializable(
  in_ : T0,
  loader : T1,
  clazz : @JavaLang.Class[T],
) -> T? {
  let args = m_parcel_compat__read_serializable.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_serializable.invoke_static_obj(args)
  m_parcel_compat__read_serializable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_parcel_compat__read_sparse_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"readSparseArray", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/util/SparseArray;",
  true,
)

///|
/// Same as `Parcel#readSparseArray(ClassLoader)` but accepts `clazz` parameter as the type required for each item.
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class<+TT;>;)Landroid/util/SparseArray<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#readSparseArray(android.os.Parcel,%20java.lang.ClassLoader,%20java.lang.Class)>
pub fn[
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
  T2 : @JavaLang.IsClass,
] ParcelCompat::read_sparse_array(
  in_ : T0,
  loader : T1,
  clazz : T2,
) -> @AndroidUtil.SparseArray[@JniRuntime.JObject]? {
  let args = m_parcel_compat__read_sparse_array.borrow_args(3)
  let held0 = in_.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_compat__read_sparse_array.invoke_static_obj(args)
  m_parcel_compat__read_sparse_array.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.SparseArray::from_jobject(obj))
  }
}

///|
let m_parcel_compat__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelCompat", b"writeBoolean", b"(Landroid/os/Parcel;Z)V",
  true,
)

///|
/// Write a boolean value into the parcel at the current f`Parcel#dataPosition()`, growing `Parcel#dataCapacity()` if needed.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelCompat#writeBoolean(android.os.Parcel,%20boolean)>
pub fn[T : @AndroidOs.IsParcel] ParcelCompat::write_boolean(
  out : T,
  value : Bool,
) -> Unit {
  let args = m_parcel_compat__write_boolean.borrow_args(2)
  let held0 = out.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, value)
  m_parcel_compat__write_boolean.invoke_static_void(args)
  m_parcel_compat__write_boolean.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelCompat::cast(obj : T) -> ParcelCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
