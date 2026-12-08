///|
/// signature: Ljava/lang/Enum<Landroidx/work/WorkInfo$State;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State>
/// java: androidx.work.WorkInfo$State
pub struct WorkInfo_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkInfo_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_State with fn from_jobject(obj) {
  WorkInfo_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_State with fn static_class_name() {
  Some(b"androidx/work/WorkInfo$State")
}

///|
pub impl Eq for WorkInfo_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkInfo_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkInfo_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkInfo_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkInfo_State with Eq::{equal, not_equal}

///|
pub extend WorkInfo_State with Hash::{hash_combine, hash}

///|
pub extend WorkInfo_State with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkInfo_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkInfo_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkInfo_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkInfo_State {
  fn as_work_info_state(Self) -> WorkInfo_State
}

///|
pub impl IsWorkInfo_State for WorkInfo_State with fn as_work_info_state(self) {
  self
}

///|
pub extend WorkInfo_State with IsWorkInfo_State::{as_work_info_state}

///|
pub impl @JavaIo.IsSerializable for WorkInfo_State with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WorkInfo_State with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for WorkInfo_State with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WorkInfo_State with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WorkInfo_State with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WorkInfo_State with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WorkInfo_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkInfo_State with @JavaLang.IsObject::{as_object}

///|
let f_work_info_state__blocked : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"BLOCKED", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#BLOCKED>
pub fn WorkInfo_State::get_blocked() -> WorkInfo_State {
  match f_work_info_state__blocked.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let f_work_info_state__cancelled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"CANCELLED", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#CANCELLED>
pub fn WorkInfo_State::get_cancelled() -> WorkInfo_State {
  match f_work_info_state__cancelled.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let f_work_info_state__enqueued : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"ENQUEUED", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#ENQUEUED>
pub fn WorkInfo_State::get_enqueued() -> WorkInfo_State {
  match f_work_info_state__enqueued.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let f_work_info_state__failed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"FAILED", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#FAILED>
pub fn WorkInfo_State::get_failed() -> WorkInfo_State {
  match f_work_info_state__failed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let f_work_info_state__running : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"RUNNING", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#RUNNING>
pub fn WorkInfo_State::get_running() -> WorkInfo_State {
  match f_work_info_state__running.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let f_work_info_state__succeeded : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo$State", b"SUCCEEDED", b"Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#SUCCEEDED>
pub fn WorkInfo_State::get_succeeded() -> WorkInfo_State {
  match f_work_info_state__succeeded.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let m_work_info_state__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$State", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/WorkInfo$State;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#getEntries()>
pub fn WorkInfo_State::entries() -> @KotlinEnums.EnumEntries[WorkInfo_State] {
  let value = m_work_info_state__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_work_info_state__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$State", b"isFinished", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#isFinished()>
pub fn WorkInfo_State::is_finished(self : WorkInfo_State) -> Bool {
  let value = m_work_info_state__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_work_info_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$State", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#valueOf(java.lang.String)>
pub fn WorkInfo_State::value_of(name : String) -> WorkInfo_State? {
  let args = m_work_info_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_work_info_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_work_info_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WorkInfo_State::from_jobject(obj))
  }
}

///|
let m_work_info_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$State", b"values", b"()[Landroidx/work/WorkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.State#values()>
pub fn WorkInfo_State::values() -> @JniRuntime.JObjectArray[WorkInfo_State]? {
  let value = m_work_info_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkInfo_State::cast(
  obj : T,
) -> WorkInfo_State? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WorkInfo_State::name(self : WorkInfo_State) -> String {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WorkInfo_State::ordinal(self : WorkInfo_State) -> Int32 {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WorkInfo_State::to_string_(self : WorkInfo_State) -> String {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkInfo_State::equals(
  self : WorkInfo_State,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WorkInfo_State::hash_code(self : WorkInfo_State) -> Int32 {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WorkInfo_State::clone(
  self : WorkInfo_State,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWorkInfo_State] WorkInfo_State::compare_to(
  self : WorkInfo_State,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_work_info_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WorkInfo_State::declaring_class(
  self : WorkInfo_State,
) -> @JavaLang.Class[WorkInfo_State] {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WorkInfo_State::finalize(self : WorkInfo_State) -> Unit {
  let super_ : @JavaLang.Enum[WorkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
