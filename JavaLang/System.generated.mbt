///|
/// The System class contains several useful class fields and methods.
/// Docs: <https://developer.android.com/reference/java/lang/System>
/// java: java.lang.System
pub struct System(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for System with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for System with fn from_jobject(obj) {
  System(obj)
}

///|
pub impl @JniRuntime.JavaObject for System with fn static_class_name() {
  Some(b"java/lang/System")
}

///|
pub impl Eq for System with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for System with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for System with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend System with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend System with Eq::{equal, not_equal}

///|
pub extend System with Hash::{hash_combine, hash}

///|
pub extend System with Show::{output, to_string}

///|
pub impl @debug.Debug for System with fn to_repr(self) {
  @debug.Repr::opaque_("System", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend System with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystem {
  fn as_system(Self) -> System
}

///|
pub impl IsSystem for System with fn as_system(self) {
  self
}

///|
pub extend System with IsSystem::{as_system}

///|
pub impl IsObject for System with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend System with IsObject::{as_object}

///|
let f_system__err : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/System", b"err", b"Ljava/io/PrintStream;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/System#err>
pub fn System::get_err() -> @JniRuntime.JObject? {
  match f_system__err.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let f_system__in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/System", b"in", b"Ljava/io/InputStream;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/System#in>
pub fn System::get_in() -> @JniRuntime.JObject? {
  match f_system__in.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let f_system__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/System", b"out", b"Ljava/io/PrintStream;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/System#out>
pub fn System::get_out() -> @JniRuntime.JObject? {
  match f_system__out.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_system__arraycopy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"arraycopy", b"(Ljava/lang/Object;ILjava/lang/Object;II)V",
  true,
)

///|
/// Copies an array from the specified source array, beginning at the specified position, to the specified position of the destination array.
/// Docs: <https://developer.android.com/reference/java/lang/System#arraycopy(java.lang.Object,%20int,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : IsObject, T2 : IsObject] System::arraycopy(
  src : T0,
  src_pos : Int32,
  dest : T2,
  dest_pos : Int32,
  length : Int32,
) -> Unit {
  let args = m_system__arraycopy.borrow_args(5)
  let held0 = src.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, src_pos)
  let held2 = dest.as_object().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dest_pos)
  args.set_i32(4, length)
  m_system__arraycopy.invoke_static_void(args)
  m_system__arraycopy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_system__clear_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"clearProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Removes the system property indicated by the specified key.
/// Docs: <https://developer.android.com/reference/java/lang/System#clearProperty(java.lang.String)>
pub fn System::clear_property(key : String) -> String? {
  let args = m_system__clear_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_system__clear_property.invoke_static_string(args)
  args.drop_locals()
  m_system__clear_property.release_args()
  value
}

///|
let m_system__console : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"console", b"()Ljava/io/Console;", true,
)

///|
/// Returns the unique `java.io.Console Console` object associated with the current Java virtual machine, if any.
/// Docs: <https://developer.android.com/reference/java/lang/System#console()>
pub fn System::console() -> @JniRuntime.JObject? {
  let value = m_system__console.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_system__current_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"currentTimeMillis", b"()J", true,
)

///|
/// Returns the current time in milliseconds.
/// Docs: <https://developer.android.com/reference/java/lang/System#currentTimeMillis()>
pub fn System::current_time_millis() -> Int64 {
  let value = m_system__current_time_millis.invoke_static_i64_0()
  value
}

///|
let m_system__exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"exit", b"(I)V", true,
)

///|
/// Terminates the currently running Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/lang/System#exit(int)>
pub fn System::exit(status : Int32) -> Unit {
  m_system__exit.invoke_static_void_i32(status)
}

///|
let m_system__gc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"gc", b"()V", true,
)

///|
/// Runs the garbage collector.
/// Docs: <https://developer.android.com/reference/java/lang/System#gc()>
pub fn System::gc() -> Unit {
  m_system__gc.invoke_static_void_0()
}

///|
let m_system__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Gets the system property indicated by the specified key.
/// Docs: <https://developer.android.com/reference/java/lang/System#getProperty(java.lang.String)>
pub fn System::get_property(key : String) -> String? {
  let args = m_system__get_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_system__get_property.invoke_static_string(args)
  args.drop_locals()
  m_system__get_property.release_args()
  value
}

