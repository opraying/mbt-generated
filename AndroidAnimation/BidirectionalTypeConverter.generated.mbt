///|
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>Landroid/animation/TypeConverter<TT;TV;>;
/// Docs: <https://developer.android.com/reference/android/animation/BidirectionalTypeConverter>
/// java: android.animation.BidirectionalTypeConverter
pub struct BidirectionalTypeConverter[T, V](@JniRuntime.JObject)

///|
pub impl[T, V] @JniRuntime.JavaObject for BidirectionalTypeConverter[T, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, V] @JniRuntime.JavaObject for BidirectionalTypeConverter[T, V] with fn from_jobject(
  obj,
) {
  BidirectionalTypeConverter(obj)
}

///|
pub impl[T, V] @JniRuntime.JavaObject for BidirectionalTypeConverter[T, V] with fn static_class_name() {
  Some(b"android/animation/BidirectionalTypeConverter")
}

///|
pub impl[T, V] Eq for BidirectionalTypeConverter[T, V] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T, V] Hash for BidirectionalTypeConverter[T, V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, V] Show for BidirectionalTypeConverter[T, V] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BidirectionalTypeConverter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BidirectionalTypeConverter with Eq::{equal, not_equal}

///|
pub extend BidirectionalTypeConverter with Hash::{hash_combine, hash}

///|
pub extend BidirectionalTypeConverter with Show::{output, to_string}

///|
pub impl[T, V] @debug.Debug for BidirectionalTypeConverter[T, V] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BidirectionalTypeConverter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BidirectionalTypeConverter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidirectionalTypeConverter {
  fn as_bidirectional_type_converter(Self) -> BidirectionalTypeConverter[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, V] IsBidirectionalTypeConverter for BidirectionalTypeConverter[T, V] with fn as_bidirectional_type_converter(
  self,
) {
  BidirectionalTypeConverter::from_jobject(self.0)
}

///|
pub extend BidirectionalTypeConverter with IsBidirectionalTypeConverter::{
  as_bidirectional_type_converter,
}

///|
pub impl[T, V] IsTypeConverter for BidirectionalTypeConverter[T, V] with fn as_type_converter(
  self,
) {
  TypeConverter::from_jobject(self.0)
}

///|
pub extend BidirectionalTypeConverter with IsTypeConverter::{as_type_converter}

///|
pub impl[T, V] @JavaLang.IsObject for BidirectionalTypeConverter[T, V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BidirectionalTypeConverter with @JavaLang.IsObject::{as_object}

///|
let m_bidirectional_type_converter__convert_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/BidirectionalTypeConverter", b"convertBack", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (TV;)TT;
/// Docs: <https://developer.android.com/reference/android/animation/BidirectionalTypeConverter#convertBack(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] BidirectionalTypeConverter::convert_back(
  self : BidirectionalTypeConverter[T, V],
  arg0 : V,
) -> T? {
  let value = m_bidirectional_type_converter__convert_back.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_bidirectional_type_converter__invert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/BidirectionalTypeConverter", b"invert", b"()Landroid/animation/BidirectionalTypeConverter;",
  false,
)

///|
/// signature: ()Landroid/animation/BidirectionalTypeConverter<TV;TT;>;
/// Docs: <https://developer.android.com/reference/android/animation/BidirectionalTypeConverter#invert()>
pub fn[T, V] BidirectionalTypeConverter::invert(
  self : BidirectionalTypeConverter[T, V],
) -> BidirectionalTypeConverter[V, T]? {
  let value = m_bidirectional_type_converter__invert.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BidirectionalTypeConverter::from_jobject(obj))
  }
}

///|
let m_bidirectional_type_converter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/BidirectionalTypeConverter", b"<init>", b"(Ljava/lang/Class;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<TT;>;Ljava/lang/Class<TV;>;)V
/// Docs: <https://developer.android.com/reference/android/animation/BidirectionalTypeConverter#BidirectionalTypeConverter(java.lang.Class,%20java.lang.Class)>
pub fn[T, V, T0 : @JavaLang.IsClass, T1 : @JavaLang.IsClass] BidirectionalTypeConverter::new(
  from_class : T0,
  to_class : T1,
) -> BidirectionalTypeConverter[T, V] {
  let args = m_bidirectional_type_converter__new.borrow_args(2)
  let held0 = from_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_class.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_bidirectional_type_converter__new.invoke_new(args)
  m_bidirectional_type_converter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BidirectionalTypeConverter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BidirectionalTypeConverter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T, V] BidirectionalTypeConverter::cast(
  obj : W,
) -> BidirectionalTypeConverter[T, V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)TV;
/// Docs: <https://developer.android.com/reference/android/animation/TypeConverter#convert(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] BidirectionalTypeConverter::convert(
  self : BidirectionalTypeConverter[T, V],
  arg0 : T,
) -> V? {
  let super_ : TypeConverter[T, V] = TypeConverter::from_jobject(self.0)
  super_.convert(arg0)
}
