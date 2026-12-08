///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo>
/// java: androidx.work.WorkInfo
pub struct WorkInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo with fn from_jobject(obj) {
  WorkInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo with fn static_class_name() {
  Some(b"androidx/work/WorkInfo")
}

///|
pub impl Eq for WorkInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkInfo with Eq::{equal, not_equal}

///|
pub extend WorkInfo with Hash::{hash_combine, hash}

///|
pub extend WorkInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkInfo with fn to_repr(self) {
  @debug.Repr::opaque_("WorkInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkInfo {
  fn as_work_info(Self) -> WorkInfo
}

///|
pub impl IsWorkInfo for WorkInfo with fn as_work_info(self) {
  self
}

///|
pub extend WorkInfo with IsWorkInfo::{as_work_info}

///|
pub impl @JavaLang.IsObject for WorkInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkInfo with @JavaLang.IsObject::{as_object}

///|
let f_work_info__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkInfo", b"Companion", b"Landroidx/work/WorkInfo$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#Companion>
pub fn WorkInfo::get_companion() -> WorkInfo_Companion {
  match f_work_info__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_APP_STANDBY>
pub const WorkInfo_STOP_REASON_APP_STANDBY : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_BACKGROUND_RESTRICTION>
pub const WorkInfo_STOP_REASON_BACKGROUND_RESTRICTION : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CANCELLED_BY_APP>
pub const WorkInfo_STOP_REASON_CANCELLED_BY_APP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CONSTRAINT_BATTERY_NOT_LOW>
pub const WorkInfo_STOP_REASON_CONSTRAINT_BATTERY_NOT_LOW : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CONSTRAINT_CHARGING>
pub const WorkInfo_STOP_REASON_CONSTRAINT_CHARGING : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CONSTRAINT_CONNECTIVITY>
pub const WorkInfo_STOP_REASON_CONSTRAINT_CONNECTIVITY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CONSTRAINT_DEVICE_IDLE>
pub const WorkInfo_STOP_REASON_CONSTRAINT_DEVICE_IDLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_CONSTRAINT_STORAGE_NOT_LOW>
pub const WorkInfo_STOP_REASON_CONSTRAINT_STORAGE_NOT_LOW : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_DEVICE_STATE>
pub const WorkInfo_STOP_REASON_DEVICE_STATE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_ESTIMATED_APP_LAUNCH_TIME_CHANGED>
pub const WorkInfo_STOP_REASON_ESTIMATED_APP_LAUNCH_TIME_CHANGED : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_FOREGROUND_SERVICE_TIMEOUT>
pub const WorkInfo_STOP_REASON_FOREGROUND_SERVICE_TIMEOUT : Int32 = -128

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_NOT_STOPPED>
pub const WorkInfo_STOP_REASON_NOT_STOPPED : Int32 = -256

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_PREEMPT>
pub const WorkInfo_STOP_REASON_PREEMPT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_QUOTA>
pub const WorkInfo_STOP_REASON_QUOTA : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_SYSTEM_PROCESSING>
pub const WorkInfo_STOP_REASON_SYSTEM_PROCESSING : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_TIMEOUT>
pub const WorkInfo_STOP_REASON_TIMEOUT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_UNKNOWN>
pub const WorkInfo_STOP_REASON_UNKNOWN : Int32 = -512

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#STOP_REASON_USER>
pub const WorkInfo_STOP_REASON_USER : Int32 = 13

///|
let m_work_info__constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getConstraints", b"()Landroidx/work/Constraints;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getConstraints()>
pub fn WorkInfo::constraints(self : WorkInfo) -> Constraints {
  let value = m_work_info__constraints.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints::from_jobject(obj)
  }
}

///|
let m_work_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkInfo::equals(
  self : WorkInfo,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_work_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_work_info__generation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getGeneration", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getGeneration()>
pub fn WorkInfo::generation(self : WorkInfo) -> Int32 {
  let value = m_work_info__generation.invoke_i32_0(self.0)
  value
}

///|
let m_work_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#hashCode()>
pub fn WorkInfo::hash_code(self : WorkInfo) -> Int32 {
  let value = m_work_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_work_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getId", b"()Ljava/util/UUID;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getId()>
pub fn WorkInfo::id(self : WorkInfo) -> @JavaUtil.UUID {
  let value = m_work_info__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
let m_work_info__initial_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getInitialDelayMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getInitialDelayMillis()>
pub fn WorkInfo::initial_delay_millis(self : WorkInfo) -> Int64 {
  let value = m_work_info__initial_delay_millis.invoke_i64_0(self.0)
  value
}

///|
let m_work_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set)>
pub fn[T0 : @JavaUtil.IsUUID, T1 : IsWorkInfo_State, T2 : @JavaUtil.IsSet] WorkInfo::new(
  id : T0,
  state : T1,
  tags : T2,
) -> WorkInfo {
  let args = m_work_info__new.borrow_args(3)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let made = m_work_info__new.invoke_new(args)
  m_work_info__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
] WorkInfo::new_data(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
) -> WorkInfo {
  let args = m_work_info__new_data.borrow_args(4)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let made = m_work_info__new_data.invoke_new(args)
  m_work_info__new_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
] WorkInfo::new_data_data(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
) -> WorkInfo {
  let args = m_work_info__new_data_data.borrow_args(5)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  let made = m_work_info__new_data_data.invoke_new(args)
  m_work_info__new_data_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;I)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;I)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
] WorkInfo::new_data_data_int(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int.borrow_args(6)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  let made = m_work_info__new_data_data_int.invoke_new(args)
  m_work_info__new_data_data_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;II)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;II)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
] WorkInfo::new_data_data_int_int(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int.borrow_args(7)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let made = m_work_info__new_data_data_int_int.invoke_new(args)
  m_work_info__new_data_data_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
] WorkInfo::new_data_data_int_int_constraints(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints.borrow_args(8)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  let made = m_work_info__new_data_data_int_int_constraints.invoke_new(args)
  m_work_info__new_data_data_int_int_constraints.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;J)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;J)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints,%20long)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
] WorkInfo::new_data_data_int_int_constraints_long(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
  initial_delay_millis : Int64,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints_long.borrow_args(9)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, initial_delay_millis)
  let made = m_work_info__new_data_data_int_int_constraints_long.invoke_new(
    args,
  )
  m_work_info__new_data_data_int_int_constraints_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints_long_periodicity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints,%20long,%20androidx.work.WorkInfo.PeriodicityInfo)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
  T9 : IsWorkInfo_PeriodicityInfo,
] WorkInfo::new_data_data_int_int_constraints_long_periodicity_info(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
  initial_delay_millis : Int64,
  periodicity_info : T9?,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints_long_periodicity_info.borrow_args(
    10,
  )
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, initial_delay_millis)
  let held9 = match periodicity_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_work_info_periodicity_info().as_jobject()
  }
  args.set_obj(9, held9)
  let made = m_work_info__new_data_data_int_int_constraints_long_periodicity_info.invoke_new(
    args,
  )
  m_work_info__new_data_data_int_int_constraints_long_periodicity_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;J)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;J)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints,%20long,%20androidx.work.WorkInfo.PeriodicityInfo,%20long)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
  T9 : IsWorkInfo_PeriodicityInfo,
] WorkInfo::new_data_data_int_int_constraints_long_periodicity_info_long(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
  initial_delay_millis : Int64,
  periodicity_info : T9?,
  next_schedule_time_millis : Int64,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long.borrow_args(
    11,
  )
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, initial_delay_millis)
  let held9 = match periodicity_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_work_info_periodicity_info().as_jobject()
  }
  args.set_obj(9, held9)
  args.set_i64(10, next_schedule_time_millis)
  let made = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long.invoke_new(
    args,
  )
  m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;JI)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;JI)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints,%20long,%20androidx.work.WorkInfo.PeriodicityInfo,%20long,%20int)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
  T9 : IsWorkInfo_PeriodicityInfo,
] WorkInfo::new_data_data_int_int_constraints_long_periodicity_info_long_int(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
  initial_delay_millis : Int64,
  periodicity_info : T9?,
  next_schedule_time_millis : Int64,
  stop_reason : Int32,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int.borrow_args(
    12,
  )
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, initial_delay_millis)
  let held9 = match periodicity_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_work_info_periodicity_info().as_jobject()
  }
  args.set_obj(9, held9)
  args.set_i64(10, next_schedule_time_millis)
  args.set_i32(11, stop_reason)
  let made = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int.invoke_new(
    args,
  )
  m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"<init>", b"(Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;JILjava/lang/String;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/WorkInfo$State;Ljava/util/Set<Ljava/lang/String;>;Landroidx/work/Data;Landroidx/work/Data;IILandroidx/work/Constraints;JLandroidx/work/WorkInfo$PeriodicityInfo;JILjava/lang/String;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#WorkInfo(java.util.UUID,%20androidx.work.WorkInfo.State,%20java.util.Set,%20androidx.work.Data,%20androidx.work.Data,%20int,%20int,%20androidx.work.Constraints,%20long,%20androidx.work.WorkInfo.PeriodicityInfo,%20long,%20int,%20java.lang.String)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsWorkInfo_State,
  T2 : @JavaUtil.IsSet,
  T3 : IsData,
  T4 : IsData,
  T7 : IsConstraints,
  T9 : IsWorkInfo_PeriodicityInfo,
] WorkInfo::new_data_data_int_int_constraints_long_periodicity_info_long_int_string(
  id : T0,
  state : T1,
  tags : T2,
  output_data : T3,
  progress : T4,
  run_attempt_count : Int32,
  generation : Int32,
  constraints : T7,
  initial_delay_millis : Int64,
  periodicity_info : T9?,
  next_schedule_time_millis : Int64,
  stop_reason : Int32,
  worker_class_name : String?,
) -> WorkInfo {
  let args = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int_string.borrow_args(
    13,
  )
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_work_info_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_data.as_data().as_jobject()
  args.set_obj(3, held3)
  let held4 = progress.as_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, run_attempt_count)
  args.set_i32(6, generation)
  let held7 = constraints.as_constraints().as_jobject()
  args.set_obj(7, held7)
  args.set_i64(8, initial_delay_millis)
  let held9 = match periodicity_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_work_info_periodicity_info().as_jobject()
  }
  args.set_obj(9, held9)
  args.set_i64(10, next_schedule_time_millis)
  args.set_i32(11, stop_reason)
  args.set_string_opt(12, worker_class_name)
  let made = m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_work_info__new_data_data_int_int_constraints_long_periodicity_info_long_int_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => WorkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info__next_schedule_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getNextScheduleTimeMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getNextScheduleTimeMillis()>
