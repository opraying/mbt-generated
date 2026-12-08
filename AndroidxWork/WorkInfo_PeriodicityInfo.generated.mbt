///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo>
/// java: androidx.work.WorkInfo$PeriodicityInfo
pub struct WorkInfo_PeriodicityInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkInfo_PeriodicityInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_PeriodicityInfo with fn from_jobject(
  obj,
) {
  WorkInfo_PeriodicityInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_PeriodicityInfo with fn static_class_name() {
  Some(b"androidx/work/WorkInfo$PeriodicityInfo")
}

///|
pub impl Eq for WorkInfo_PeriodicityInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkInfo_PeriodicityInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkInfo_PeriodicityInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkInfo_PeriodicityInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkInfo_PeriodicityInfo with Eq::{equal, not_equal}

///|
pub extend WorkInfo_PeriodicityInfo with Hash::{hash_combine, hash}

///|
pub extend WorkInfo_PeriodicityInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkInfo_PeriodicityInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkInfo_PeriodicityInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkInfo_PeriodicityInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkInfo_PeriodicityInfo {
  fn as_work_info_periodicity_info(Self) -> WorkInfo_PeriodicityInfo
}

///|
pub impl IsWorkInfo_PeriodicityInfo for WorkInfo_PeriodicityInfo with fn as_work_info_periodicity_info(
  self,
) {
  self
}

///|
pub extend WorkInfo_PeriodicityInfo with IsWorkInfo_PeriodicityInfo::{
  as_work_info_periodicity_info,
}

///|
pub impl @JavaLang.IsObject for WorkInfo_PeriodicityInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkInfo_PeriodicityInfo with @JavaLang.IsObject::{as_object}

///|
let m_work_info_periodicity_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkInfo_PeriodicityInfo::equals(
  self : WorkInfo_PeriodicityInfo,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_work_info_periodicity_info__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_work_info_periodicity_info__flex_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"getFlexIntervalMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#getFlexIntervalMillis()>
pub fn WorkInfo_PeriodicityInfo::flex_interval_millis(
  self : WorkInfo_PeriodicityInfo,
) -> Int64 {
  let value = m_work_info_periodicity_info__flex_interval_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_work_info_periodicity_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#hashCode()>
pub fn WorkInfo_PeriodicityInfo::hash_code(
  self : WorkInfo_PeriodicityInfo,
) -> Int32 {
  let value = m_work_info_periodicity_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_work_info_periodicity_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"<init>", b"(JJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#PeriodicityInfo(long,%20long)>
pub fn WorkInfo_PeriodicityInfo::new(
  repeat_interval_millis : Int64,
  flex_interval_millis : Int64,
) -> WorkInfo_PeriodicityInfo {
  let args = m_work_info_periodicity_info__new.borrow_args(2)
  args.set_i64(0, repeat_interval_millis)
  args.set_i64(1, flex_interval_millis)
  let made = m_work_info_periodicity_info__new.invoke_new(args)
  m_work_info_periodicity_info__new.release_args()
  match made {
    Some(obj) => WorkInfo_PeriodicityInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkInfo_PeriodicityInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_info_periodicity_info__repeat_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"getRepeatIntervalMillis", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#getRepeatIntervalMillis()>
pub fn WorkInfo_PeriodicityInfo::repeat_interval_millis(
  self : WorkInfo_PeriodicityInfo,
) -> Int64 {
  let value = m_work_info_periodicity_info__repeat_interval_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_work_info_periodicity_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkInfo$PeriodicityInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.PeriodicityInfo#toString()>
pub fn WorkInfo_PeriodicityInfo::to_string_(
  self : WorkInfo_PeriodicityInfo,
) -> String {
  let value = m_work_info_periodicity_info__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkInfo_PeriodicityInfo::cast(
  obj : T,
) -> WorkInfo_PeriodicityInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