///|
let m_system__get_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getProperty", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Gets the system property indicated by the specified key.
/// Docs: <https://developer.android.com/reference/java/lang/System#getProperty(java.lang.String,%20java.lang.String)>
pub fn System::get_property_string(key : String, def : String?) -> String? {
  let args = m_system__get_property_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, def)
  let value = m_system__get_property_string.invoke_static_string(args)
  args.drop_locals()
  m_system__get_property_string.release_args()
  value
}

///|
let m_system__getenv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getenv", b"()Ljava/util/Map;", true,
)

///|
/// Returns an unmodifiable string map view of the current system environment.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/lang/System#getenv()>
pub fn System::getenv() -> @JniRuntime.JObject {
  let value = m_system__getenv.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_system__getenv_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getenv", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Gets the value of the specified environment variable.
/// Docs: <https://developer.android.com/reference/java/lang/System#getenv(java.lang.String)>
pub fn System::getenv_string(name : String) -> String? {
  let args = m_system__getenv_string.borrow_args(1)
  args.set_string(0, name)
  let value = m_system__getenv_string.invoke_static_string(args)
  args.drop_locals()
  m_system__getenv_string.release_args()
  value
}

///|
let m_system__identity_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"identityHashCode", b"(Ljava/lang/Object;)I", true,
)

///|
/// Returns the same hash code for the given object as would be returned by the default method hashCode(), whether or not the given object's class overrides hashCode().
/// Docs: <https://developer.android.com/reference/java/lang/System#identityHashCode(java.lang.Object)>
pub fn[T : IsObject] System::identity_hash_code(x : T?) -> Int32 {
  let held0 = match x {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_system__identity_hash_code.invoke_static_i32_obj(held0)
  value
}

///|
let m_system__inherited_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"inheritedChannel", b"()Ljava/nio/channels/Channel;", true,
)

///|
/// Returns the channel inherited from the entity that created this Java virtual machine.
/// Docs: <https://developer.android.com/reference/java/lang/System#inheritedChannel()>
pub fn System::inherited_channel() -> @JavaNioChannels.Channel? raise @JniRuntime.JniError {
  let value = m_system__inherited_channel.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.Channel::from_jobject(obj))
  }
}

///|
let m_system__line_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"lineSeparator", b"()Ljava/lang/String;", true,
)

///|
/// Returns the system-dependent line separator string.
/// Docs: <https://developer.android.com/reference/java/lang/System#lineSeparator()>
pub fn System::line_separator() -> String {
  let value = m_system__line_separator.invoke_static_string_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_system__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"load", b"(Ljava/lang/String;)V", true,
)

///|
/// Loads the native library specified by the filename argument.
/// Docs: <https://developer.android.com/reference/java/lang/System#load(java.lang.String)>
pub fn System::load(filename : String) -> Unit {
  let args = m_system__load.borrow_args(1)
  args.set_string(0, filename)
  m_system__load.invoke_static_void(args)
  args.drop_locals()
  m_system__load.release_args()
}

///|
let m_system__load_library : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"loadLibrary", b"(Ljava/lang/String;)V", true,
)

///|
/// Loads the native library specified by the libname argument.
/// Docs: <https://developer.android.com/reference/java/lang/System#loadLibrary(java.lang.String)>
pub fn System::load_library(libname : String) -> Unit {
  let args = m_system__load_library.borrow_args(1)
  args.set_string(0, libname)
  m_system__load_library.invoke_static_void(args)
  args.drop_locals()
  m_system__load_library.release_args()
}

///|
let m_system__map_library_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"mapLibraryName", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Maps a library name into a platform-specific string representing a native library.
/// Docs: <https://developer.android.com/reference/java/lang/System#mapLibraryName(java.lang.String)>
pub fn System::map_library_name(libname : String) -> String {
  let args = m_system__map_library_name.borrow_args(1)
  args.set_string(0, libname)
  let value = m_system__map_library_name.invoke_static_string(args)
  args.drop_locals()
  m_system__map_library_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_system__nano_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"nanoTime", b"()J", true,
)

///|
/// Returns the current value of the running Java Virtual Machine's high-resolution time source, in nanoseconds.
/// Docs: <https://developer.android.com/reference/java/lang/System#nanoTime()>
pub fn System::nano_time() -> Int64 {
  let value = m_system__nano_time.invoke_static_i64_0()
  value
}

///|
let m_system__properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getProperties", b"()Ljava/util/Properties;", true,
)

