///|
/// A property is an abstraction that can be used to represent a mutable value that is held in a host object.
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/util/Property>
/// java: android.util.Property
pub struct Property[T, V](@JniRuntime.JObject)

///|
pub impl[T, V] @JniRuntime.JavaObject for Property[T, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, V] @JniRuntime.JavaObject for Property[T, V] with fn from_jobject(
  obj,
) {
  Property(obj)
}

///|
pub impl[T, V] @JniRuntime.JavaObject for Property[T, V] with fn static_class_name() {
  Some(b"android/util/Property")
}

///|
pub impl[T, V] Eq for Property[T, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, V] Hash for Property[T, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, V] Show for Property[T, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Property with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Property with Eq::{equal, not_equal}

///|
pub extend Property with Hash::{hash_combine, hash}

///|
pub extend Property with Show::{output, to_string}

///|
pub impl[T, V] @debug.Debug for Property[T, V] with fn to_repr(self) {
  @debug.Repr::opaque_("Property", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Property with @debug.Debug::{to_repr}

///|
pub(open) trait IsProperty {
  fn as_property(Self) -> Property[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[T, V] IsProperty for Property[T, V] with fn as_property(self) {
  Property::from_jobject(self.0)
}

///|
pub extend Property with IsProperty::{as_property}

///|
pub impl[T, V] @JavaLang.IsObject for Property[T, V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Property with @JavaLang.IsObject::{as_object}

///|
let m_property__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Returns the current value that this property represents on the given object.
/// signature: (TT;)TV;
/// Docs: <https://developer.android.com/reference/android/util/Property#get(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Property::get(
  self : Property[T, V],
  object : T,
) -> V? {
  let value = m_property__get.invoke_obj_obj(self.0, object.as_jobject())
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_property__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"getType", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the type for this property.
/// signature: ()Ljava/lang/Class<TV;>;
/// Docs: <https://developer.android.com/reference/android/util/Property#getType()>
pub fn[T, V] Property::get_type(self : Property[T, V]) -> @JavaLang.Class[V]? {
  let value = m_property__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_property__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"isReadOnly", b"()Z", false,
)

///|
/// Returns true if the `#set(Object, Object)` method does not set the value on the target object (in which case the `#set(Object, Object) set()` method should throw a NoSuchPropertyException}
/// Docs: <https://developer.android.com/reference/android/util/Property#isReadOnly()>
pub fn[T, V] Property::is_read_only(self : Property[T, V]) -> Bool {
  let value = m_property__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_property__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name for this property.
/// Docs: <https://developer.android.com/reference/android/util/Property#getName()>
pub fn[T, V] Property::name(self : Property[T, V]) -> String? {
  let value = m_property__name.invoke_string_0(self.0)
  value
}

///|
let m_property__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"<init>", b"(Ljava/lang/Class;Ljava/lang/String;)V",
  false,
)

///|
/// A constructor that takes an identifying name and `#getType() type` for the property.
/// signature: (Ljava/lang/Class<TV;>;Ljava/lang/String;)V
/// Docs: <https://developer.android.com/reference/android/util/Property#Property(java.lang.Class,%20java.lang.String)>
pub fn[T, V, W : @JavaLang.IsClass] Property::new(
  type_ : W,
  name : String,
) -> Property[T, V] {
  let args = m_property__new.borrow_args(2)
  let held0 = type_.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let made = m_property__new.invoke_new(args)
  args.drop_locals()
  m_property__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Property::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Property::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_property__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"of", b"(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Landroid/util/Property;",
  true,
)

///|
/// This factory method creates and returns a Property given the class and name parameters, where the "name" parameter represents either: a public getName() method on the class which takes
/// signature: <T:Ljava/lang/Object;V:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Ljava/lang/Class<TV;>;Ljava/lang/String;)Landroid/util/Property<TT;TV;>;
/// Docs: <https://developer.android.com/reference/android/util/Property#of(java.lang.Class,%20java.lang.Class,%20java.lang.String)>
pub fn[T, V] Property::of(
  host_type : @JavaLang.Class[T],
  value_type : @JavaLang.Class[V],
  name : String,
) -> Property[T, V]? {
  let args = m_property__of.borrow_args(3)
  let held0 = host_type.as_jobject()
  args.set_obj(0, held0)
  let held1 = value_type.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, name)
  let value = m_property__of.invoke_static_obj(args)
  args.drop_locals()
  m_property__of.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Property::from_jobject(obj))
  }
}

///|
let m_property__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Property", b"set", b"(Ljava/lang/Object;Ljava/lang/Object;)V", false,
)

///|
/// Sets the value on object which this property represents.
/// signature: (TT;TV;)V
/// Docs: <https://developer.android.com/reference/android/util/Property#set(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] Property::set(
  self : Property[T, V],
  object : T,
  value : V,
) -> Unit {
  m_property__set.invoke_void_obj_obj(
    self.0,
    object.as_jobject(),
    value.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T, V] Property::cast(
  obj : W,
) -> Property[T, V]? {
  @JniRuntime.cast(obj.as_jobject())
}
