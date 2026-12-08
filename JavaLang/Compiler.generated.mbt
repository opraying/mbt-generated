///|
/// Does nothing on Android.
/// Docs: <https://developer.android.com/reference/java/lang/Compiler>
/// java: java.lang.Compiler
pub struct Compiler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Compiler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Compiler with fn from_jobject(obj) {
  Compiler(obj)
}

///|
pub impl @JniRuntime.JavaObject for Compiler with fn static_class_name() {
  Some(b"java/lang/Compiler")
}

///|
pub impl Eq for Compiler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Compiler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Compiler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Compiler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Compiler with Eq::{equal, not_equal}

///|
pub extend Compiler with Hash::{hash_combine, hash}

///|
pub extend Compiler with Show::{output, to_string}

///|
pub impl @debug.Debug for Compiler with fn to_repr(self) {
  @debug.Repr::opaque_("Compiler", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Compiler with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompiler {
  fn as_compiler(Self) -> Compiler
}

///|
pub impl IsCompiler for Compiler with fn as_compiler(self) {
  self
}

///|
pub extend Compiler with IsCompiler::{as_compiler}

///|
pub impl IsObject for Compiler with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Compiler with IsObject::{as_object}

///|
let m_compiler__command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Compiler", b"command", b"(Ljava/lang/Object;)Ljava/lang/Object;", true,
)

///|
/// Executes an operation according to the specified command object.
/// Docs: <https://developer.android.com/reference/java/lang/Compiler#command(java.lang.Object)>
pub fn[T : IsObject] Compiler::command(cmd : T) -> Object? {
  let value = m_compiler__command.invoke_static_obj_obj(
    cmd.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Object::from_jobject(obj))
  }
}

///|
let m_compiler__compile_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Compiler", b"compileClass", b"(Ljava/lang/Class;)Z", true,
)

///|
/// Compiles the specified class using the JIT compiler and indicates if compilation has been successful.
/// signature: (Ljava/lang/Class<*>;)Z
/// Docs: <https://developer.android.com/reference/java/lang/Compiler#compileClass(java.lang.Class)>
pub fn[T : IsClass] Compiler::compile_class(class_to_compile : T) -> Bool {
  let value = m_compiler__compile_class.invoke_static_bool_obj(
    class_to_compile.as_class().as_jobject(),
  )
  value
}

///|
let m_compiler__compile_classes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Compiler", b"compileClasses", b"(Ljava/lang/String;)Z", true,
)

///|
/// Compiles all classes whose name matches the specified name using the JIT compiler and indicates if compilation has been successful.
/// Docs: <https://developer.android.com/reference/java/lang/Compiler#compileClasses(java.lang.String)>
pub fn Compiler::compile_classes(name_root : String) -> Bool {
  let args = m_compiler__compile_classes.borrow_args(1)
  args.set_string(0, name_root)
  let value = m_compiler__compile_classes.invoke_static_bool(args)
  args.drop_locals()
  m_compiler__compile_classes.release_args()
  value
}

///|
let m_compiler__disable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Compiler", b"disable", b"()V", true,
)

///|
/// Disables the JIT compiler.
/// Docs: <https://developer.android.com/reference/java/lang/Compiler#disable()>
pub fn Compiler::disable() -> Unit {
  m_compiler__disable.invoke_static_void_0()
}

///|
let m_compiler__enable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Compiler", b"enable", b"()V", true,
)

///|
/// Enables the JIT compiler.
/// Docs: <https://developer.android.com/reference/java/lang/Compiler#enable()>
pub fn Compiler::enable() -> Unit {
  m_compiler__enable.invoke_static_void_0()
}

///|
pub fn[T : @JniRuntime.JavaObject] Compiler::cast(obj : T) -> Compiler? {
  @JniRuntime.cast(obj.as_jobject())
}
