///|
/// A class loader is an object that is responsible for loading classes.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader>
/// java: java.lang.ClassLoader
pub struct ClassLoader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClassLoader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClassLoader with fn from_jobject(obj) {
  ClassLoader(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClassLoader with fn static_class_name() {
  Some(b"java/lang/ClassLoader")
}

///|
pub impl Eq for ClassLoader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClassLoader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClassLoader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClassLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClassLoader with Eq::{equal, not_equal}

///|
pub extend ClassLoader with Hash::{hash_combine, hash}

///|
pub extend ClassLoader with Show::{output, to_string}

///|
pub impl @debug.Debug for ClassLoader with fn to_repr(self) {
  @debug.Repr::opaque_("ClassLoader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ClassLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsClassLoader {
  fn as_class_loader(Self) -> ClassLoader
}

///|
pub impl IsClassLoader for ClassLoader with fn as_class_loader(self) {
  self
}

///|
pub extend ClassLoader with IsClassLoader::{as_class_loader}

///|
pub impl IsObject for ClassLoader with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ClassLoader with IsObject::{as_object}

///|
let m_class_loader__clear_assertion_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"clearAssertionStatus", b"()V", false,
)

///|
/// Sets the default assertion status for this class loader to `false` and discards any package defaults or class assertion status settings associated with the class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#clearAssertionStatus()>
pub fn ClassLoader::clear_assertion_status(self : ClassLoader) -> Unit {
  m_class_loader__clear_assertion_status.invoke_void_0(self.0)
}

///|
let m_class_loader__define_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"defineClass", b"(Ljava/lang/String;Ljava/nio/ByteBuffer;Ljava/security/ProtectionDomain;)Ljava/lang/Class;",
  false,
)

///|
/// Converts a `java.nio.ByteBuffer ByteBuffer` into an instance of class `Class`, with the given `ProtectionDomain`.
/// signature: (Ljava/lang/String;Ljava/nio/ByteBuffer;Ljava/security/ProtectionDomain;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(java.lang.String,%20java.nio.ByteBuffer,%20java.security.ProtectionDomain)>
pub fn[T : @JavaSecurity.IsProtectionDomain] ClassLoader::define_class(
  self : ClassLoader,
  name : String,
  b : @JniRuntime.JObject,
  protection_domain : T,
) -> Class[@JniRuntime.JObject]? {
  let args = m_class_loader__define_class.borrow_args(3)
  args.set_string(0, name)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let held2 = protection_domain.as_protection_domain().as_jobject()
  args.set_obj(2, held2)
  let value = m_class_loader__define_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__define_class.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__define_class_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"defineClass", b"(Ljava/lang/String;[BII)Ljava/lang/Class;",
  false,
)

///|
/// Converts an array of bytes into an instance of class `Class`.
/// signature: (Ljava/lang/String;[BII)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(java.lang.String,%20byte[],%20int,%20int)>
pub fn ClassLoader::define_class_array_byte_int_int(
  self : ClassLoader,
  name : String,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Class[@JniRuntime.JObject]? {
  let args = m_class_loader__define_class_array_byte_int_int.borrow_args(4)
  args.set_string(0, name)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, off)
  args.set_i32(3, len)
  let value = m_class_loader__define_class_array_byte_int_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_class_loader__define_class_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__define_class_array_byte_int_int_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"defineClass", b"([BII)Ljava/lang/Class;", false,
)

///|
/// Converts an array of bytes into an instance of class `Class`.
/// signature: ([BII)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(byte[],%20int,%20int)>
pub fn ClassLoader::define_class_array_byte_int_int_class(
  self : ClassLoader,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Class[@JniRuntime.JObject]? {
  let args = m_class_loader__define_class_array_byte_int_int_class.borrow_args(
    3,
  )
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_class_loader__define_class_array_byte_int_int_class.invoke_obj(
    self.0,
    args,
  )
  m_class_loader__define_class_array_byte_int_int_class.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__define_class_array_byte_int_int_protection_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"defineClass", b"(Ljava/lang/String;[BIILjava/security/ProtectionDomain;)Ljava/lang/Class;",
  false,
)

///|
/// Converts an array of bytes into an instance of class `Class`, with a given `ProtectionDomain`.
/// signature: (Ljava/lang/String;[BIILjava/security/ProtectionDomain;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(java.lang.String,%20byte[],%20int,%20int,%20java.security.ProtectionDomain)>
pub fn[T : @JavaSecurity.IsProtectionDomain] ClassLoader::define_class_array_byte_int_int_protection_domain(
  self : ClassLoader,
  name : String,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
  protection_domain : T,
) -> Class[@JniRuntime.JObject]? {
  let args = m_class_loader__define_class_array_byte_int_int_protection_domain.borrow_args(
    5,
  )
  args.set_string(0, name)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, off)
  args.set_i32(3, len)
  let held4 = protection_domain.as_protection_domain().as_jobject()
  args.set_obj(4, held4)
  let value = m_class_loader__define_class_array_byte_int_int_protection_domain.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_class_loader__define_class_array_byte_int_int_protection_domain.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__define_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"definePackage", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Ljava/lang/Package;",
  false,
)

///|
/// Defines a package by name in this `ClassLoader`.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#definePackage(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.net.URL)>
pub fn ClassLoader::define_package(
  self : ClassLoader,
  name : String,
  spec_title : String,
  spec_version : String,
  spec_vendor : String,
  impl_title : String,
  impl_version : String,
  impl_vendor : String,
  seal_base : @JniRuntime.JObject,
) -> Package? {
  let args = m_class_loader__define_package.borrow_args(8)
  args.set_string(0, name)
  args.set_string(1, spec_title)
  args.set_string(2, spec_version)
  args.set_string(3, spec_vendor)
  args.set_string(4, impl_title)
  args.set_string(5, impl_version)
  args.set_string(6, impl_vendor)
  let held7 = seal_base.as_jobject()
  args.set_obj(7, held7)
  let value = m_class_loader__define_package.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__define_package.release_args()
  @JniRuntime.keepalive(held7)
  match value {
    None => None
    Some(obj) => Some(Package::from_jobject(obj))
  }
}

///|
let m_class_loader__find_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findClass", b"(Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// Finds the class with the specified binary name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findClass(java.lang.String)>
pub fn ClassLoader::find_class(
  self : ClassLoader,
  name : String,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_class_loader__find_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__find_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__find_class.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__find_library : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findLibrary", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the absolute path name of a native library.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findLibrary(java.lang.String)>
pub fn ClassLoader::find_library(
  self : ClassLoader,
  libname : String,
) -> String? {
  let args = m_class_loader__find_library.borrow_args(1)
  args.set_string(0, libname)
  let value = m_class_loader__find_library.invoke_string(self.0, args)
  args.drop_locals()
  m_class_loader__find_library.release_args()
  value
}

///|
let m_class_loader__find_loaded_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findLoadedClass", b"(Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// Returns the class with the given binary name if this loader has been recorded by the Java virtual machine as an initiating loader of a class with that binary name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findLoadedClass(java.lang.String)>
pub fn ClassLoader::find_loaded_class(
  self : ClassLoader,
  name : String,
) -> Class[@JniRuntime.JObject]? {
  let args = m_class_loader__find_loaded_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__find_loaded_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__find_loaded_class.release_args()
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__find_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findResource", b"(Ljava/lang/String;)Ljava/net/URL;",
  false,
)

///|
/// Finds the resource with the given name.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findResource(java.lang.String)>
pub fn ClassLoader::find_resource(
  self : ClassLoader,
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class_loader__find_resource.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__find_resource.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__find_resource.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__find_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findResources", b"(Ljava/lang/String;)Ljava/util/Enumeration;",
  false,
)

///|
/// Returns an enumeration of `java.net.URL URL` objects representing all the resources with the given name.
/// signature: (Ljava/lang/String;)Ljava/util/Enumeration<Ljava/net/URL;>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findResources(java.lang.String)>
pub fn ClassLoader::find_resources(
  self : ClassLoader,
  name : String,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_class_loader__find_resources.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__find_resources.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__find_resources.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__find_system_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"findSystemClass", b"(Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// Finds a class with the specified binary name, loading it if necessary.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findSystemClass(java.lang.String)>
pub fn ClassLoader::find_system_class(
  self : ClassLoader,
  name : String,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_class_loader__find_system_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__find_system_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__find_system_class.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getPackage", b"(Ljava/lang/String;)Ljava/lang/Package;",
  false,
)

///|
/// Finds a package by name in this class loader and its ancestors.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getPackage(java.lang.String)>
pub fn ClassLoader::get_package(self : ClassLoader, name : String) -> Package? {
  let args = m_class_loader__get_package.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_package.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__get_package.release_args()
  match value {
    None => None
    Some(obj) => Some(Package::from_jobject(obj))
  }
}

///|
let m_class_loader__get_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getResource", b"(Ljava/lang/String;)Ljava/net/URL;",
  false,
)

///|
/// Finds the resource with the given name.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getResource(java.lang.String)>
pub fn ClassLoader::get_resource(
  self : ClassLoader,
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class_loader__get_resource.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_resource.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__get_resource.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__get_resource_as_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getResourceAsStream", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  false,
)

///|
/// Returns an input stream for reading the specified resource.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getResourceAsStream(java.lang.String)>
pub fn ClassLoader::get_resource_as_stream(
  self : ClassLoader,
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class_loader__get_resource_as_stream.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_resource_as_stream.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__get_resource_as_stream.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__get_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getResources", b"(Ljava/lang/String;)Ljava/util/Enumeration;",
  false,
)

///|
/// Finds all the resources with the given name.
/// signature: (Ljava/lang/String;)Ljava/util/Enumeration<Ljava/net/URL;>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getResources(java.lang.String)>
pub fn ClassLoader::get_resources(
  self : ClassLoader,
  name : String,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_class_loader__get_resources.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_resources.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__get_resources.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__get_system_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getSystemResource", b"(Ljava/lang/String;)Ljava/net/URL;",
  true,
)

///|
/// Find a resource of the specified name from the search path used to load classes.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getSystemResource(java.lang.String)>
pub fn ClassLoader::get_system_resource(name : String) -> @JniRuntime.JObject? {
  let args = m_class_loader__get_system_resource.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_system_resource.invoke_static_obj(args)
  args.drop_locals()
  m_class_loader__get_system_resource.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__get_system_resource_as_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getSystemResourceAsStream", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  true,
)

///|
/// Open for reading, a resource of the specified name from the search path used to load classes.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getSystemResourceAsStream(java.lang.String)>
pub fn ClassLoader::get_system_resource_as_stream(
  name : String,
) -> @JniRuntime.JObject? {
  let args = m_class_loader__get_system_resource_as_stream.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_system_resource_as_stream.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_class_loader__get_system_resource_as_stream.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__get_system_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getSystemResources", b"(Ljava/lang/String;)Ljava/util/Enumeration;",
  true,
)

///|
/// Finds all resources of the specified name from the search path used to load classes.
/// signature: (Ljava/lang/String;)Ljava/util/Enumeration<Ljava/net/URL;>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getSystemResources(java.lang.String)>
pub fn ClassLoader::get_system_resources(
  name : String,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let args = m_class_loader__get_system_resources.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__get_system_resources.invoke_static_obj(args)
  args.drop_locals()
  m_class_loader__get_system_resources.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_class_loader__load_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"loadClass", b"(Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// Loads the class with the specified binary name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#loadClass(java.lang.String)>
pub fn ClassLoader::load_class(
  self : ClassLoader,
  name : String,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_class_loader__load_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_class_loader__load_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__load_class.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__load_class_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"loadClass", b"(Ljava/lang/String;Z)Ljava/lang/Class;",
  false,
)

///|
/// Loads the class with the specified binary name.
/// signature: (Ljava/lang/String;Z)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#loadClass(java.lang.String,%20boolean)>
pub fn ClassLoader::load_class_bool(
  self : ClassLoader,
  name : String,
  resolve : Bool,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_class_loader__load_class_bool.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, resolve)
  let value = m_class_loader__load_class_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_class_loader__load_class_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_class_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"<init>", b"()V", false,
)

///|
/// Creates a new class loader using the `ClassLoader` returned by the method `#getSystemClassLoader()` getSystemClassLoader()} as the parent class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#ClassLoader()>
pub fn ClassLoader::new() -> ClassLoader {
  let made = m_class_loader__new.invoke_new_0()
  match made {
    Some(obj) => ClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_loader__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"<init>", b"(Ljava/lang/ClassLoader;)V", false,
)

///|
/// Creates a new class loader using the specified parent class loader for delegation.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#ClassLoader(java.lang.ClassLoader)>
pub fn[T : IsClassLoader] ClassLoader::new_class_loader(
  parent : T,
) -> ClassLoader {
  let made = m_class_loader__new_class_loader.invoke_new_obj(
    parent.as_class_loader().as_jobject(),
  )
  match made {
    Some(obj) => ClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_loader__packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getPackages", b"()[Ljava/lang/Package;", false,
)

///|
/// Returns all of the `Package`s that have been defined by this class loader and its ancestors.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getPackages()>
pub fn ClassLoader::packages(
  self : ClassLoader,
) -> @JniRuntime.JObjectArray[Package]? {
  let value = m_class_loader__packages.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_class_loader__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getParent", b"()Ljava/lang/ClassLoader;", false,
)

///|
/// Returns the parent class loader for delegation.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getParent()>
pub fn ClassLoader::parent(self : ClassLoader) -> ClassLoader? {
  let value = m_class_loader__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClassLoader::from_jobject(obj))
  }
}

///|
let m_class_loader__register_as_parallel_capable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"registerAsParallelCapable", b"()Z", true,
)

///|
/// Registers the caller as `#isRegisteredAsParallelCapable() parallel capable`.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#registerAsParallelCapable()>
pub fn ClassLoader::register_as_parallel_capable() -> Bool {
  let value = m_class_loader__register_as_parallel_capable.invoke_static_bool_0()
  value
}

///|
let m_class_loader__resolve_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"resolveClass", b"(Ljava/lang/Class;)V", false,
)

///|
/// Links the specified class.
/// signature: (Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#resolveClass(java.lang.Class)>
pub fn[T : IsClass] ClassLoader::resolve_class(
  self : ClassLoader,
  c : T,
) -> Unit {
  m_class_loader__resolve_class.invoke_void_obj(
    self.0,
    c.as_class().as_jobject(),
  )
}

///|
let m_class_loader__set_class_assertion_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"setClassAssertionStatus", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Sets the desired assertion status for the named top-level class in this class loader and any nested classes contained therein.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setClassAssertionStatus(java.lang.String,%20boolean)>
pub fn ClassLoader::set_class_assertion_status(
  self : ClassLoader,
  class_name : String,
  enabled : Bool,
) -> Unit {
  let args = m_class_loader__set_class_assertion_status.borrow_args(2)
  args.set_string(0, class_name)
  args.set_bool(1, enabled)
  m_class_loader__set_class_assertion_status.invoke_void(self.0, args)
  args.drop_locals()
  m_class_loader__set_class_assertion_status.release_args()
}

///|
let m_class_loader__set_default_assertion_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"setDefaultAssertionStatus", b"(Z)V", false,
)

///|
/// Sets the default assertion status for this class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setDefaultAssertionStatus(boolean)>
pub fn ClassLoader::set_default_assertion_status(
  self : ClassLoader,
  enabled : Bool,
) -> Unit {
  m_class_loader__set_default_assertion_status.invoke_void_bool(self.0, enabled)
}

///|
let m_class_loader__set_package_assertion_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"setPackageAssertionStatus", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Sets the package default assertion status for the named package.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setPackageAssertionStatus(java.lang.String,%20boolean)>
pub fn ClassLoader::set_package_assertion_status(
  self : ClassLoader,
  package_name : String,
  enabled : Bool,
) -> Unit {
  let args = m_class_loader__set_package_assertion_status.borrow_args(2)
  args.set_string(0, package_name)
  args.set_bool(1, enabled)
  m_class_loader__set_package_assertion_status.invoke_void(self.0, args)
  args.drop_locals()
  m_class_loader__set_package_assertion_status.release_args()
}

///|
let m_class_loader__set_signers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"setSigners", b"(Ljava/lang/Class;[Ljava/lang/Object;)V",
  false,
)

///|
/// Sets the signers of a class.
/// signature: (Ljava/lang/Class<*>;[Ljava/lang/Object;)V
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setSigners(java.lang.Class,%20java.lang.Object[])>
pub fn[T : IsClass] ClassLoader::set_signers(
  self : ClassLoader,
  c : T,
  signers : @JniRuntime.JObjectArray[Object],
) -> Unit {
  m_class_loader__set_signers.invoke_void_obj_obj(
    self.0,
    c.as_class().as_jobject(),
    signers.as_jobject(),
  )
}

///|
let m_class_loader__system_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassLoader", b"getSystemClassLoader", b"()Ljava/lang/ClassLoader;",
  true,
)

///|
/// Returns the system class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getSystemClassLoader()>
pub fn ClassLoader::system_class_loader() -> ClassLoader? {
  let value = m_class_loader__system_class_loader.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ClassLoader::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClassLoader::cast(obj : T) -> ClassLoader? {
  @JniRuntime.cast(obj.as_jobject())
}
