///|
/// This provide metrics of the complexity of the layout that is being solved.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics>
/// java: androidx.constraintlayout.widget.ConstraintLayoutStatistics
pub struct ConstraintLayoutStatistics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStatistics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStatistics with fn from_jobject(
  obj,
) {
  ConstraintLayoutStatistics(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStatistics with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintLayoutStatistics")
}

///|
pub impl Eq for ConstraintLayoutStatistics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintLayoutStatistics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintLayoutStatistics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintLayoutStatistics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintLayoutStatistics with Eq::{equal, not_equal}

///|
pub extend ConstraintLayoutStatistics with Hash::{hash_combine, hash}

///|
pub extend ConstraintLayoutStatistics with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintLayoutStatistics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintLayoutStatistics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintLayoutStatistics with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintLayoutStatistics {
  fn as_constraint_layout_statistics(Self) -> ConstraintLayoutStatistics
}

///|
pub impl IsConstraintLayoutStatistics for ConstraintLayoutStatistics with fn as_constraint_layout_statistics(
  self,
) {
  self
}

///|
pub extend ConstraintLayoutStatistics with IsConstraintLayoutStatistics::{
  as_constraint_layout_statistics,
}

///|
pub impl @JavaLang.IsObject for ConstraintLayoutStatistics with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintLayoutStatistics with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#DURATION_OF_CHILD_MEASURES>
pub const ConstraintLayoutStatistics_DURATION_OF_CHILD_MEASURES : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#DURATION_OF_LAYOUT>
pub const ConstraintLayoutStatistics_DURATION_OF_LAYOUT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#DURATION_OF_MEASURES>
pub const ConstraintLayoutStatistics_DURATION_OF_MEASURES : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_CHILD_MEASURES>
pub const ConstraintLayoutStatistics_NUMBER_OF_CHILD_MEASURES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_CHILD_VIEWS>
pub const ConstraintLayoutStatistics_NUMBER_OF_CHILD_VIEWS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_EQUATIONS>
pub const ConstraintLayoutStatistics_NUMBER_OF_EQUATIONS : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_LAYOUTS>
pub const ConstraintLayoutStatistics_NUMBER_OF_LAYOUTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_ON_MEASURES>
pub const ConstraintLayoutStatistics_NUMBER_OF_ON_MEASURES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_SIMPLE_EQUATIONS>
pub const ConstraintLayoutStatistics_NUMBER_OF_SIMPLE_EQUATIONS : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#NUMBER_OF_VARIABLES>
pub const ConstraintLayoutStatistics_NUMBER_OF_VARIABLES : Int32 = 8

///|
let m_constraint_layout_statistics__attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"attach", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V",
  false,
)

///|
/// Attach to a ConstraintLayout to gather statistics on its layout performance
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#attach(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintLayoutStatistics::attach(
  self : ConstraintLayoutStatistics,
  constraint_layout : T,
) -> Unit {
  m_constraint_layout_statistics__attach.invoke_void_obj(
    self.0,
    constraint_layout.as_constraint_layout().as_jobject(),
  )
}

///|
let m_constraint_layout_statistics__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"clone", b"()Landroidx/constraintlayout/widget/ConstraintLayoutStatistics;",
  false,
)

///|
/// Create a copy of the statistics
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#clone()>
pub fn ConstraintLayoutStatistics::clone(
  self : ConstraintLayoutStatistics,
) -> ConstraintLayoutStatistics? {
  let value = m_constraint_layout_statistics__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ConstraintLayoutStatistics::from_jobject(obj))
  }
}

///|
let m_constraint_layout_statistics__detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"detach", b"()V",
  false,
)

///|
/// Detach from a ConstraintLayout
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#detach()>
pub fn ConstraintLayoutStatistics::detach(
  self : ConstraintLayoutStatistics,
) -> Unit {
  m_constraint_layout_statistics__detach.invoke_void_0(self.0)
}

///|
let m_constraint_layout_statistics__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"getValue", b"(I)J",
  false,
)

///|
/// get the value of a statistic
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#getValue(int)>
pub fn ConstraintLayoutStatistics::get_value(
  self : ConstraintLayoutStatistics,
  type_ : Int32,
) -> Int64 {
  let value = m_constraint_layout_statistics__get_value.invoke_i64_i32(
    self.0,
    type_,
  )
  value
}

///|
let m_constraint_layout_statistics__log_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"logSummary",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Log a summary of the statistics
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#logSummary(java.lang.String)>
pub fn ConstraintLayoutStatistics::log_summary(
  self : ConstraintLayoutStatistics,
  tag : String,
) -> Unit {
  let args = m_constraint_layout_statistics__log_summary.borrow_args(1)
  args.set_string(0, tag)
  m_constraint_layout_statistics__log_summary.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_layout_statistics__log_summary.release_args()
}

///|
let m_constraint_layout_statistics__log_summary_constraint_layout_statistics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"logSummary",
  b"(Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintLayoutStatistics;)V",
  false,
)

///|
/// log a summary of the stats compared to another statics
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#logSummary(java.lang.String,%20androidx.constraintlayout.widget.ConstraintLayoutStatistics)>
pub fn[T : IsConstraintLayoutStatistics] ConstraintLayoutStatistics::log_summary_constraint_layout_statistics(
  self : ConstraintLayoutStatistics,
  tag : String,
  prev : T,
) -> Unit {
  let args = m_constraint_layout_statistics__log_summary_constraint_layout_statistics.borrow_args(
    2,
  )
  args.set_string(0, tag)
  let held1 = prev.as_constraint_layout_statistics().as_jobject()
  args.set_obj(1, held1)
  m_constraint_layout_statistics__log_summary_constraint_layout_statistics.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_constraint_layout_statistics__log_summary_constraint_layout_statistics.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_constraint_layout_statistics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"<init>", b"(Landroidx/constraintlayout/widget/ConstraintLayout;)V",
  false,
)

///|
/// Measure performance information about ConstraintLayout
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#ConstraintLayoutStatistics(androidx.constraintlayout.widget.ConstraintLayout)>
pub fn[T : IsConstraintLayout] ConstraintLayoutStatistics::new(
  constraint_layout : T,
) -> ConstraintLayoutStatistics {
  let made = m_constraint_layout_statistics__new.invoke_new_obj(
    constraint_layout.as_constraint_layout().as_jobject(),
  )
  match made {
    Some(obj) => ConstraintLayoutStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintLayoutStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_layout_statistics__new_constraint_layout_statistics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"<init>", b"(Landroidx/constraintlayout/widget/ConstraintLayoutStatistics;)V",
  false,
)

///|
/// Copy a layout Stats useful for comparing two stats
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#ConstraintLayoutStatistics(androidx.constraintlayout.widget.ConstraintLayoutStatistics)>
pub fn[T : IsConstraintLayoutStatistics] ConstraintLayoutStatistics::new_constraint_layout_statistics(
  copy : T,
) -> ConstraintLayoutStatistics {
  let made = m_constraint_layout_statistics__new_constraint_layout_statistics.invoke_new_obj(
    copy.as_constraint_layout_statistics().as_jobject(),
  )
  match made {
    Some(obj) => ConstraintLayoutStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintLayoutStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_layout_statistics__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStatistics", b"reset", b"()V",
  false,
)

///|
/// Clear the current metrics
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStatistics#reset()>
pub fn ConstraintLayoutStatistics::reset(
  self : ConstraintLayoutStatistics,
) -> Unit {
  m_constraint_layout_statistics__reset.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintLayoutStatistics::cast(
  obj : T,
) -> ConstraintLayoutStatistics? {
  @JniRuntime.cast(obj.as_jobject())
}
