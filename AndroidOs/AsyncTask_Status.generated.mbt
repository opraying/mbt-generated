///|
/// Indicates the current status of the task.
/// signature: Ljava/lang/Enum<Landroid/os/AsyncTask$Status;>;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status>
/// java: android.os.AsyncTask$Status
pub struct AsyncTask_Status(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncTask_Status with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncTask_Status with fn from_jobject(obj) {
  AsyncTask_Status(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncTask_Status with fn static_class_name() {
  Some(b"android/os/AsyncTask$Status")
}

///|
pub impl Eq for AsyncTask_Status with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncTask_Status with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncTask_Status with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncTask_Status with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncTask_Status with Eq::{equal, not_equal}

///|
pub extend AsyncTask_Status with Hash::{hash_combine, hash}

///|
pub extend AsyncTask_Status with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncTask_Status with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncTask_Status",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncTask_Status with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncTask_Status {
  fn as_async_task_status(Self) -> AsyncTask_Status
}

///|
pub impl IsAsyncTask_Status for AsyncTask_Status with fn as_async_task_status(
  self,
) {
  self
}

///|
pub extend AsyncTask_Status with IsAsyncTask_Status::{as_async_task_status}

///|
pub impl @JavaIo.IsSerializable for AsyncTask_Status with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AsyncTask_Status with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for AsyncTask_Status with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend AsyncTask_Status with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for AsyncTask_Status with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend AsyncTask_Status with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for AsyncTask_Status with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncTask_Status with @JavaLang.IsObject::{as_object}

///|
let f_async_task_status__finished : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/AsyncTask$Status", b"FINISHED", b"Landroid/os/AsyncTask$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status#FINISHED>
pub fn AsyncTask_Status::get_finished() -> AsyncTask_Status {
  match f_async_task_status__finished.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AsyncTask_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncTask_Status::from_jobject(obj)
  }
}

///|
let f_async_task_status__pending : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/AsyncTask$Status", b"PENDING", b"Landroid/os/AsyncTask$Status;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status#PENDING>
pub fn AsyncTask_Status::get_pending() -> AsyncTask_Status {
  match f_async_task_status__pending.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AsyncTask_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncTask_Status::from_jobject(obj)
  }
}

///|
let f_async_task_status__running : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/AsyncTask$Status", b"RUNNING", b"Landroid/os/AsyncTask$Status;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status#RUNNING>
pub fn AsyncTask_Status::get_running() -> AsyncTask_Status {
  match f_async_task_status__running.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AsyncTask_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AsyncTask_Status::from_jobject(obj)
  }
}

///|
let m_async_task_status__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask$Status", b"valueOf", b"(Ljava/lang/String;)Landroid/os/AsyncTask$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status#valueOf(java.lang.String)>
pub fn AsyncTask_Status::value_of(name : String) -> AsyncTask_Status? {
  let args = m_async_task_status__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_async_task_status__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_async_task_status__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(AsyncTask_Status::from_jobject(obj))
  }
}

///|
let m_async_task_status__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask$Status", b"values", b"()[Landroid/os/AsyncTask$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask.Status#values()>
pub fn AsyncTask_Status::values() -> @JniRuntime.JObjectArray[AsyncTask_Status]? {
  let value = m_async_task_status__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncTask_Status::cast(
  obj : T,
) -> AsyncTask_Status? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn AsyncTask_Status::name(self : AsyncTask_Status) -> String {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn AsyncTask_Status::ordinal(self : AsyncTask_Status) -> Int32 {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn AsyncTask_Status::to_string_(self : AsyncTask_Status) -> String {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AsyncTask_Status::equals(
  self : AsyncTask_Status,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn AsyncTask_Status::hash_code(self : AsyncTask_Status) -> Int32 {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn AsyncTask_Status::clone(
  self : AsyncTask_Status,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsAsyncTask_Status] AsyncTask_Status::compare_to(
  self : AsyncTask_Status,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_async_task_status())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn AsyncTask_Status::declaring_class(
  self : AsyncTask_Status,
) -> @JavaLang.Class[AsyncTask_Status] {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn AsyncTask_Status::finalize(self : AsyncTask_Status) -> Unit {
  let super_ : @JavaLang.Enum[AsyncTask_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
