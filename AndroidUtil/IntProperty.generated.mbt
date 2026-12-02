/// An implementation of `android.util.Property` to be used specifically with fields of type int.
/// signature: <T:Ljava/lang/Object;>Landroid/util/Property<TT;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/util/IntProperty>
/// java: android.util.IntProperty
pub struct IntProperty[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for IntProperty[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for IntProperty[T] with from_jobject(obj) {
  IntProperty(obj)
}

pub impl[T] @JniRuntime.JavaObject for IntProperty[T] with static_class_name() {
  Some(b"android/util/IntProperty")
}

pub impl[T] Eq for IntProperty[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for IntProperty[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for IntProperty[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntProperty with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntProperty with Eq::{equal, not_equal}

pub extend IntProperty with Hash::{hash_combine, hash}

pub extend IntProperty with Show::{output, to_string}

pub impl[T] @debug.Debug for IntProperty[T] with to_repr(self) {
  @debug.Repr::opaque_("IntProperty", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntProperty with @debug.Debug::{to_repr}

pub(open) trait IsIntProperty {
  as_int_property(Self) -> IntProperty[@JniRuntime.JObject]
}

pub impl[T] IsIntProperty for IntProperty[T] with as_int_property(self) {
  IntProperty::from_jobject(self.0)
}

pub extend IntProperty with IsIntProperty::{as_int_property}

pub impl[T] IsProperty for IntProperty[T] with as_property(self) {
  Property::from_jobject(self.0)
}

pub extend IntProperty with IsProperty::{as_property}

pub impl[T] @JavaLang.IsObject for IntProperty[T] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend IntProperty with @JavaLang.IsObject::{as_object}

let m_int_property__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/IntProperty", b"<init>", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/util/IntProperty#IntProperty(java.lang.String)>
pub fn[T] IntProperty::new(name : String) -> IntProperty[T] {
  let args = m_int_property__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_int_property__new.invoke_new(args)
  args.drop_locals()
  m_int_property__new.release_args()
  match made {
    Some(obj) => IntProperty::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntProperty::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_int_property__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/IntProperty", b"set", b"(Ljava/lang/Object;Ljava/lang/Integer;)V", false)
/// signature: (TT;Ljava/lang/Integer;)V
/// Docs: <https://developer.android.com/reference/android/util/IntProperty#set(java.lang.Object,%20java.lang.Integer)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaLang.IsInteger] IntProperty::set(self : IntProperty[T], object : T, value : W) -> Unit {
  let args = m_int_property__set.borrow_args(2)
  let held0 = object.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_integer().as_jobject()
  args.set_obj(1, held1)
  m_int_property__set.invoke_void(self.0, args)
  m_int_property__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_int_property__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/IntProperty", b"setValue", b"(Ljava/lang/Object;I)V", false)
/// A type-specific variant of `#set(Object, Integer)` that is faster when dealing with fields of type int.
/// signature: (TT;I)V
/// Docs: <https://developer.android.com/reference/android/util/IntProperty#setValue(java.lang.Object,%20int)>
pub fn[T : @JniRuntime.JavaObject] IntProperty::set_value(self : IntProperty[T], object : T, value : Int) -> Unit {
  let args = m_int_property__set_value.borrow_args(2)
  let held0 = object.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, value)
  m_int_property__set_value.invoke_void(self.0, args)
  m_int_property__set_value.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[W : @JniRuntime.JavaObject, T] IntProperty::cast(obj : W) -> IntProperty[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Returns true if the `#set(Object, Object)` method does not set the value on the target object (in which case the `#set(Object, Object) set()` method should throw a NoSuchPropertyException}
/// Docs: <https://developer.android.com/reference/android/util/Property#isReadOnly()>
pub fn[T] IntProperty::is_read_only(self : IntProperty[T]) -> Bool {
  let super_ : Property[T, @JavaLang.Integer] = Property::from_jobject(self.0)
  super_.is_read_only()
}

/// Returns the current value that this property represents on the given object.
/// signature: (TT;)TV;
/// Docs: <https://developer.android.com/reference/android/util/Property#get(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] IntProperty::get(self : IntProperty[T], object : T) -> @JavaLang.Integer? {
  let super_ : Property[T, @JavaLang.Integer] = Property::from_jobject(self.0)
  super_.get(object)
}

/// Returns the name for this property.
/// Docs: <https://developer.android.com/reference/android/util/Property#getName()>
pub fn[T] IntProperty::name(self : IntProperty[T]) -> String? {
  let super_ : Property[T, @JavaLang.Integer] = Property::from_jobject(self.0)
  super_.name()
}

/// Returns the type for this property.
/// signature: ()Ljava/lang/Class<TV;>;
/// Docs: <https://developer.android.com/reference/android/util/Property#getType()>
pub fn[T] IntProperty::get_type(self : IntProperty[T]) -> @JavaLang.Class[@JavaLang.Integer]? {
  let super_ : Property[T, @JavaLang.Integer] = Property::from_jobject(self.0)
  super_.get_type()
}

