///|
/// Legacy security code; do not use.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager>
/// java: java.lang.SecurityManager
pub struct SecurityManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecurityManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecurityManager with fn from_jobject(obj) {
  SecurityManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecurityManager with fn static_class_name() {
  Some(b"java/lang/SecurityManager")
}

///|
pub impl Eq for SecurityManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecurityManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecurityManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecurityManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecurityManager with Eq::{equal, not_equal}

///|
pub extend SecurityManager with Hash::{hash_combine, hash}

///|
pub extend SecurityManager with Show::{output, to_string}

///|
pub impl @debug.Debug for SecurityManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecurityManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecurityManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecurityManager {
  fn as_security_manager(Self) -> SecurityManager
}

///|
pub impl IsSecurityManager for SecurityManager with fn as_security_manager(self) {
  self
}

///|
pub extend SecurityManager with IsSecurityManager::{as_security_manager}

///|
pub impl IsObject for SecurityManager with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend SecurityManager with IsObject::{as_object}

///|
let f_security_manager__in_check : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/SecurityManager", b"inCheck", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#inCheck>
pub fn SecurityManager::get_in_check(self : SecurityManager) -> Bool {
  f_security_manager__in_check.get_bool(self.0)
}

///|
pub fn SecurityManager::set_in_check(
  self : SecurityManager,
  value : Bool,
) -> Unit {
  f_security_manager__in_check.set_bool(self.0, value)
}

///|
let m_security_manager__check_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkAccept", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkAccept(java.lang.String,%20int)>
pub fn SecurityManager::check_accept(
  self : SecurityManager,
  host : String,
  port : Int32,
) -> Unit {
  let args = m_security_manager__check_accept.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  m_security_manager__check_accept.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_accept.release_args()
}

///|
let m_security_manager__check_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkAccess", b"(Ljava/lang/Thread;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkAccess(java.lang.Thread)>
pub fn[T : IsThread] SecurityManager::check_access(
  self : SecurityManager,
  t : T,
) -> Unit {
  m_security_manager__check_access.invoke_void_obj(
    self.0,
    t.as_thread().as_jobject(),
  )
}

///|
let m_security_manager__check_access_thread_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkAccess", b"(Ljava/lang/ThreadGroup;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkAccess(java.lang.ThreadGroup)>
pub fn[T : IsThreadGroup] SecurityManager::check_access_thread_group(
  self : SecurityManager,
  g : T,
) -> Unit {
  m_security_manager__check_access_thread_group.invoke_void_obj(
    self.0,
    g.as_thread_group().as_jobject(),
  )
}

///|
let m_security_manager__check_awt_event_queue_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkAwtEventQueueAccess", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkAwtEventQueueAccess()>
pub fn SecurityManager::check_awt_event_queue_access(
  self : SecurityManager,
) -> Unit {
  m_security_manager__check_awt_event_queue_access.invoke_void_0(self.0)
}

///|
let m_security_manager__check_connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkConnect", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkConnect(java.lang.String,%20int)>
pub fn SecurityManager::check_connect(
  self : SecurityManager,
  host : String,
  port : Int32,
) -> Unit {
  let args = m_security_manager__check_connect.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  m_security_manager__check_connect.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_connect.release_args()
}

///|
let m_security_manager__check_connect_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkConnect", b"(Ljava/lang/String;ILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkConnect(java.lang.String,%20int,%20java.lang.Object)>
pub fn[T : IsObject] SecurityManager::check_connect_object(
  self : SecurityManager,
  host : String,
  port : Int32,
  context : T,
) -> Unit {
  let args = m_security_manager__check_connect_object.borrow_args(3)
  args.set_string(0, host)
  args.set_i32(1, port)
  let held2 = context.as_object().as_jobject()
  args.set_obj(2, held2)
  m_security_manager__check_connect_object.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_connect_object.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_security_manager__check_create_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkCreateClassLoader", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkCreateClassLoader()>
pub fn SecurityManager::check_create_class_loader(
  self : SecurityManager,
) -> Unit {
  m_security_manager__check_create_class_loader.invoke_void_0(self.0)
}

///|
let m_security_manager__check_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkDelete", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkDelete(java.lang.String)>
pub fn SecurityManager::check_delete(
  self : SecurityManager,
  file : String,
) -> Unit {
  let args = m_security_manager__check_delete.borrow_args(1)
  args.set_string(0, file)
  m_security_manager__check_delete.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_delete.release_args()
}

///|
let m_security_manager__check_exec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkExec", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkExec(java.lang.String)>
pub fn SecurityManager::check_exec(
  self : SecurityManager,
  cmd : String,
) -> Unit {
  let args = m_security_manager__check_exec.borrow_args(1)
  args.set_string(0, cmd)
  m_security_manager__check_exec.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_exec.release_args()
}

///|
let m_security_manager__check_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkExit", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkExit(int)>
pub fn SecurityManager::check_exit(
  self : SecurityManager,
  status : Int32,
) -> Unit {
  m_security_manager__check_exit.invoke_void_i32(self.0, status)
}

///|
let m_security_manager__check_link : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkLink", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkLink(java.lang.String)>
pub fn SecurityManager::check_link(
  self : SecurityManager,
  lib : String,
) -> Unit {
  let args = m_security_manager__check_link.borrow_args(1)
  args.set_string(0, lib)
  m_security_manager__check_link.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_link.release_args()
}

///|
let m_security_manager__check_listen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkListen", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkListen(int)>
pub fn SecurityManager::check_listen(
  self : SecurityManager,
  port : Int32,
) -> Unit {
  m_security_manager__check_listen.invoke_void_i32(self.0, port)
}

///|
let m_security_manager__check_member_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkMemberAccess", b"(Ljava/lang/Class;I)V", false,
)

///|
/// signature: (Ljava/lang/Class<*>;I)V
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkMemberAccess(java.lang.Class,%20int)>
pub fn[T : IsClass] SecurityManager::check_member_access(
  self : SecurityManager,
  clazz : T,
  which : Int32,
) -> Unit {
  m_security_manager__check_member_access.invoke_void_obj_i32(
    self.0,
    clazz.as_class().as_jobject(),
    which,
  )
}

///|
let m_security_manager__check_multicast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkMulticast", b"(Ljava/net/InetAddress;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkMulticast(java.net.InetAddress)>
pub fn SecurityManager::check_multicast(
  self : SecurityManager,
  maddr : @JniRuntime.JObject,
) -> Unit {
  m_security_manager__check_multicast.invoke_void_obj(
    self.0,
    maddr.as_jobject(),
  )
}

///|
let m_security_manager__check_multicast_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkMulticast", b"(Ljava/net/InetAddress;B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkMulticast(java.net.InetAddress,%20byte)>
pub fn SecurityManager::check_multicast_byte(
  self : SecurityManager,
  maddr : @JniRuntime.JObject,
  ttl : Byte,
) -> Unit {
  let args = m_security_manager__check_multicast_byte.borrow_args(2)
  let held0 = maddr.as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, ttl)
  m_security_manager__check_multicast_byte.invoke_void(self.0, args)
  m_security_manager__check_multicast_byte.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_security_manager__check_package_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPackageAccess", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPackageAccess(java.lang.String)>
pub fn SecurityManager::check_package_access(
  self : SecurityManager,
  pkg : String,
) -> Unit {
  let args = m_security_manager__check_package_access.borrow_args(1)
  args.set_string(0, pkg)
  m_security_manager__check_package_access.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_package_access.release_args()
}

///|
let m_security_manager__check_package_definition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPackageDefinition", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPackageDefinition(java.lang.String)>
pub fn SecurityManager::check_package_definition(
  self : SecurityManager,
  pkg : String,
) -> Unit {
  let args = m_security_manager__check_package_definition.borrow_args(1)
  args.set_string(0, pkg)
  m_security_manager__check_package_definition.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_package_definition.release_args()
}

///|
let m_security_manager__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPermission", b"(Ljava/security/Permission;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPermission(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] SecurityManager::check_permission(
  self : SecurityManager,
  perm : T,
) -> Unit {
  m_security_manager__check_permission.invoke_void_obj(
    self.0,
    perm.as_permission().as_jobject(),
  )
}

///|
let m_security_manager__check_permission_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPermission", b"(Ljava/security/Permission;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPermission(java.security.Permission,%20java.lang.Object)>
pub fn[T0 : @JavaSecurity.IsPermission, T1 : IsObject] SecurityManager::check_permission_object(
  self : SecurityManager,
  perm : T0,
  context : T1,
) -> Unit {
  m_security_manager__check_permission_object.invoke_void_obj_obj(
    self.0,
    perm.as_permission().as_jobject(),
    context.as_object().as_jobject(),
  )
}

///|
let m_security_manager__check_print_job_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPrintJobAccess", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPrintJobAccess()>
pub fn SecurityManager::check_print_job_access(self : SecurityManager) -> Unit {
  m_security_manager__check_print_job_access.invoke_void_0(self.0)
}

///|
let m_security_manager__check_properties_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPropertiesAccess", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPropertiesAccess()>
pub fn SecurityManager::check_properties_access(self : SecurityManager) -> Unit {
  m_security_manager__check_properties_access.invoke_void_0(self.0)
}

///|
let m_security_manager__check_property_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkPropertyAccess", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkPropertyAccess(java.lang.String)>
pub fn SecurityManager::check_property_access(
  self : SecurityManager,
  key : String,
) -> Unit {
  let args = m_security_manager__check_property_access.borrow_args(1)
  args.set_string(0, key)
  m_security_manager__check_property_access.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_property_access.release_args()
}

///|
let m_security_manager__check_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkRead", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkRead(java.io.FileDescriptor)>
pub fn SecurityManager::check_read(
  self : SecurityManager,
  fd : @JniRuntime.JObject,
) -> Unit {
  m_security_manager__check_read.invoke_void_obj(self.0, fd.as_jobject())
}

///|
let m_security_manager__check_read_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkRead", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkRead(java.lang.String)>
pub fn SecurityManager::check_read_string(
  self : SecurityManager,
  file : String,
) -> Unit {
  let args = m_security_manager__check_read_string.borrow_args(1)
  args.set_string(0, file)
  m_security_manager__check_read_string.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_read_string.release_args()
}

///|
let m_security_manager__check_read_string_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkRead", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkRead(java.lang.String,%20java.lang.Object)>
pub fn[T : IsObject] SecurityManager::check_read_string_object(
  self : SecurityManager,
  file : String,
  context : T,
) -> Unit {
  let args = m_security_manager__check_read_string_object.borrow_args(2)
  args.set_string(0, file)
  let held1 = context.as_object().as_jobject()
  args.set_obj(1, held1)
  m_security_manager__check_read_string_object.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_read_string_object.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_security_manager__check_security_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkSecurityAccess", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkSecurityAccess(java.lang.String)>
pub fn SecurityManager::check_security_access(
  self : SecurityManager,
  target : String,
) -> Unit {
  let args = m_security_manager__check_security_access.borrow_args(1)
  args.set_string(0, target)
  m_security_manager__check_security_access.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_security_access.release_args()
}

///|
let m_security_manager__check_set_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkSetFactory", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkSetFactory()>
pub fn SecurityManager::check_set_factory(self : SecurityManager) -> Unit {
  m_security_manager__check_set_factory.invoke_void_0(self.0)
}

///|
let m_security_manager__check_system_clipboard_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkSystemClipboardAccess", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkSystemClipboardAccess()>
pub fn SecurityManager::check_system_clipboard_access(
  self : SecurityManager,
) -> Unit {
  m_security_manager__check_system_clipboard_access.invoke_void_0(self.0)
}

///|
let m_security_manager__check_top_level_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkTopLevelWindow", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkTopLevelWindow(java.lang.Object)>
pub fn[T : IsObject] SecurityManager::check_top_level_window(
  self : SecurityManager,
  window : T,
) -> Bool {
  let value = m_security_manager__check_top_level_window.invoke_bool_obj(
    self.0,
    window.as_object().as_jobject(),
  )
  value
}

///|
let m_security_manager__check_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkWrite", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkWrite(java.io.FileDescriptor)>
pub fn SecurityManager::check_write(
  self : SecurityManager,
  fd : @JniRuntime.JObject,
) -> Unit {
  m_security_manager__check_write.invoke_void_obj(self.0, fd.as_jobject())
}

///|
let m_security_manager__check_write_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"checkWrite", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#checkWrite(java.lang.String)>
pub fn SecurityManager::check_write_string(
  self : SecurityManager,
  file : String,
) -> Unit {
  let args = m_security_manager__check_write_string.borrow_args(1)
  args.set_string(0, file)
  m_security_manager__check_write_string.invoke_void(self.0, args)
  args.drop_locals()
  m_security_manager__check_write_string.release_args()
}

///|
let m_security_manager__class_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"getClassContext", b"()[Ljava/lang/Class;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#getClassContext()>
pub fn SecurityManager::class_context(
  self : SecurityManager,
) -> @JniRuntime.JObjectArray[Class[@JniRuntime.JObject]]? {
  let value = m_security_manager__class_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_security_manager__class_depth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"classDepth", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#classDepth(java.lang.String)>
pub fn SecurityManager::class_depth(
  self : SecurityManager,
  name : String,
) -> Int32 {
  let args = m_security_manager__class_depth.borrow_args(1)
  args.set_string(0, name)
  let value = m_security_manager__class_depth.invoke_i32(self.0, args)
  args.drop_locals()
  m_security_manager__class_depth.release_args()
  value
}

///|
let m_security_manager__class_loader_depth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"classLoaderDepth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#classLoaderDepth()>
pub fn SecurityManager::class_loader_depth(self : SecurityManager) -> Int32 {
  let value = m_security_manager__class_loader_depth.invoke_i32_0(self.0)
  value
}

///|
let m_security_manager__current_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"currentClassLoader", b"()Ljava/lang/ClassLoader;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#currentClassLoader()>
pub fn SecurityManager::current_class_loader(
  self : SecurityManager,
) -> ClassLoader? {
  let value = m_security_manager__current_class_loader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClassLoader::from_jobject(obj))
  }
}

///|
let m_security_manager__current_loaded_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"currentLoadedClass", b"()Ljava/lang/Class;", false,
)

///|
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#currentLoadedClass()>
pub fn SecurityManager::current_loaded_class(
  self : SecurityManager,
) -> Class[@JniRuntime.JObject]? {
  let value = m_security_manager__current_loaded_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_security_manager__in_check : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"getInCheck", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#getInCheck()>
pub fn SecurityManager::in_check(self : SecurityManager) -> Bool {
  let value = m_security_manager__in_check.invoke_bool_0(self.0)
  value
}

///|
let m_security_manager__in_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"inClass", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#inClass(java.lang.String)>
pub fn SecurityManager::in_class(self : SecurityManager, name : String) -> Bool {
  let args = m_security_manager__in_class.borrow_args(1)
  args.set_string(0, name)
  let value = m_security_manager__in_class.invoke_bool(self.0, args)
  args.drop_locals()
  m_security_manager__in_class.release_args()
  value
}

///|
let m_security_manager__in_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"inClassLoader", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#inClassLoader()>
pub fn SecurityManager::in_class_loader(self : SecurityManager) -> Bool {
  let value = m_security_manager__in_class_loader.invoke_bool_0(self.0)
  value
}

///|
let m_security_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#SecurityManager()>
pub fn SecurityManager::new() -> SecurityManager {
  let made = m_security_manager__new.invoke_new_0()
  match made {
    Some(obj) => SecurityManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_security_manager__security_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"getSecurityContext", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#getSecurityContext()>
pub fn SecurityManager::security_context(self : SecurityManager) -> Object? {
  let value = m_security_manager__security_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Object::from_jobject(obj))
  }
}

///|
let m_security_manager__thread_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityManager", b"getThreadGroup", b"()Ljava/lang/ThreadGroup;",
  false,
)

///|
/// Returns the current thread's thread group.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityManager#getThreadGroup()>
pub fn SecurityManager::thread_group(self : SecurityManager) -> ThreadGroup? {
  let value = m_security_manager__thread_group.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ThreadGroup::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecurityManager::cast(
  obj : T,
) -> SecurityManager? {
  @JniRuntime.cast(obj.as_jobject())
}
