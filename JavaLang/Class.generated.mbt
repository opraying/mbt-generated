///|
/// Instances of the class `Class` represent classes and interfaces in a running Java application.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/reflect/GenericDeclaration;Ljava/lang/reflect/Type;Ljava/lang/reflect/AnnotatedElement;Ljava/lang/invoke/TypeDescriptor$OfField<Ljava/lang/Class<*>;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class>
/// java: java.lang.Class
pub struct Class[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Class[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Class[T] with fn from_jobject(obj) {
  Class(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Class[T] with fn static_class_name() {
  Some(b"java/lang/Class")
}

///|
pub impl[T] Eq for Class[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Class[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Class[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Class with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Class with Eq::{equal, not_equal}

///|
pub extend Class with Hash::{hash_combine, hash}

///|
pub extend Class with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Class[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Class", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Class with @debug.Debug::{to_repr}

///|
pub(open) trait IsClass {
  fn as_class(Self) -> Class[@JniRuntime.JObject]
}

///|
pub impl[T] IsClass for Class[T] with fn as_class(self) {
  Class::from_jobject(self.0)
}

///|
pub extend Class with IsClass::{as_class}

///|
pub fn[T] Class::as_serializable(self : Class[T]) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl[T] IsObject for Class[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Class with IsObject::{as_object}

///|
pub impl[T] @JavaLangInvoke.IsTypeDescriptor for Class[T] with fn as_type_descriptor(
  self,
) {
  @JavaLangInvoke.TypeDescriptor::from_jobject(self.0)
}

///|
pub extend Class with @JavaLangInvoke.IsTypeDescriptor::{as_type_descriptor}

///|
pub impl[T] @JavaLangInvoke.IsTypeDescriptor_OfField for Class[T] with fn as_type_descriptor_of_field(
  self,
) {
  @JavaLangInvoke.TypeDescriptor_OfField::from_jobject(self.0)
}

///|
pub extend Class with @JavaLangInvoke.IsTypeDescriptor_OfField::{
  as_type_descriptor_of_field,
}

///|
pub impl[T] @JavaLangReflect.IsAnnotatedElement for Class[T] with fn as_annotated_element(
  self,
) {
  @JavaLangReflect.AnnotatedElement::from_jobject(self.0)
}

///|
pub extend Class with @JavaLangReflect.IsAnnotatedElement::{
  as_annotated_element,
}

///|
pub impl[T] @JavaLangReflect.IsGenericDeclaration for Class[T] with fn as_generic_declaration(
  self,
) {
  @JavaLangReflect.GenericDeclaration::from_jobject(self.0)
}

///|
pub extend Class with @JavaLangReflect.IsGenericDeclaration::{
  as_generic_declaration,
}

///|
pub impl[T] @JavaLangReflect.IsType for Class[T] with fn as_type(self) {
  @JavaLangReflect.Type::from_jobject(self.0)
}

///|
pub extend Class with @JavaLangReflect.IsType::{as_type}

///|
let m_class__annotations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getAnnotations", b"()[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotations returned by this method are declaration annotations.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getAnnotations()>
pub fn[T] Class::annotations(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangAnnotation.Annotation] {
  let value = m_class__annotations.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__array_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"arrayType", b"()Ljava/lang/Class;", false,
)

///|
/// Returns a `Class` for an array type whose component type is described by this `Class`.
/// signature: ()Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#arrayType()>
pub fn[T] Class::array_type(
  self : Class[T],
) -> Class[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__array_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
pub fn Class::array_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__as_subclass : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"asSubclass", b"(Ljava/lang/Class;)Ljava/lang/Class;", false,
)

///|
/// Casts this `Class` object to represent a subclass of the class represented by the specified class object.
/// signature: <U:Ljava/lang/Object;>(Ljava/lang/Class<TU;>;)Ljava/lang/Class<+TU;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#asSubclass(java.lang.Class)>
pub fn[T, U] Class::as_subclass(self : Class[T], clazz : Class[U]) -> Class[U] {
  let value = m_class__as_subclass.invoke_obj_obj(self.0, clazz.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
let m_class__canonical_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getCanonicalName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the canonical name of the underlying class as defined by The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getCanonicalName()>
pub fn[T] Class::canonical_name(self : Class[T]) -> String? {
  let value = m_class__canonical_name.invoke_string_0(self.0)
  value
}

///|
let m_class__cast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"cast", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Casts an object to the class or interface represented by this `Class` object.
/// signature: (Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/java/lang/Class#cast(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsObject] Class::cast(
  self : Class[T],
  obj : W?,
) -> T? {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_class__cast.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_class__class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getClassLoader", b"()Ljava/lang/ClassLoader;", false,
)

///|
/// Returns the class loader for the class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getClassLoader()>
pub fn[T] Class::class_loader(self : Class[T]) -> ClassLoader? {
  let value = m_class__class_loader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClassLoader::from_jobject(obj))
  }
}

///|
let m_class__classes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getClasses", b"()[Ljava/lang/Class;", false,
)

///|
/// Returns an array containing `Class` objects representing all the public classes and interfaces that are members of the class represented by this `Class` object.
/// signature: ()[Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getClasses()>
pub fn[T] Class::classes(
  self : Class[T],
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]] {
  let value = m_class__classes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__component_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"componentType", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the component type of this `Class`, if it describes an array type, or `null` otherwise.
/// signature: ()Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#componentType()>
pub fn[T] Class::component_type(
  self : Class[T],
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__component_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
pub fn Class::component_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__constructors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getConstructors", b"()[Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// Returns an array containing `Constructor` objects reflecting all the public constructors of the class represented by this `Class` object.
/// signature: ()[Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getConstructors()>
pub fn[T] Class::constructors(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Constructor[@JniRuntime.JObject]] {
  let value = m_class__constructors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declared_annotations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredAnnotations", b"()[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotations returned by this method are declaration annotations.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredAnnotations()>
pub fn[T] Class::declared_annotations(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangAnnotation.Annotation] {
  let value = m_class__declared_annotations.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declared_classes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredClasses", b"()[Ljava/lang/Class;", false,
)

///|
/// Returns an array of `Class` objects reflecting all the classes and interfaces declared as members of the class represented by this `Class` object.
/// signature: ()[Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredClasses()>
pub fn[T] Class::declared_classes(
  self : Class[T],
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]] {
  let value = m_class__declared_classes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declared_constructors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredConstructors", b"()[Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// Returns an array of `Constructor` objects reflecting all the constructors declared by the class represented by this `Class` object.
/// signature: ()[Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredConstructors()>
pub fn[T] Class::declared_constructors(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Constructor[@JniRuntime.JObject]] {
  let value = m_class__declared_constructors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declared_fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredFields", b"()[Ljava/lang/reflect/Field;", false,
)

///|
/// Returns an array of `Field` objects reflecting all the fields declared by the class or interface represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredFields()>
pub fn[T] Class::declared_fields(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Field] {
  let value = m_class__declared_fields.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declared_methods : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredMethods", b"()[Ljava/lang/reflect/Method;", false,
)

///|
/// Returns an array containing `Method` objects reflecting all the declared methods of the class or interface represented by this Class} object, including public, protected, default (package) access,
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredMethods()>
pub fn[T] Class::declared_methods(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Method] {
  let value = m_class__declared_methods.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__declaring_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaringClass", b"()Ljava/lang/Class;", false,
)

///|
/// If the class or interface represented by this `Class` object is a member of another class, returns the `Class` object representing the class in which it was declared.
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaringClass()>
pub fn[T] Class::declaring_class(
  self : Class[T],
) -> Class[@JniRuntime.JObject]? {
  let value = m_class__declaring_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class__descriptor_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"descriptorString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the descriptor string of the entity (class, interface, array class, primitive type, or `void`) represented by this `Class` object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#descriptorString()>
pub fn[T] Class::descriptor_string(
  self : Class[T],
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__descriptor_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Class::descriptor_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__desired_assertion_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"desiredAssertionStatus", b"()Z", false,
)

///|
/// Returns the assertion status that would be assigned to this class if it were to be initialized at the time this method is invoked.
/// Docs: <https://developer.android.com/reference/java/lang/Class#desiredAssertionStatus()>
pub fn[T] Class::desired_assertion_status(self : Class[T]) -> Bool {
  let value = m_class__desired_assertion_status.invoke_bool_0(self.0)
  value
}

///|
let m_class__enclosing_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getEnclosingClass", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the immediately enclosing class of the underlying class.
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getEnclosingClass()>
pub fn[T] Class::enclosing_class(
  self : Class[T],
) -> Class[@JniRuntime.JObject]? {
  let value = m_class__enclosing_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class__enclosing_constructor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getEnclosingConstructor", b"()Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// If this `Class` object represents a local or anonymous class within a constructor, returns a java.lang.reflect.Constructor Constructor} object representing the immediately enclosing
/// signature: ()Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getEnclosingConstructor()>
pub fn[T] Class::enclosing_constructor(
  self : Class[T],
) -> @JavaLangReflect.Constructor[@JniRuntime.JObject]? {
  let value = m_class__enclosing_constructor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Constructor::from_jobject(obj))
  }
}

///|
let m_class__enclosing_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getEnclosingMethod", b"()Ljava/lang/reflect/Method;", false,
)

///|
/// If this `Class` object represents a local or anonymous class within a method, returns a java.lang.reflect.Method Method} object representing the immediately enclosing method of the
/// Docs: <https://developer.android.com/reference/java/lang/Class#getEnclosingMethod()>
pub fn[T] Class::enclosing_method(self : Class[T]) -> @JavaLangReflect.Method? {
  let value = m_class__enclosing_method.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let m_class__enum_constants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getEnumConstants", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns the elements of this enum class or null if this Class object does not represent an enum class.
/// signature: ()[TT;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getEnumConstants()>
pub fn[T] Class::enum_constants(
  self : Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  let value = m_class__enum_constants.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_class__fields : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getFields", b"()[Ljava/lang/reflect/Field;", false,
)

///|
/// Returns an array containing `Field` objects reflecting all the accessible public fields of the class or interface represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getFields()>
pub fn[T] Class::fields(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Field] {
  let value = m_class__fields.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"forName", b"(Ljava/lang/String;)Ljava/lang/Class;", true,
)

///|
/// Returns the `Class` object associated with the class or interface with the given string name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#forName(java.lang.String)>
pub fn Class::for_name(
  class_name : String,
) -> Class[@JniRuntime.JObject] raise @JniRuntime.JniError {
  let args = m_class__for_name.borrow_args(1)
  args.set_string(0, class_name)
  let value = m_class__for_name.invoke_static_obj(args)
  args.drop_locals()
  m_class__for_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
let m_class__for_name_bool_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"forName", b"(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;",
  true,
)

///|
/// Returns the `Class` object associated with the class or interface with the given string name, using the given class loader.
/// signature: (Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#forName(java.lang.String,%20boolean,%20java.lang.ClassLoader)>
pub fn[T : IsClassLoader] Class::for_name_bool_class_loader(
  name : String,
  initialize : Bool,
  loader : T?,
) -> Class[@JniRuntime.JObject] raise @JniRuntime.JniError {
  let args = m_class__for_name_bool_class_loader.borrow_args(3)
  args.set_string(0, name)
  args.set_bool(1, initialize)
  let held2 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_class__for_name_bool_class_loader.invoke_static_obj(args)
  args.drop_locals()
  m_class__for_name_bool_class_loader.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
let m_class__generic_interfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getGenericInterfaces", b"()[Ljava/lang/reflect/Type;", false,
)

///|
/// Returns the `Type`s representing the interfaces directly implemented by the class or interface represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getGenericInterfaces()>
pub fn[T] Class::generic_interfaces(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Type] {
  let value = m_class__generic_interfaces.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__generic_superclass : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getGenericSuperclass", b"()Ljava/lang/reflect/Type;", false,
)

///|
/// Returns the `Type` representing the direct superclass of the entity (class, interface, primitive type or void) represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getGenericSuperclass()>
pub fn[T] Class::generic_superclass(self : Class[T]) -> @JavaLangReflect.Type? {
  let value = m_class__generic_superclass.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Type::from_jobject(obj))
  }
}

///|
let m_class__get_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getAnnotation", b"(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotation returned by this method is a declaration annotation.
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)TA;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getAnnotation(java.lang.Class)>
pub fn[T, A : @JniRuntime.JavaObject] Class::get_annotation(
  self : Class[T],
  annotation_class : Class[A],
) -> A? {
  let value = m_class__get_annotation.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
let m_class__get_annotations_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getAnnotationsByType", b"(Ljava/lang/Class;)[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotations returned by this method are declaration annotations.
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)[TA;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getAnnotationsByType(java.lang.Class)>
pub fn[T, A] Class::get_annotations_by_type(
  self : Class[T],
  annotation_class : Class[A],
) -> @JniRuntime.JObjectArray[A] {
  let value = m_class__get_annotations_by_type.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__get_component_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getComponentType", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the `Class` representing the component type of an array.
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getComponentType()>
pub fn[T] Class::get_component_type(
  self : Class[T],
) -> Class[@JniRuntime.JObject]? {
  let value = m_class__get_component_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class__get_constructor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getConstructor", b"([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// Returns a `Constructor` object that reflects the specified public constructor of the class represented by this `Class` object.
/// signature: ([Ljava/lang/Class<*>;)Ljava/lang/reflect/Constructor<TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getConstructor(java.lang.Class[])>
pub fn[T] Class::get_constructor(
  self : Class[T],
  parameter_types : @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]?,
) -> @JavaLangReflect.Constructor[T] raise @JniRuntime.JniError {
  let held0 = match parameter_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_class__get_constructor.invoke_obj_obj(self.0, held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Constructor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Constructor::from_jobject(obj)
  }
}

///|
let m_class__get_declared_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredAnnotation", b"(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotation returned by this method is a declaration annotation.
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)TA;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredAnnotation(java.lang.Class)>
pub fn[T, A : @JniRuntime.JavaObject] Class::get_declared_annotation(
  self : Class[T],
  annotation_class : Class[A],
) -> A? {
  let value = m_class__get_declared_annotation.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
let m_class__get_declared_annotations_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredAnnotationsByType", b"(Ljava/lang/Class;)[Ljava/lang/annotation/Annotation;",
  false,
)

///|
/// Note that any annotations returned by this method are declaration annotations.
/// signature: <A::Ljava/lang/annotation/Annotation;>(Ljava/lang/Class<TA;>;)[TA;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredAnnotationsByType(java.lang.Class)>
pub fn[T, A] Class::get_declared_annotations_by_type(
  self : Class[T],
  annotation_class : Class[A],
) -> @JniRuntime.JObjectArray[A] {
  let value = m_class__get_declared_annotations_by_type.invoke_obj_obj(
    self.0,
    annotation_class.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__get_declared_constructor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredConstructor", b"([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// Returns a `Constructor` object that reflects the specified constructor of the class or interface represented by this `Class` object.
/// signature: ([Ljava/lang/Class<*>;)Ljava/lang/reflect/Constructor<TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredConstructor(java.lang.Class[])>
pub fn[T] Class::get_declared_constructor(
  self : Class[T],
  parameter_types : @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]?,
) -> @JavaLangReflect.Constructor[T] raise @JniRuntime.JniError {
  let held0 = match parameter_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_class__get_declared_constructor.invoke_obj_obj(self.0, held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Constructor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Constructor::from_jobject(obj)
  }
}

///|
let m_class__get_declared_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredField", b"(Ljava/lang/String;)Ljava/lang/reflect/Field;",
  false,
)

///|
/// Returns a `Field` object that reflects the specified declared field of the class or interface represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredField(java.lang.String)>
pub fn[T] Class::get_declared_field(
  self : Class[T],
  name : String,
) -> @JavaLangReflect.Field raise @JniRuntime.JniError {
  let args = m_class__get_declared_field.borrow_args(1)
  args.set_string(0, name)
  let value = m_class__get_declared_field.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_declared_field.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Field::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Field::from_jobject(obj)
  }
}

///|
let m_class__get_declared_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getDeclaredMethod", b"(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;",
  false,
)

///|
/// Returns a `Method` object that reflects the specified declared method of the class or interface represented by this `Class` object.
/// signature: (Ljava/lang/String;[Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getDeclaredMethod(java.lang.String,%20java.lang.Class[])>
pub fn[T] Class::get_declared_method(
  self : Class[T],
  name : String,
  parameter_types : @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]?,
) -> @JavaLangReflect.Method raise @JniRuntime.JniError {
  let args = m_class__get_declared_method.borrow_args(2)
  args.set_string(0, name)
  let held1 = match parameter_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_class__get_declared_method.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_declared_method.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Method::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Method::from_jobject(obj)
  }
}

///|
let m_class__get_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getField", b"(Ljava/lang/String;)Ljava/lang/reflect/Field;",
  false,
)

///|
/// Returns a `Field` object that reflects the specified public member field of the class or interface represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getField(java.lang.String)>
pub fn[T] Class::get_field(
  self : Class[T],
  name : String,
) -> @JavaLangReflect.Field raise @JniRuntime.JniError {
  let args = m_class__get_field.borrow_args(1)
  args.set_string(0, name)
  let value = m_class__get_field.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_field.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Field::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Field::from_jobject(obj)
  }
}

///|
let m_class__get_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getMethod", b"(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;",
  false,
)

///|
/// Returns a `Method` object that reflects the specified public member method of the class or interface represented by this `Class` object.
/// signature: (Ljava/lang/String;[Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getMethod(java.lang.String,%20java.lang.Class[])>
pub fn[T] Class::get_method(
  self : Class[T],
  name : String,
  parameter_types : @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]?,
) -> @JavaLangReflect.Method raise @JniRuntime.JniError {
  let args = m_class__get_method.borrow_args(2)
  args.set_string(0, name)
  let held1 = match parameter_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_class__get_method.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_method.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.Method::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLangReflect.Method::from_jobject(obj)
  }
}

///|
let m_class__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getPackage", b"()Ljava/lang/Package;", false,
)

///|
/// Gets the package of this class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getPackage()>
pub fn[T] Class::get_package(self : Class[T]) -> Package? {
  let value = m_class__get_package.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Package::from_jobject(obj))
  }
}

///|
let m_class__get_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getResource", b"(Ljava/lang/String;)Ljava/net/URL;", false,
)

///|
/// Finds a resource with a given name.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getResource(java.lang.String)>
pub fn[T] Class::get_resource(
  self : Class[T],
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class__get_resource.borrow_args(1)
  args.set_string(0, name)
  let value = m_class__get_resource.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_resource.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class__get_resource_as_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getResourceAsStream", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  false,
)

///|
/// Finds a resource with a given name.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getResourceAsStream(java.lang.String)>
pub fn[T] Class::get_resource_as_stream(
  self : Class[T],
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class__get_resource_as_stream.borrow_args(1)
  args.set_string(0, name)
  let value = m_class__get_resource_as_stream.invoke_obj(self.0, args)
  args.drop_locals()
  m_class__get_resource_as_stream.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class__interfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getInterfaces", b"()[Ljava/lang/Class;", false,
)

///|
/// Returns the interfaces directly implemented by the class or interface represented by this `Class` object.
/// signature: ()[Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getInterfaces()>
pub fn[T] Class::interfaces(
  self : Class[T],
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]] {
  let value = m_class__interfaces.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__is_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isAnnotation", b"()Z", false,
)

///|
/// Returns true if this `Class` object represents an annotation interface.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isAnnotation()>
pub fn[T] Class::is_annotation(self : Class[T]) -> Bool {
  let value = m_class__is_annotation.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_annotation_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isAnnotationPresent", b"(Ljava/lang/Class;)Z", false,
)

///|
/// signature: (Ljava/lang/Class<+Ljava/lang/annotation/Annotation;>;)Z
/// Docs: <https://developer.android.com/reference/java/lang/Class#isAnnotationPresent(java.lang.Class)>
pub fn[T, W : IsClass] Class::is_annotation_present(
  self : Class[T],
  annotation_class : W,
) -> Bool {
  let value = m_class__is_annotation_present.invoke_bool_obj(
    self.0,
    annotation_class.as_class().as_jobject(),
  )
  value
}

///|
let m_class__is_anonymous_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isAnonymousClass", b"()Z", false,
)

///|
/// Returns `true` if and only if the underlying class is an anonymous class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isAnonymousClass()>
pub fn[T] Class::is_anonymous_class(self : Class[T]) -> Bool {
  let value = m_class__is_anonymous_class.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isArray", b"()Z", false,
)

///|
/// Determines if this `Class` object represents an array class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isArray()>
pub fn[T] Class::is_array(self : Class[T]) -> Bool {
  let value = m_class__is_array.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_assignable_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isAssignableFrom", b"(Ljava/lang/Class;)Z", false,
)

///|
/// Determines if the class or interface represented by this `Class` object is either the same as, or is a superclass or superinterface of, the class or interface represented by the specified `Class`
/// signature: (Ljava/lang/Class<*>;)Z
/// Docs: <https://developer.android.com/reference/java/lang/Class#isAssignableFrom(java.lang.Class)>
pub fn[T, W : IsClass] Class::is_assignable_from(
  self : Class[T],
  cls : W,
) -> Bool {
  let value = m_class__is_assignable_from.invoke_bool_obj(
    self.0,
    cls.as_class().as_jobject(),
  )
  value
}

///|
let m_class__is_enum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isEnum", b"()Z", false,
)

///|
/// Returns true if and only if this class was declared as an enum in the source code.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isEnum()>
pub fn[T] Class::is_enum(self : Class[T]) -> Bool {
  let value = m_class__is_enum.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isInstance", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Determines if the specified `Object` is assignment-compatible with the object represented by this `Class`.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isInstance(java.lang.Object)>
pub fn[T, W : IsObject] Class::is_instance(self : Class[T], obj : W?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_class__is_instance.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_class__is_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isInterface", b"()Z", false,
)

///|
/// Determines if this `Class` object represents an interface type.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isInterface()>
pub fn[T] Class::is_interface(self : Class[T]) -> Bool {
  let value = m_class__is_interface.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_local_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isLocalClass", b"()Z", false,
)

///|
/// Returns `true` if and only if the underlying class is a local class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isLocalClass()>
pub fn[T] Class::is_local_class(self : Class[T]) -> Bool {
  let value = m_class__is_local_class.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_member_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isMemberClass", b"()Z", false,
)

///|
/// Returns `true` if and only if the underlying class is a member class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isMemberClass()>
pub fn[T] Class::is_member_class(self : Class[T]) -> Bool {
  let value = m_class__is_member_class.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_nestmate_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isNestmateOf", b"(Ljava/lang/Class;)Z", false,
)

///|
/// Determines if the given `Class` is a nestmate of the class or interface represented by this `Class` object.
/// signature: (Ljava/lang/Class<*>;)Z
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#isNestmateOf(java.lang.Class)>
pub fn[T, W : IsClass] Class::is_nestmate_of(
  self : Class[T],
  c : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__is_nestmate_of.invoke_bool_obj(
    self.0,
    c.as_class().as_jobject(),
  )
  value
}

///|
pub fn Class::is_nestmate_of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__is_primitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isPrimitive", b"()Z", false,
)

///|
/// Determines if the specified `Class` object represents a primitive type.
/// Docs: <https://developer.android.com/reference/java/lang/Class#isPrimitive()>
pub fn[T] Class::is_primitive(self : Class[T]) -> Bool {
  let value = m_class__is_primitive.invoke_bool_0(self.0)
  value
}

///|
let m_class__is_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isRecord", b"()Z", false,
)

///|
/// Returns `true` if and only if this class is a record class.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#isRecord()>
pub fn[T] Class::is_record(self : Class[T]) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__is_record.invoke_bool_0(self.0)
  value
}

///|
pub fn Class::is_record_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__is_sealed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isSealed", b"()Z", false,
)

///|
/// Returns `true` if and only if this `Class` object represents a sealed class or interface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#isSealed()>
pub fn[T] Class::is_sealed(self : Class[T]) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__is_sealed.invoke_bool_0(self.0)
  value
}

///|
pub fn Class::is_sealed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__is_synthetic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"isSynthetic", b"()Z", false,
)

///|
/// `{@code true` if and only if this class has the synthetic modifier bit set}
/// Docs: <https://developer.android.com/reference/java/lang/Class#isSynthetic()>
pub fn[T] Class::is_synthetic(self : Class[T]) -> Bool {
  let value = m_class__is_synthetic.invoke_bool_0(self.0)
  value
}

///|
let m_class__methods : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getMethods", b"()[Ljava/lang/reflect/Method;", false,
)

///|
/// Returns an array containing `Method` objects reflecting all the public methods of the class or interface represented by this Class} object, including those declared by the class or
/// Docs: <https://developer.android.com/reference/java/lang/Class#getMethods()>
pub fn[T] Class::methods(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.Method] {
  let value = m_class__methods.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_class__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getModifiers", b"()I", false,
)

///|
/// Returns the Java language modifiers for this class or interface, encoded in an integer.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getModifiers()>
pub fn[T] Class::modifiers(self : Class[T]) -> Int32 {
  let value = m_class__modifiers.invoke_i32_0(self.0)
  value
}

///|
let m_class__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the entity (class, interface, array class, primitive type, or void) represented by this `Class` object.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getName()>
pub fn[T] Class::name(self : Class[T]) -> String {
  let value = m_class__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_class__nest_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getNestHost", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the nest host of the nest to which the class or interface represented by this `Class` object belongs.
/// signature: ()Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#getNestHost()>
pub fn[T] Class::nest_host(
  self : Class[T],
) -> Class[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__nest_host.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
pub fn Class::nest_host_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__nest_members : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getNestMembers", b"()[Ljava/lang/Class;", false,
)

///|
/// Returns an array containing `Class` objects representing all the classes and interfaces that are members of the nest to which the class or interface represented by this `Class` object
/// signature: ()[Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#getNestMembers()>
pub fn[T] Class::nest_members(
  self : Class[T],
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__nest_members.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn Class::nest_members_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"newInstance", b"()Ljava/lang/Object;", false,
)

///|
/// Creates a new instance of the class represented by this `Class` object.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/lang/Class#newInstance()>
pub fn[T : @JniRuntime.JavaObject] Class::new_instance(
  self : Class[T],
) -> T raise @JniRuntime.JniError {
  let value = m_class__new_instance.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_class__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the fully qualified package name.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#getPackageName()>
pub fn[T] Class::package_name(
  self : Class[T],
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_class__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Class::package_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_class__permitted_subclasses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getPermittedSubclasses", b"()[Ljava/lang/Class;", false,
)

///|
/// Returns an array containing `Class` objects representing the direct subinterfaces or subclasses permitted to extend or implement this class or interface if it is sealed.
/// signature: ()[Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#getPermittedSubclasses()>
pub fn[T] Class::permitted_subclasses(
  self : Class[T],
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__permitted_subclasses.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Class::permitted_subclasses_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__protection_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getProtectionDomain", b"()Ljava/security/ProtectionDomain;",
  false,
)

///|
/// Returns the `ProtectionDomain` of this class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getProtectionDomain()>
pub fn[T] Class::protection_domain(
  self : Class[T],
) -> @JavaSecurity.ProtectionDomain? {
  let value = m_class__protection_domain.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.ProtectionDomain::from_jobject(obj))
  }
}

///|
let m_class__record_components : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getRecordComponents", b"()[Ljava/lang/reflect/RecordComponent;",
  false,
)

///|
/// Returns an array of `RecordComponent` objects representing all the record components of this record class, or `null` if this class is not a record class.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Class#getRecordComponents()>
pub fn[T] Class::record_components(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.RecordComponent]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_class__record_components.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Class::record_components_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_class__signers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getSigners", b"()[Ljava/lang/Object;", false,
)

///|
/// Gets the signers of this class.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getSigners()>
pub fn[T] Class::signers(self : Class[T]) -> @JniRuntime.JObjectArray[Object]? {
  let value = m_class__signers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_class__simple_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getSimpleName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the simple name of the underlying class as given in the source code.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getSimpleName()>
pub fn[T] Class::simple_name(self : Class[T]) -> String {
  let value = m_class__simple_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_class__superclass : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getSuperclass", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the `Class` representing the direct superclass of the entity (class, interface, primitive type or void) represented by this `Class`.
/// signature: ()Ljava/lang/Class<-TT;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getSuperclass()>
pub fn[T] Class::superclass(self : Class[T]) -> Class[@JniRuntime.JObject]? {
  let value = m_class__superclass.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class__to_generic_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"toGenericString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string describing this `Class`, including information about modifiers and type parameters.
/// Docs: <https://developer.android.com/reference/java/lang/Class#toGenericString()>
pub fn[T] Class::to_generic_string(self : Class[T]) -> String {
  let value = m_class__to_generic_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_class__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Converts the object to a string.
/// Docs: <https://developer.android.com/reference/java/lang/Class#toString()>
pub fn[T] Class::to_string_(self : Class[T]) -> String {
  let value = m_class__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_class__type_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getTypeName", b"()Ljava/lang/String;", false,
)

///|
/// Return an informative string for the name of this class or interface.
/// Docs: <https://developer.android.com/reference/java/lang/Class#getTypeName()>
pub fn[T] Class::type_name(self : Class[T]) -> String {
  let value = m_class__type_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_class__type_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Class", b"getTypeParameters", b"()[Ljava/lang/reflect/TypeVariable;",
  false,
)

///|
/// Returns an array of `TypeVariable` objects that represent the type variables declared by the generic declaration represented by this `GenericDeclaration` object, in declaration order.
/// signature: ()[Ljava/lang/reflect/TypeVariable<Ljava/lang/Class<TT;>;>;
/// Docs: <https://developer.android.com/reference/java/lang/Class#getTypeParameters()>
pub fn[T] Class::type_parameters(
  self : Class[T],
) -> @JniRuntime.JObjectArray[@JavaLangReflect.TypeVariable[Class[T]]] {
  let value = m_class__type_parameters.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}
