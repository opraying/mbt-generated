///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/animation/TypeConverter>
/// java: android.animation.TypeConverter
pub struct TypeConverter[T, V](@JniRuntime.JObject)

///|
pub impl[T, V] @JniRuntime.JavaObject for TypeConverter[T, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, V] @JniRuntime.JavaObject for TypeConverter[T, V] with fn from_jobject(
  obj,
) {
  TypeConverter(obj)
}

///|
pub impl[T, V] @JniRuntime.JavaObject for TypeConverter[T, V] with fn static_class_name() {
  Some(b"android/animation/TypeConverter")
}

///|
pub impl[T, V] Eq for TypeConverter[T, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, V] Hash for TypeConverter[T, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, V] Show for TypeConverter[T, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeConverter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeConverter with Eq::{equal, not_equal}

///|
pub extend TypeConverter with Hash::{hash_combine, hash}

///|
pub extend TypeConverter with Show::{output, to_string}

///|
pub impl[T, V] @debug.Debug for TypeConverter[T, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeConverter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeConverter with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeConverter {
  fn as_type_converter(Self) -> TypeConverter[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, V] IsTypeConverter for TypeConverter[T, V] with fn as_type_converter(
  self,
) {
  TypeConverter::from_jobject(self.0)
}

///|
pub extend TypeConverter with IsTypeConverter::{as_type_converter}

///|
pub impl[T, V] @JavaLang.IsObject for TypeConverter[T, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeConverter with @JavaLang.IsObject::{as_object}

///|
let m_type_converter__convert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TypeConverter", b"convert", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (TT;)TV;
/// Docs: <https://developer.android.com/reference/android/animation/TypeConverter#convert(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] TypeConverter::convert(
  self : TypeConverter[T, V],
  arg0 : T,
) -> V? {
  let value = m_type_converter__convert.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_type_converter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TypeConverter", b"<init>", b"(Ljava/lang/Class;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<TT;>;Ljava/lang/Class<TV;>;)V
/// Docs: <https://developer.android.com/reference/android/animation/TypeConverter#TypeConverter(java.lang.Class,%20java.lang.Class)>
pub fn[T, V, T0 : @JavaLang.IsClass, T1 : @JavaLang.IsClass] TypeConverter::new(
  from_class : T0,
  to_class : T1,
) -> TypeConverter[T, V] {
  let args = m_type_converter__new.borrow_args(2)
  let held0 = from_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_class.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_type_converter__new.invoke_new(args)
  m_type_converter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TypeConverter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypeConverter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T, V] TypeConverter::cast(
  obj : W,
) -> TypeConverter[T, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
