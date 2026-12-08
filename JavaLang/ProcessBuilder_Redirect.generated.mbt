///|
/// Represents a source of subprocess input or a destination of subprocess output.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect>
/// java: java.lang.ProcessBuilder$Redirect
pub struct ProcessBuilder_Redirect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect with fn from_jobject(
  obj,
) {
  ProcessBuilder_Redirect(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect with fn static_class_name() {
  Some(b"java/lang/ProcessBuilder$Redirect")
}

///|
pub impl Eq for ProcessBuilder_Redirect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessBuilder_Redirect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessBuilder_Redirect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessBuilder_Redirect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessBuilder_Redirect with Eq::{equal, not_equal}

///|
pub extend ProcessBuilder_Redirect with Hash::{hash_combine, hash}

///|
pub extend ProcessBuilder_Redirect with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessBuilder_Redirect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessBuilder_Redirect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessBuilder_Redirect with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessBuilder_Redirect {
  fn as_process_builder_redirect(Self) -> ProcessBuilder_Redirect
}

///|
pub impl IsProcessBuilder_Redirect for ProcessBuilder_Redirect with fn as_process_builder_redirect(
  self,
) {
  self
}

///|
pub extend ProcessBuilder_Redirect with IsProcessBuilder_Redirect::{
  as_process_builder_redirect,
}

///|
pub impl IsObject for ProcessBuilder_Redirect with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ProcessBuilder_Redirect with IsObject::{as_object}

///|
let f_process_builder_redirect__inherit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"INHERIT", b"Ljava/lang/ProcessBuilder$Redirect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#INHERIT>
pub fn ProcessBuilder_Redirect::get_inherit() -> ProcessBuilder_Redirect? {
  match f_process_builder_redirect__inherit.get_static_obj() {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let f_process_builder_redirect__pipe : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"PIPE", b"Ljava/lang/ProcessBuilder$Redirect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#PIPE>
pub fn ProcessBuilder_Redirect::get_pipe() -> ProcessBuilder_Redirect? {
  match f_process_builder_redirect__pipe.get_static_obj() {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"appendTo", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder$Redirect;",
  true,
)

///|
/// Returns a redirect to append to the specified file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#appendTo(java.io.File)>
pub fn ProcessBuilder_Redirect::append_to(
  file : @JniRuntime.JObject,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder_redirect__append_to.invoke_static_obj_obj(
    file.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares the specified object with this `Redirect` for equality.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#equals(java.lang.Object)>
pub fn[T : IsObject] ProcessBuilder_Redirect::equals(
  self : ProcessBuilder_Redirect,
  obj : T,
) -> Bool {
  let value = m_process_builder_redirect__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_process_builder_redirect__file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"file", b"()Ljava/io/File;", false,
)

///|
/// Returns the `File` source or destination associated with this redirect, or `null` if there is no such file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#file()>
pub fn ProcessBuilder_Redirect::file(
  self : ProcessBuilder_Redirect,
) -> @JniRuntime.JObject? {
  let value = m_process_builder_redirect__file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"from", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder$Redirect;",
  true,
)

///|
/// Returns a redirect to read from the specified file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#from(java.io.File)>
pub fn ProcessBuilder_Redirect::from(
  file : @JniRuntime.JObject,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder_redirect__from.invoke_static_obj_obj(
    file.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for this `Redirect`.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#hashCode()>
pub fn ProcessBuilder_Redirect::hash_code(
  self : ProcessBuilder_Redirect,
) -> Int32 {
  let value = m_process_builder_redirect__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_process_builder_redirect__to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"to", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder$Redirect;",
  true,
)

///|
/// Returns a redirect to write to the specified file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#to(java.io.File)>
pub fn ProcessBuilder_Redirect::to(
  file : @JniRuntime.JObject,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder_redirect__to.invoke_static_obj_obj(
    file.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect", b"type", b"()Ljava/lang/ProcessBuilder$Redirect$Type;",
  false,
)

///|
/// Returns the type of this `Redirect`.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect#type()>
pub fn ProcessBuilder_Redirect::type_(
  self : ProcessBuilder_Redirect,
) -> ProcessBuilder_Redirect_Type? {
  let value = m_process_builder_redirect__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect_Type::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessBuilder_Redirect::cast(
  obj : T,
) -> ProcessBuilder_Redirect? {
  @JniRuntime.cast(obj.as_jobject())
}
