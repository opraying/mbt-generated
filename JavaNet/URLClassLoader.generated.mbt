///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader>
/// java: java.net.URLClassLoader
pub struct URLClassLoader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLClassLoader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLClassLoader with fn from_jobject(obj) {
  URLClassLoader(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLClassLoader with fn static_class_name() {
  Some(b"java/net/URLClassLoader")
}

///|
pub impl Eq for URLClassLoader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLClassLoader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLClassLoader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLClassLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLClassLoader with Eq::{equal, not_equal}

///|
pub extend URLClassLoader with Hash::{hash_combine, hash}

///|
pub extend URLClassLoader with Show::{output, to_string}

///|
pub impl @debug.Debug for URLClassLoader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URLClassLoader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URLClassLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLClassLoader {
  fn as_url_class_loader(Self) -> URLClassLoader
}

///|
pub impl IsURLClassLoader for URLClassLoader with fn as_url_class_loader(self) {
  self
}

///|
pub extend URLClassLoader with IsURLClassLoader::{as_url_class_loader}

///|
pub impl @JavaIo.IsCloseable for URLClassLoader with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend URLClassLoader with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for URLClassLoader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend URLClassLoader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsClassLoader for URLClassLoader with fn as_class_loader(
  self,
) {
  @JavaLang.ClassLoader::from_jobject(self.0)
}

///|
pub extend URLClassLoader with @JavaLang.IsClassLoader::{as_class_loader}

///|
pub impl @JavaLang.IsObject for URLClassLoader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLClassLoader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsSecureClassLoader for URLClassLoader with fn as_secure_class_loader(
  self,
) {
  @JavaSecurity.SecureClassLoader::from_jobject(self.0)
}

///|
pub extend URLClassLoader with @JavaSecurity.IsSecureClassLoader::{
  as_secure_class_loader,
}

///|
let m_url_class_loader__add_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"addURL", b"(Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#addURL(java.net.URL)>
pub fn[T : IsURL] URLClassLoader::add_url(
  self : URLClassLoader,
  url : T,
) -> Unit {
  m_url_class_loader__add_url.invoke_void_obj(self.0, url.as_url().as_jobject())
}

///|
let m_url_class_loader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#close()>
pub fn URLClassLoader::close(
  self : URLClassLoader,
) -> Unit raise @JniRuntime.JniError {
  m_url_class_loader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_url_class_loader__define_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"definePackage", b"(Ljava/lang/String;Ljava/util/jar/Manifest;Ljava/net/URL;)Ljava/lang/Package;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#definePackage(java.lang.String,%20java.util.jar.Manifest,%20java.net.URL)>
pub fn[T1 : @JavaUtilJar.IsManifest, T2 : IsURL] URLClassLoader::define_package(
  self : URLClassLoader,
  name : String,
  man : T1,
  url : T2,
) -> @JavaLang.Package? {
  let args = m_url_class_loader__define_package.borrow_args(3)
  args.set_string(0, name)
  let held1 = man.as_manifest().as_jobject()
  args.set_obj(1, held1)
  let held2 = url.as_url().as_jobject()
  args.set_obj(2, held2)
  let value = m_url_class_loader__define_package.invoke_obj(self.0, args)
  args.drop_locals()
  m_url_class_loader__define_package.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Package::from_jobject(obj))
  }
}

///|
let m_url_class_loader__find_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"findClass", b"(Ljava/lang/String;)Ljava/lang/Class;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#findClass(java.lang.String)>
pub fn URLClassLoader::find_class(
  self : URLClassLoader,
  name : String,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let args = m_url_class_loader__find_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_url_class_loader__find_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_url_class_loader__find_class.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_url_class_loader__find_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"findResource", b"(Ljava/lang/String;)Ljava/net/URL;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#findResource(java.lang.String)>
pub fn URLClassLoader::find_resource(
  self : URLClassLoader,
  name : String,
) -> URL? {
  let args = m_url_class_loader__find_resource.borrow_args(1)
  args.set_string(0, name)
  let value = m_url_class_loader__find_resource.invoke_obj(self.0, args)
  args.drop_locals()
  m_url_class_loader__find_resource.release_args()
  match value {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
let m_url_class_loader__find_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"findResources", b"(Ljava/lang/String;)Ljava/util/Enumeration;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Enumeration<Ljava/net/URL;>;
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#findResources(java.lang.String)>
pub fn URLClassLoader::find_resources(
  self : URLClassLoader,
  name : String,
) -> @JavaUtil.Enumeration[URL]? raise @JniRuntime.JniError {
  let args = m_url_class_loader__find_resources.borrow_args(1)
  args.set_string(0, name)
  let value = m_url_class_loader__find_resources.invoke_obj(self.0, args)
  args.drop_locals()
  m_url_class_loader__find_resources.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
let m_url_class_loader__get_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"getPermissions", b"(Ljava/security/CodeSource;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#getPermissions(java.security.CodeSource)>
pub fn[T : @JavaSecurity.IsCodeSource] URLClassLoader::get_permissions(
  self : URLClassLoader,
  codesource : T,
) -> @JavaSecurity.PermissionCollection? {
  let value = m_url_class_loader__get_permissions.invoke_obj_obj(
    self.0,
    codesource.as_code_source().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.PermissionCollection::from_jobject(obj))
  }
}

///|
let m_url_class_loader__get_resource_as_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"getResourceAsStream", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#getResourceAsStream(java.lang.String)>
pub fn URLClassLoader::get_resource_as_stream(
  self : URLClassLoader,
  name : String,
) -> @JavaIo.InputStream? {
  let args = m_url_class_loader__get_resource_as_stream.borrow_args(1)
  args.set_string(0, name)
  let value = m_url_class_loader__get_resource_as_stream.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_class_loader__get_resource_as_stream.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_url_class_loader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"<init>", b"([Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#URLClassLoader(java.net.URL[])>
pub fn URLClassLoader::new(
  urls : @JniRuntime.JObjectArray[URL],
) -> URLClassLoader {
  let made = m_url_class_loader__new.invoke_new_obj(urls.as_jobject())
  match made {
    Some(obj) => URLClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_class_loader__new_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"<init>", b"([Ljava/net/URL;Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#URLClassLoader(java.net.URL[],%20java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] URLClassLoader::new_class_loader(
  urls : @JniRuntime.JObjectArray[URL],
  parent : T,
) -> URLClassLoader {
  let args = m_url_class_loader__new_class_loader.borrow_args(2)
  let held0 = urls.as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let made = m_url_class_loader__new_class_loader.invoke_new(args)
  m_url_class_loader__new_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => URLClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_class_loader__new_class_loader_url_stream_handler_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"<init>", b"([Ljava/net/URL;Ljava/lang/ClassLoader;Ljava/net/URLStreamHandlerFactory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#URLClassLoader(java.net.URL[],%20java.lang.ClassLoader,%20java.net.URLStreamHandlerFactory)>
pub fn[T1 : @JavaLang.IsClassLoader, T2 : IsURLStreamHandlerFactory] URLClassLoader::new_class_loader_url_stream_handler_factory(
  urls : @JniRuntime.JObjectArray[URL],
  parent : T1,
  factory : T2,
) -> URLClassLoader {
  let args = m_url_class_loader__new_class_loader_url_stream_handler_factory.borrow_args(
    3,
  )
  let held0 = urls.as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let held2 = factory.as_url_stream_handler_factory().as_jobject()
  args.set_obj(2, held2)
  let made = m_url_class_loader__new_class_loader_url_stream_handler_factory.invoke_new(
    args,
  )
  m_url_class_loader__new_class_loader_url_stream_handler_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => URLClassLoader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLClassLoader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_class_loader__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"newInstance", b"([Ljava/net/URL;)Ljava/net/URLClassLoader;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#newInstance(java.net.URL[])>
pub fn URLClassLoader::new_instance(
  urls : @JniRuntime.JObjectArray[URL],
) -> URLClassLoader? {
  let value = m_url_class_loader__new_instance.invoke_static_obj_obj(
    urls.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(URLClassLoader::from_jobject(obj))
  }
}

///|
let m_url_class_loader__new_instance_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"newInstance", b"([Ljava/net/URL;Ljava/lang/ClassLoader;)Ljava/net/URLClassLoader;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#newInstance(java.net.URL[],%20java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] URLClassLoader::new_instance_class_loader(
  urls : @JniRuntime.JObjectArray[URL],
  parent : T,
) -> URLClassLoader? {
  let args = m_url_class_loader__new_instance_class_loader.borrow_args(2)
  let held0 = urls.as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_class_loader__new_instance_class_loader.invoke_static_obj(
    args,
  )
  m_url_class_loader__new_instance_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(URLClassLoader::from_jobject(obj))
  }
}

///|
let m_url_class_loader__ur_ls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLClassLoader", b"getURLs", b"()[Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLClassLoader#getURLs()>
pub fn URLClassLoader::ur_ls(
  self : URLClassLoader,
) -> @JniRuntime.JObjectArray[URL]? {
  let value = m_url_class_loader__ur_ls.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] URLClassLoader::cast(
  obj : T,
) -> URLClassLoader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Loads the class with the specified binary name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#loadClass(java.lang.String)>
pub fn URLClassLoader::load_class(
  self : URLClassLoader,
  name : String,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_class_loader().load_class(name)
}

///|
/// Loads the class with the specified binary name.
/// signature: (Ljava/lang/String;Z)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#loadClass(java.lang.String,%20boolean)>
pub fn URLClassLoader::load_class_bool(
  self : URLClassLoader,
  name : String,
  resolve : Bool,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_class_loader().load_class_bool(name, resolve)
}

///|
/// Converts an array of bytes into an instance of class `Class`.
/// signature: ([BII)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(byte[],%20int,%20int)>
pub fn URLClassLoader::define_class_array_byte_int_int_class(
  self : URLClassLoader,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  self.as_class_loader().define_class_array_byte_int_int_class(b, off, len)
}

///|
/// Converts an array of bytes into an instance of class `Class`.
/// signature: (Ljava/lang/String;[BII)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(java.lang.String,%20byte[],%20int,%20int)>
pub fn URLClassLoader::define_class_array_byte_int_int(
  self : URLClassLoader,
  name : String,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  self.as_class_loader().define_class_array_byte_int_int(name, b, off, len)
}

///|
/// Converts an array of bytes into an instance of class `Class`, with a given `ProtectionDomain`.
/// signature: (Ljava/lang/String;[BIILjava/security/ProtectionDomain;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#defineClass(java.lang.String,%20byte[],%20int,%20int,%20java.security.ProtectionDomain)>
pub fn[T : @JavaSecurity.IsProtectionDomain] URLClassLoader::define_class_array_byte_int_int_protection_domain(
  self : URLClassLoader,
  name : String,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
  protection_domain : T,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  self
  .as_class_loader()
  .define_class_array_byte_int_int_protection_domain(
    name, b, off, len, protection_domain,
  )
}

///|
/// Links the specified class.
/// signature: (Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#resolveClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] URLClassLoader::resolve_class(
  self : URLClassLoader,
  c : T,
) -> Unit {
  self.as_class_loader().resolve_class(c)
}

///|
/// Finds a class with the specified binary name, loading it if necessary.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findSystemClass(java.lang.String)>
pub fn URLClassLoader::find_system_class(
  self : URLClassLoader,
  name : String,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_class_loader().find_system_class(name)
}

///|
/// Returns the class with the given binary name if this loader has been recorded by the Java virtual machine as an initiating loader of a class with that binary name.
/// signature: (Ljava/lang/String;)Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findLoadedClass(java.lang.String)>
pub fn URLClassLoader::find_loaded_class(
  self : URLClassLoader,
  name : String,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  self.as_class_loader().find_loaded_class(name)
}

///|
/// Sets the signers of a class.
/// signature: (Ljava/lang/Class<*>;[Ljava/lang/Object;)V
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setSigners(java.lang.Class,%20java.lang.Object[])>
pub fn[T : @JavaLang.IsClass] URLClassLoader::set_signers(
  self : URLClassLoader,
  c : T,
  signers : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  self.as_class_loader().set_signers(c, signers)
}

///|
/// Returns the parent class loader for delegation.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getParent()>
pub fn URLClassLoader::parent(self : URLClassLoader) -> @JavaLang.ClassLoader? {
  self.as_class_loader().parent()
}

///|
/// Finds a package by name in this class loader and its ancestors.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getPackage(java.lang.String)>
pub fn URLClassLoader::get_package(
  self : URLClassLoader,
  name : String,
) -> @JavaLang.Package? {
  self.as_class_loader().get_package(name)
}

///|
/// Returns all of the `Package`s that have been defined by this class loader and its ancestors.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#getPackages()>
pub fn URLClassLoader::packages(
  self : URLClassLoader,
) -> @JniRuntime.JObjectArray[@JavaLang.Package]? {
  self.as_class_loader().packages()
}

///|
/// Returns the absolute path name of a native library.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#findLibrary(java.lang.String)>
pub fn URLClassLoader::find_library(
  self : URLClassLoader,
  libname : String,
) -> String? {
  self.as_class_loader().find_library(libname)
}

///|
/// Sets the default assertion status for this class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setDefaultAssertionStatus(boolean)>
pub fn URLClassLoader::set_default_assertion_status(
  self : URLClassLoader,
  enabled : Bool,
) -> Unit {
  self.as_class_loader().set_default_assertion_status(enabled)
}

///|
/// Sets the package default assertion status for the named package.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setPackageAssertionStatus(java.lang.String,%20boolean)>
pub fn URLClassLoader::set_package_assertion_status(
  self : URLClassLoader,
  package_name : String,
  enabled : Bool,
) -> Unit {
  self.as_class_loader().set_package_assertion_status(package_name, enabled)
}

///|
/// Sets the desired assertion status for the named top-level class in this class loader and any nested classes contained therein.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#setClassAssertionStatus(java.lang.String,%20boolean)>
pub fn URLClassLoader::set_class_assertion_status(
  self : URLClassLoader,
  class_name : String,
  enabled : Bool,
) -> Unit {
  self.as_class_loader().set_class_assertion_status(class_name, enabled)
}

///|
/// Sets the default assertion status for this class loader to `false` and discards any package defaults or class assertion status settings associated with the class loader.
/// Docs: <https://developer.android.com/reference/java/lang/ClassLoader#clearAssertionStatus()>
pub fn URLClassLoader::clear_assertion_status(self : URLClassLoader) -> Unit {
  self.as_class_loader().clear_assertion_status()
}
