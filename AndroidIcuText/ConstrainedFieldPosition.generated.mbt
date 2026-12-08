///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition>
/// java: android.icu.text.ConstrainedFieldPosition
pub struct ConstrainedFieldPosition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstrainedFieldPosition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstrainedFieldPosition with fn from_jobject(
  obj,
) {
  ConstrainedFieldPosition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstrainedFieldPosition with fn static_class_name() {
  Some(b"android/icu/text/ConstrainedFieldPosition")
}

///|
pub impl Eq for ConstrainedFieldPosition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstrainedFieldPosition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstrainedFieldPosition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstrainedFieldPosition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstrainedFieldPosition with Eq::{equal, not_equal}

///|
pub extend ConstrainedFieldPosition with Hash::{hash_combine, hash}

///|
pub extend ConstrainedFieldPosition with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstrainedFieldPosition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstrainedFieldPosition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstrainedFieldPosition with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstrainedFieldPosition {
  fn as_constrained_field_position(Self) -> ConstrainedFieldPosition
}

///|
pub impl IsConstrainedFieldPosition for ConstrainedFieldPosition with fn as_constrained_field_position(
  self,
) {
  self
}

///|
pub extend ConstrainedFieldPosition with IsConstrainedFieldPosition::{
  as_constrained_field_position,
}

///|
pub impl @JavaLang.IsObject for ConstrainedFieldPosition with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstrainedFieldPosition with @JavaLang.IsObject::{as_object}

///|
let m_constrained_field_position__constrain_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"constrainClass", b"(Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<*>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#constrainClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ConstrainedFieldPosition::constrain_class(
  self : ConstrainedFieldPosition,
  class_constraint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_constrained_field_position__constrain_class.invoke_void_obj(
    self.0,
    class_constraint.as_class().as_jobject(),
  )
}

///|
pub fn ConstrainedFieldPosition::constrain_class_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__constrain_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"constrainField", b"(Ljava/text/Format$Field;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#constrainField(java.text.Format.Field)>
pub fn[T : @JavaText.IsFormat_Field] ConstrainedFieldPosition::constrain_field(
  self : ConstrainedFieldPosition,
  field : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_constrained_field_position__constrain_field.invoke_void_obj(
    self.0,
    field.as_format_field().as_jobject(),
  )
}

///|
pub fn ConstrainedFieldPosition::constrain_field_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"getField", b"()Ljava/text/Format$Field;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#getField()>
pub fn ConstrainedFieldPosition::field(
  self : ConstrainedFieldPosition,
) -> @JavaText.Format_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__field.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.Format_Field::from_jobject(obj))
  }
}

///|
pub fn ConstrainedFieldPosition::field_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__field_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"getFieldValue", b"()Ljava/lang/Object;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#getFieldValue()>
pub fn ConstrainedFieldPosition::field_value(
  self : ConstrainedFieldPosition,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__field_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn ConstrainedFieldPosition::field_value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__int64iteration_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"getInt64IterationContext", b"()J",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#getInt64IterationContext()>
pub fn ConstrainedFieldPosition::int64iteration_context(
  self : ConstrainedFieldPosition,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__int64iteration_context.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn ConstrainedFieldPosition::int64iteration_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"getLimit", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#getLimit()>
pub fn ConstrainedFieldPosition::limit(
  self : ConstrainedFieldPosition,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__limit.invoke_i32_0(self.0)
  value
}

///|
pub fn ConstrainedFieldPosition::limit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__matches_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"matchesField", b"(Ljava/text/Format$Field;Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#matchesField(java.text.Format.Field,%20java.lang.Object)>
pub fn[T0 : @JavaText.IsFormat_Field, T1 : @JavaLang.IsObject] ConstrainedFieldPosition::matches_field(
  self : ConstrainedFieldPosition,
  field : T0,
  field_value : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_constrained_field_position__matches_field.borrow_args(2)
  let held0 = field.as_format_field().as_jobject()
  args.set_obj(0, held0)
  let held1 = field_value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_constrained_field_position__matches_field.invoke_bool(
    self.0,
    args,
  )
  m_constrained_field_position__matches_field.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn ConstrainedFieldPosition::matches_field_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"<init>", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#ConstrainedFieldPosition()>
pub fn ConstrainedFieldPosition::new() -> ConstrainedFieldPosition raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_constrained_field_position__new.invoke_new_0()
  match made {
    Some(obj) => ConstrainedFieldPosition::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstrainedFieldPosition::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ConstrainedFieldPosition::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"reset", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#reset()>
pub fn ConstrainedFieldPosition::reset(
  self : ConstrainedFieldPosition,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_constrained_field_position__reset.invoke_void_0(self.0)
}

///|
pub fn ConstrainedFieldPosition::reset_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__set_int64iteration_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"setInt64IterationContext", b"(J)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#setInt64IterationContext(long)>
pub fn ConstrainedFieldPosition::set_int64iteration_context(
  self : ConstrainedFieldPosition,
  context : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_constrained_field_position__set_int64iteration_context.invoke_void_i64(
    self.0,
    context,
  )
}

///|
pub fn ConstrainedFieldPosition::set_int64iteration_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"setState", b"(Ljava/text/Format$Field;Ljava/lang/Object;II)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#setState(java.text.Format.Field,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : @JavaText.IsFormat_Field, T1 : @JavaLang.IsObject] ConstrainedFieldPosition::set_state(
  self : ConstrainedFieldPosition,
  field : T0,
  value : T1,
  start : Int32,
  limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_constrained_field_position__set_state.borrow_args(4)
  let held0 = field.as_format_field().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, limit)
  m_constrained_field_position__set_state.invoke_void(self.0, args)
  m_constrained_field_position__set_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn ConstrainedFieldPosition::set_state_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"getStart", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#getStart()>
pub fn ConstrainedFieldPosition::start(
  self : ConstrainedFieldPosition,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__start.invoke_i32_0(self.0)
  value
}

///|
pub fn ConstrainedFieldPosition::start_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_constrained_field_position__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ConstrainedFieldPosition", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ConstrainedFieldPosition#toString()>
pub fn ConstrainedFieldPosition::to_string_(
  self : ConstrainedFieldPosition,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_constrained_field_position__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn ConstrainedFieldPosition::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstrainedFieldPosition::cast(
  obj : T,
) -> ConstrainedFieldPosition? {
  @JniRuntime.cast(obj.as_jobject())
}
