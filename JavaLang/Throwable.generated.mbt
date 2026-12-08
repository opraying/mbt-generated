///|
/// The `Throwable` class is the superclass of all errors and exceptions in the Java language.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable>
/// java: java.lang.Throwable
pub struct Throwable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Throwable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Throwable with fn from_jobject(obj) {
  Throwable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Throwable with fn static_class_name() {
  Some(b"java/lang/Throwable")
}

///|
pub impl Eq for Throwable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Throwable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Throwable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Throwable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Throwable with Eq::{equal, not_equal}

///|
pub extend Throwable with Hash::{hash_combine, hash}

///|
pub extend Throwable with Show::{output, to_string}

///|
pub impl @debug.Debug for Throwable with fn to_repr(self) {
  @debug.Repr::opaque_("Throwable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Throwable with @debug.Debug::{to_repr}

///|
pub(open) trait IsThrowable {
  fn as_throwable(Self) -> Throwable
}

///|
pub impl IsThrowable for Throwable with fn as_throwable(self) {
  self
}

///|
pub extend Throwable with IsThrowable::{as_throwable}

///|
pub fn Throwable::as_serializable(self : Throwable) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsObject for Throwable with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Throwable with IsObject::{as_object}

///|
let m_throwable__add_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"addSuppressed", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] Throwable::add_suppressed(
  self : Throwable,
  exception : T,
) -> Unit {
  m_throwable__add_suppressed.invoke_void_obj(
    self.0,
    exception.as_throwable().as_jobject(),
  )
}

///|
let m_throwable__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"getCause", b"()Ljava/lang/Throwable;", false,
)

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Throwable::cause(self : Throwable) -> Throwable? {
  let value = m_throwable__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Throwable::from_jobject(obj))
  }
}

///|
let m_throwable__fill_in_stack_trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"fillInStackTrace", b"()Ljava/lang/Throwable;", false,
)

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Throwable::fill_in_stack_trace(self : Throwable) -> Throwable {
  let value = m_throwable__fill_in_stack_trace.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Throwable::from_jobject(obj)
  }
}

///|
let m_throwable__init_cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"initCause", b"(Ljava/lang/Throwable;)Ljava/lang/Throwable;",
  false,
)

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] Throwable::init_cause(
  self : Throwable,
  cause : T?,
) -> Throwable {
  let held0 = match cause {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  let value = m_throwable__init_cause.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Throwable::from_jobject(obj)
  }
}

///|
let m_throwable__localized_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"getLocalizedMessage", b"()Ljava/lang/String;", false,
)

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Throwable::localized_message(self : Throwable) -> String? {
  let value = m_throwable__localized_message.invoke_string_0(self.0)
  value
}

///|
let m_throwable__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Throwable::message(self : Throwable) -> String? {
  let value = m_throwable__message.invoke_string_0(self.0)
  value
}

///|
let m_throwable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"<init>", b"()V", false,
)

///|
/// Constructs a new throwable with `null` as its detail message.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#Throwable()>
pub fn Throwable::new() -> Throwable {
  let made = m_throwable__new.invoke_new_0()
  match made {
    Some(obj) => Throwable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_throwable__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new throwable with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#Throwable(java.lang.String)>
pub fn Throwable::new_string(message : String?) -> Throwable {
  let args = m_throwable__new_string.borrow_args(1)
  args.set_string_opt(0, message)
  let made = m_throwable__new_string.invoke_new(args)
  args.drop_locals()
  m_throwable__new_string.release_args()
  match made {
    Some(obj) => Throwable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_throwable__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new throwable with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#Throwable(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] Throwable::new_string_throwable(
  message : String?,
  cause : T?,
) -> Throwable {
  let args = m_throwable__new_string_throwable.borrow_args(2)
  args.set_string_opt(0, message)
  let held1 = match cause {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_throwable__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_throwable__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Throwable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_throwable__new_string_throwable_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;ZZ)V",
  false,
)

///|
/// Constructs a new throwable with the specified detail message, cause, `#addSuppressed suppression` enabled or disabled, and writable stack trace enabled or disabled.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#Throwable(java.lang.String,%20java.lang.Throwable,%20boolean,%20boolean)>
pub fn[T : IsThrowable] Throwable::new_string_throwable_bool_bool(
  message : String?,
  cause : T?,
  enable_suppression : Bool,
  writable_stack_trace : Bool,
) -> Throwable {
  let args = m_throwable__new_string_throwable_bool_bool.borrow_args(4)
  args.set_string_opt(0, message)
  let held1 = match cause {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, enable_suppression)
  args.set_bool(3, writable_stack_trace)
  let made = m_throwable__new_string_throwable_bool_bool.invoke_new(args)
  args.drop_locals()
  m_throwable__new_string_throwable_bool_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Throwable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_throwable__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a new throwable with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#Throwable(java.lang.Throwable)>
pub fn[T : IsThrowable] Throwable::new_throwable(cause : T?) -> Throwable {
  let held0 = match cause {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  let made = m_throwable__new_throwable.invoke_new_obj(held0)
  match made {
    Some(obj) => Throwable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Throwable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_throwable__print_stack_trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"printStackTrace", b"()V", false,
)

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Throwable::print_stack_trace(self : Throwable) -> Unit {
  m_throwable__print_stack_trace.invoke_void_0(self.0)
}

///|
let m_throwable__print_stack_trace_print_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"printStackTrace", b"(Ljava/io/PrintStream;)V", false,
)

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn Throwable::print_stack_trace_print_stream(
  self : Throwable,
  s : @JniRuntime.JObject,
) -> Unit {
  m_throwable__print_stack_trace_print_stream.invoke_void_obj(
    self.0,
    s.as_jobject(),
  )
}

///|
let m_throwable__print_stack_trace_print_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"printStackTrace", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn Throwable::print_stack_trace_print_writer(
  self : Throwable,
  s : @JniRuntime.JObject,
) -> Unit {
  m_throwable__print_stack_trace_print_writer.invoke_void_obj(
    self.0,
    s.as_jobject(),
  )
}

///|
let m_throwable__set_stack_trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"setStackTrace", b"([Ljava/lang/StackTraceElement;)V",
  false,
)

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Throwable::set_stack_trace(
  self : Throwable,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  m_throwable__set_stack_trace.invoke_void_obj(self.0, stack_trace.as_jobject())
}

///|
let m_throwable__stack_trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"getStackTrace", b"()[Ljava/lang/StackTraceElement;",
  false,
)

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Throwable::stack_trace(
  self : Throwable,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  let value = m_throwable__stack_trace.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_throwable__suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"getSuppressed", b"()[Ljava/lang/Throwable;", false,
)

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Throwable::suppressed(
  self : Throwable,
) -> @JniRuntime.JObjectArray[Throwable] {
  let value = m_throwable__suppressed.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_throwable__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Throwable", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Throwable::to_string_(self : Throwable) -> String {
  let value = m_throwable__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Throwable::cast(obj : T) -> Throwable? {
  @JniRuntime.cast(obj.as_jobject())
}