pub fn WorkInfo::next_schedule_time_millis(self : WorkInfo) -> Int64 {
  let value = m_work_info__next_schedule_time_millis.invoke_i64_0(self.0)
  value
}

///|
let m_work_info__output_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getOutputData", b"()Landroidx/work/Data;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getOutputData()>
pub fn WorkInfo::output_data(self : WorkInfo) -> Data {
  let value = m_work_info__output_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_work_info__periodicity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getPeriodicityInfo", b"()Landroidx/work/WorkInfo$PeriodicityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getPeriodicityInfo()>
pub fn WorkInfo::periodicity_info(self : WorkInfo) -> WorkInfo_PeriodicityInfo? {
  let value = m_work_info__periodicity_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WorkInfo_PeriodicityInfo::from_jobject(obj))
  }
}

///|
let m_work_info__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getProgress", b"()Landroidx/work/Data;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getProgress()>
pub fn WorkInfo::progress(self : WorkInfo) -> Data {
  let value = m_work_info__progress.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_work_info__run_attempt_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getRunAttemptCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getRunAttemptCount()>
pub fn WorkInfo::run_attempt_count(self : WorkInfo) -> Int32 {
  let value = m_work_info__run_attempt_count.invoke_i32_0(self.0)
  value
}

///|
let m_work_info__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getState", b"()Landroidx/work/WorkInfo$State;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getState()>
pub fn WorkInfo::state(self : WorkInfo) -> WorkInfo_State {
  let value = m_work_info__state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkInfo_State::from_jobject(obj)
  }
}

///|
let m_work_info__stop_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getStopReason", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getStopReason()>
pub fn WorkInfo::stop_reason(self : WorkInfo) -> Int32 {
  let value = m_work_info__stop_reason.invoke_i32_0(self.0)
  value
}

///|
let m_work_info__tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getTags", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getTags()>
pub fn WorkInfo::tags(self : WorkInfo) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_work_info__tags.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_work_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#toString()>
pub fn WorkInfo::to_string_(self : WorkInfo) -> String {
  let value = m_work_info__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_work_info__worker_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo", b"getWorkerClassName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo#getWorkerClassName()>
pub fn WorkInfo::worker_class_name(self : WorkInfo) -> String? {
  let value = m_work_info__worker_class_name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkInfo::cast(obj : T) -> WorkInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