///|
/// Determines the current system properties.
/// Docs: <https://developer.android.com/reference/java/lang/System#getProperties()>
pub fn System::properties() -> @JniRuntime.JObject {
  let value = m_system__properties.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_system__run_finalization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"runFinalization", b"()V", true,
)

///|
/// Runs the finalization methods of any objects pending finalization.
/// Docs: <https://developer.android.com/reference/java/lang/System#runFinalization()>
pub fn System::run_finalization() -> Unit {
  m_system__run_finalization.invoke_static_void_0()
}

///|
let m_system__run_finalizers_on_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"runFinalizersOnExit", b"(Z)V", true,
)

///|
/// Enable or disable finalization on exit; doing so specifies that the finalizers of all objects that have finalizers that have not yet been automatically invoked are to be run before
/// Docs: <https://developer.android.com/reference/java/lang/System#runFinalizersOnExit(boolean)>
pub fn System::run_finalizers_on_exit(value : Bool) -> Unit {
  let args = m_system__run_finalizers_on_exit.borrow_args(1)
  args.set_bool(0, value)
  m_system__run_finalizers_on_exit.invoke_static_void(args)
  m_system__run_finalizers_on_exit.release_args()
}

///|
let m_system__security_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"getSecurityManager", b"()Ljava/lang/SecurityManager;", true,
)

///|
/// Always returns `null` in Android
/// Docs: <https://developer.android.com/reference/java/lang/System#getSecurityManager()>
pub fn System::security_manager() -> SecurityManager? {
  let value = m_system__security_manager.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SecurityManager::from_jobject(obj))
  }
}

///|
let m_system__set_err : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setErr", b"(Ljava/io/PrintStream;)V", true,
)

///|
/// Reassigns the "standard" error output stream.
/// Docs: <https://developer.android.com/reference/java/lang/System#setErr(java.io.PrintStream)>
pub fn System::set_err(err : @JniRuntime.JObject?) -> Unit {
  let held0 = match err {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_system__set_err.invoke_static_void_obj(held0)
}

///|
let m_system__set_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setIn", b"(Ljava/io/InputStream;)V", true,
)

///|
/// Reassigns the "standard" input stream.
/// Docs: <https://developer.android.com/reference/java/lang/System#setIn(java.io.InputStream)>
pub fn System::set_in(in_ : @JniRuntime.JObject?) -> Unit {
  let held0 = match in_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_system__set_in.invoke_static_void_obj(held0)
}

///|
let m_system__set_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setOut", b"(Ljava/io/PrintStream;)V", true,
)

///|
/// Reassigns the "standard" output stream.
/// Docs: <https://developer.android.com/reference/java/lang/System#setOut(java.io.PrintStream)>
pub fn System::set_out(out : @JniRuntime.JObject?) -> Unit {
  let held0 = match out {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_system__set_out.invoke_static_void_obj(held0)
}

///|
let m_system__set_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setProperties", b"(Ljava/util/Properties;)V", true,
)

///|
/// Attempts to set all system properties.
/// Docs: <https://developer.android.com/reference/java/lang/System#setProperties(java.util.Properties)>
pub fn System::set_properties(props : @JniRuntime.JObject?) -> Unit {
  let held0 = match props {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_system__set_properties.invoke_static_void_obj(held0)
}

///|
let m_system__set_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setProperty", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Sets the system property indicated by the specified key.
/// Docs: <https://developer.android.com/reference/java/lang/System#setProperty(java.lang.String,%20java.lang.String)>
pub fn System::set_property(key : String, value : String?) -> String? {
  let args = m_system__set_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, value)
  let value = m_system__set_property.invoke_static_string(args)
  args.drop_locals()
  m_system__set_property.release_args()
  value
}

///|
let m_system__set_security_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/System", b"setSecurityManager", b"(Ljava/lang/SecurityManager;)V",
  true,
)

///|
/// Throws `SecurityException` (except in case `sm == null`).
/// Docs: <https://developer.android.com/reference/java/lang/System#setSecurityManager(java.lang.SecurityManager)>
pub fn[T : IsSecurityManager] System::set_security_manager(s : T?) -> Unit {
  let held0 = match s {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_security_manager().as_jobject()
  }
  m_system__set_security_manager.invoke_static_void_obj(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] System::cast(obj : T) -> System? {
  @JniRuntime.cast(obj.as_jobject())
}
