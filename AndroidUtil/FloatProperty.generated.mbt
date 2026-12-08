///|
/// An implementation of `android.util.Property` to be used specifically with fields of type float.
/// signature: <T:Ljava/lang/Object;>Landroid/util/Property<TT;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/util/FloatProperty>
/// java: android.util.FloatProperty
pub struct FloatProperty[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for FloatProperty[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatProperty[T] with fn from_jobject(
  obj,
) {
  FloatProperty(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatProperty[T] with fn static_class_name() {
  Some(b"android/util/FloatProperty")
}

///|
pub impl[T] Eq for FloatProperty[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for FloatProperty[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for FloatProperty[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatProperty with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatProperty with Eq::{equal, not_equal}

///|
pub extend FloatProperty with Hash::{hash_combine, hash}

///|
pub extend FloatProperty with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for FloatProperty[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatProperty",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatProperty with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatProperty {
  fn as_float_property(Self) -> FloatProperty[@JniRuntime.JObject]
}

///|
pub impl[T] IsFloatProperty for FloatProperty[T] with fn as_float_property(self) {
  FloatProperty::from_jobject(self.0)
}

///|
pub extend FloatProperty with IsFloatProperty::{as_float_property}

///|
pub impl[T] IsProperty for FloatProperty[T] with fn as_property(self) {
  Property::from_jobject(self.0)
}

///|
pub extend FloatProperty with IsProperty::{as_property}

///|
pub impl[T] @JavaLang.IsObject for FloatProperty[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatProperty with @JavaLang.IsObject::{as_object}

///|
let m_float_property__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/FloatProperty", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/FloatProperty#FloatProperty(java.lang.String)>
pub fn[T] FloatProperty::new(name : String) -> FloatProperty[T] {
  let args = m_float_property__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_float_property__new.invoke_new(args)
  args.drop_locals()
  m_float_property__new.release_args()
  match made {
    Some(obj) => FloatProperty::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatProperty::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_float_property__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/FloatProperty", b"set", b"(Ljava/lang/Object;Ljava/lang/Float;)V",
  false,
)

///|
/// signature: (TT;Ljava/lang/Float;)V
/// Docs: <https://developer.android.com/reference/android/util/FloatProperty#set(java.lang.Object,%20java.lang.Float)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaLang.IsJFloat] FloatProperty::set(
  self : FloatProperty[T],
  object : T,
  value : W,
) -> Unit {
  m_float_property__set.invoke_void_obj_obj(
    self.0,
    object.as_jobject(),
    value.as_j_float().as_jobject(),
  )
}

///|
let m_float_property__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/FloatProperty", b"setValue", b"(Ljava/lang/Object;F)V", false,
)

///|
/// A type-specific variant of `#set(Object, Float)` that is faster when dealing with fields of type float.
/// signature: (TT;F)V
/// Docs: <https://developer.android.com/reference/android/util/FloatProperty#setValue(java.lang.Object,%20float)>
pub fn[T : @JniRuntime.JavaObject] FloatProperty::set_value(
  self : FloatProperty[T],
  object : T,
  value : Float,
) -> Unit {
  let args = m_float_property__set_value.borrow_args(2)
  let held0 = object.as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, value)
  m_float_property__set_value.invoke_void(self.0, args)
  m_float_property__set_value.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] FloatProperty::cast(
  obj : W,
) -> FloatProperty[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns true if the `#set(Object, Object)` method does not set the value on the target object (in which case the `#set(Object, Object) set()` method should throw a NoSuchPropertyException}
/// Docs: <https://developer.android.com/reference/android/util/Property#isReadOnly()>
pub fn[T] FloatProperty::is_read_only(self : FloatProperty[T]) -> Bool {
  let super_ : Property[T, @JavaLang.JFloat] = Property::from_jobject(self.0)
  super_.is_read_only()
}

///|
/// Returns the current value that this property represents on the given object.
/// signature: (TT;)TV;
/// Docs: <https://developer.android.com/reference/android/util/Property#get(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] FloatProperty::get(
  self : FloatProperty[T],
  object : T,
) -> @JavaLang.JFloat? {
  let super_ : Property[T, @JavaLang.JFloat] = Property::from_jobject(self.0)
  super_.get(object)
}

///|
/// Returns the name for this property.
/// Docs: <https://developer.android.com/reference/android/util/Property#getName()>
pub fn[T] FloatProperty::name(self : FloatProperty[T]) -> String? {
  let super_ : Property[T, @JavaLang.JFloat] = Property::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the type for this property.
/// signature: ()Ljava/lang/Class<TV;>;
/// Docs: <https://developer.android.com/reference/android/util/Property#getType()>
pub fn[T] FloatProperty::get_type(
  self : FloatProperty[T],
) -> @JavaLang.Class[@JavaLang.JFloat]? {
  let super_ : Property[T, @JavaLang.JFloat] = Property::from_jobject(self.0)
  super_.get_type()
}
