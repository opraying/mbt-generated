///|
/// A `StackFrame` object represents a method invocation returned by `StackWalker`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame>
/// java: java.lang.StackWalker$StackFrame
pub struct StackWalker_StackFrame(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackWalker_StackFrame with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackWalker_StackFrame with fn from_jobject(
  obj,
) {
  StackWalker_StackFrame(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackWalker_StackFrame with fn static_class_name() {
  Some(b"java/lang/StackWalker$StackFrame")
}

///|
pub impl Eq for StackWalker_StackFrame with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackWalker_StackFrame with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackWalker_StackFrame with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackWalker_StackFrame with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackWalker_StackFrame with Eq::{equal, not_equal}

///|
pub extend StackWalker_StackFrame with Hash::{hash_combine, hash}

///|
pub extend StackWalker_StackFrame with Show::{output, to_string}

///|
pub impl @debug.Debug for StackWalker_StackFrame with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StackWalker_StackFrame",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StackWalker_StackFrame with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackWalker_StackFrame {
  fn as_stack_walker_stack_frame(Self) -> StackWalker_StackFrame
}

///|
pub impl IsStackWalker_StackFrame for StackWalker_StackFrame with fn as_stack_walker_stack_frame(
  self,
) {
  self
}

///|
pub extend StackWalker_StackFrame with IsStackWalker_StackFrame::{
  as_stack_walker_stack_frame,
}

///|
pub impl IsObject for StackWalker_StackFrame with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StackWalker_StackFrame with IsObject::{as_object}

///|
let m_stack_walker_stack_frame__byte_code_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getByteCodeIndex", b"()I", false,
)

///|
/// Returns the index to the `insns` array of a `code_item` containing the execution point represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getByteCodeIndex()>
pub fn StackWalker_StackFrame::byte_code_index(
  self : StackWalker_StackFrame,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__byte_code_index.invoke_i32_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::byte_code_index_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the binary name of the declaring class of the method represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getClassName()>
pub fn StackWalker_StackFrame::class_name(
  self : StackWalker_StackFrame,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__class_name.invoke_string_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::class_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__declaring_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getDeclaringClass", b"()Ljava/lang/Class;",
  false,
)

///|
/// Gets the declaring `Class` for the method represented by this stack frame.
/// signature: ()Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getDeclaringClass()>
pub fn StackWalker_StackFrame::declaring_class(
  self : StackWalker_StackFrame,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__declaring_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
pub fn StackWalker_StackFrame::declaring_class_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getDescriptor", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the descriptor of the method represented by this stack frame as defined by The Java Virtual Machine Specification.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getDescriptor()>
pub fn StackWalker_StackFrame::descriptor(
  self : StackWalker_StackFrame,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__descriptor.invoke_string_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::descriptor_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getFileName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the source file containing the execution point represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getFileName()>
pub fn StackWalker_StackFrame::file_name(
  self : StackWalker_StackFrame,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__file_name.invoke_string_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::file_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__is_native_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"isNativeMethod", b"()Z", false,
)

///|
/// Returns `true` if the method containing the execution point represented by this stack frame is a native method.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#isNativeMethod()>
pub fn StackWalker_StackFrame::is_native_method(
  self : StackWalker_StackFrame,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__is_native_method.invoke_bool_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::is_native_method_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getLineNumber", b"()I", false,
)

///|
/// Returns the line number of the source line containing the execution point represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getLineNumber()>
pub fn StackWalker_StackFrame::line_number(
  self : StackWalker_StackFrame,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__line_number.invoke_i32_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::line_number_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__method_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getMethodName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the name of the method represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getMethodName()>
pub fn StackWalker_StackFrame::method_name(
  self : StackWalker_StackFrame,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__method_name.invoke_string_0(self.0)
  value
}

///|
pub fn StackWalker_StackFrame::method_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__method_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"getMethodType", b"()Ljava/lang/invoke/MethodType;",
  false,
)

///|
/// Returns the `MethodType` representing the parameter types and the return type for the method represented by this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#getMethodType()>
pub fn StackWalker_StackFrame::method_type(
  self : StackWalker_StackFrame,
) -> @JavaLangInvoke.MethodType? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__method_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLangInvoke.MethodType::from_jobject(obj))
  }
}

///|
pub fn StackWalker_StackFrame::method_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker_stack_frame__to_stack_trace_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker$StackFrame", b"toStackTraceElement", b"()Ljava/lang/StackTraceElement;",
  false,
)

///|
/// Gets a `StackTraceElement` for this stack frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker.StackFrame#toStackTraceElement()>
pub fn StackWalker_StackFrame::to_stack_trace_element(
  self : StackWalker_StackFrame,
) -> StackTraceElement? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker_stack_frame__to_stack_trace_element.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(StackTraceElement::from_jobject(obj))
  }
}

///|
pub fn StackWalker_StackFrame::to_stack_trace_element_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] StackWalker_StackFrame::cast(
  obj : T,
) -> StackWalker_StackFrame? {
  @JniRuntime.cast(obj.as_jobject())
}
