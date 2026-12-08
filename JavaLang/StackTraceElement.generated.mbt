///|
/// An element in a stack trace, as returned by Throwable#getStackTrace()}.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement>
/// java: java.lang.StackTraceElement
pub struct StackTraceElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackTraceElement with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackTraceElement with fn from_jobject(obj) {
  StackTraceElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackTraceElement with fn static_class_name() {
  Some(b"java/lang/StackTraceElement")
}

///|
pub impl Eq for StackTraceElement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackTraceElement with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackTraceElement with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackTraceElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackTraceElement with Eq::{equal, not_equal}

///|
pub extend StackTraceElement with Hash::{hash_combine, hash}

///|
pub extend StackTraceElement with Show::{output, to_string}

///|
pub impl @debug.Debug for StackTraceElement with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StackTraceElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StackTraceElement with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackTraceElement {
  fn as_stack_trace_element(Self) -> StackTraceElement
}

///|
pub impl IsStackTraceElement for StackTraceElement with fn as_stack_trace_element(
  self,
) {
  self
}

///|
pub extend StackTraceElement with IsStackTraceElement::{as_stack_trace_element}

///|
pub fn StackTraceElement::as_serializable(
  self : StackTraceElement,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsObject for StackTraceElement with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StackTraceElement with IsObject::{as_object}

///|
let m_stack_trace_element__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"getClassName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the fully qualified name of the class containing the execution point represented by this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#getClassName()>
pub fn StackTraceElement::class_name(self : StackTraceElement) -> String? {
  let value = m_stack_trace_element__class_name.invoke_string_0(self.0)
  value
}

///|
let m_stack_trace_element__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns true if the specified object is another `StackTraceElement` instance representing the same execution point as this instance.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#equals(java.lang.Object)>
pub fn[T : IsObject] StackTraceElement::equals(
  self : StackTraceElement,
  obj : T,
) -> Bool {
  let value = m_stack_trace_element__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_stack_trace_element__file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"getFileName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the source file containing the execution point represented by this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#getFileName()>
pub fn StackTraceElement::file_name(self : StackTraceElement) -> String? {
  let value = m_stack_trace_element__file_name.invoke_string_0(self.0)
  value
}

///|
let m_stack_trace_element__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#hashCode()>
pub fn StackTraceElement::hash_code(self : StackTraceElement) -> Int32 {
  let value = m_stack_trace_element__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_stack_trace_element__is_native_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"isNativeMethod", b"()Z", false,
)

///|
/// Returns true if the method containing the execution point represented by this stack trace element is a native method.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#isNativeMethod()>
pub fn StackTraceElement::is_native_method(self : StackTraceElement) -> Bool {
  let value = m_stack_trace_element__is_native_method.invoke_bool_0(self.0)
  value
}

///|
let m_stack_trace_element__line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"getLineNumber", b"()I", false,
)

///|
/// Returns the line number of the source line containing the execution point represented by this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#getLineNumber()>
pub fn StackTraceElement::line_number(self : StackTraceElement) -> Int32 {
  let value = m_stack_trace_element__line_number.invoke_i32_0(self.0)
  value
}

///|
let m_stack_trace_element__method_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"getMethodName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the method containing the execution point represented by this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#getMethodName()>
pub fn StackTraceElement::method_name(self : StackTraceElement) -> String? {
  let value = m_stack_trace_element__method_name.invoke_string_0(self.0)
  value
}

///|
let m_stack_trace_element__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V",
  false,
)

///|
/// Creates a stack trace element representing the specified execution point.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#StackTraceElement(java.lang.String,%20java.lang.String,%20java.lang.String,%20int)>
pub fn StackTraceElement::new(
  declaring_class : String,
  method_name : String,
  file_name : String,
  line_number : Int32,
) -> StackTraceElement {
  let args = m_stack_trace_element__new.borrow_args(4)
  args.set_string(0, declaring_class)
  args.set_string(1, method_name)
  args.set_string(2, file_name)
  args.set_i32(3, line_number)
  let made = m_stack_trace_element__new.invoke_new(args)
  args.drop_locals()
  m_stack_trace_element__new.release_args()
  match made {
    Some(obj) => StackTraceElement::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StackTraceElement::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stack_trace_element__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackTraceElement", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this stack trace element.
/// Docs: <https://developer.android.com/reference/java/lang/StackTraceElement#toString()>
pub fn StackTraceElement::to_string_(self : StackTraceElement) -> String? {
  let value = m_stack_trace_element__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StackTraceElement::cast(
  obj : T,
) -> StackTraceElement? {
  @JniRuntime.cast(obj.as_jobject())
}
