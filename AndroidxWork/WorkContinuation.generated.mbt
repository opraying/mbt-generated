///|
/// A class that allows you to chain together `OneTimeWorkRequest`s.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation>
/// java: androidx.work.WorkContinuation
pub struct WorkContinuation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkContinuation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkContinuation with fn from_jobject(obj) {
  WorkContinuation(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkContinuation with fn static_class_name() {
  Some(b"androidx/work/WorkContinuation")
}

///|
pub impl Eq for WorkContinuation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkContinuation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkContinuation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkContinuation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkContinuation with Eq::{equal, not_equal}

///|
pub extend WorkContinuation with Hash::{hash_combine, hash}

///|
pub extend WorkContinuation with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkContinuation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkContinuation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkContinuation with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkContinuation {
  fn as_work_continuation(Self) -> WorkContinuation
}

///|
pub impl IsWorkContinuation for WorkContinuation with fn as_work_continuation(
  self,
) {
  self
}

///|
pub extend WorkContinuation with IsWorkContinuation::{as_work_continuation}

///|
pub impl @JavaLang.IsObject for WorkContinuation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkContinuation with @JavaLang.IsObject::{as_object}

///|
let m_work_continuation__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"combine", b"(Ljava/util/List;)Landroidx/work/WorkContinuation;",
  true,
)

///|
/// Combines multiple `WorkContinuation`s as prerequisites for a new WorkContinuation to allow for complex chaining.
/// signature: (Ljava/util/List<Landroidx/work/WorkContinuation;>;)Landroidx/work/WorkContinuation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#combine(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkContinuation::combine(
  continuations : T,
) -> WorkContinuation {
  let value = m_work_continuation__combine.invoke_static_obj_obj(
    continuations.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_continuation__combine_internal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"combineInternal", b"(Ljava/util/List;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/work/WorkContinuation;>;)Landroidx/work/WorkContinuation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#combineInternal(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkContinuation::combine_internal(
  self : WorkContinuation,
  continuations : T,
) -> WorkContinuation {
  let value = m_work_continuation__combine_internal.invoke_obj_obj(
    self.0,
    continuations.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_continuation__enqueue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"enqueue", b"()Landroidx/work/Operation;",
  false,
)

///|
/// Enqueues the instance of `WorkContinuation` on the background thread.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#enqueue()>
pub fn WorkContinuation::enqueue(self : WorkContinuation) -> Operation {
  let value = m_work_continuation__enqueue.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_continuation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#WorkContinuation()>
pub fn WorkContinuation::new() -> WorkContinuation {
  let made = m_work_continuation__new.invoke_new_0()
  match made {
    Some(obj) => WorkContinuation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_continuation__then : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"then", b"(Landroidx/work/OneTimeWorkRequest;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// Adds new `OneTimeWorkRequest` items that depend on the successful completion of all previously added `OneTimeWorkRequest`s.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#then(androidx.work.OneTimeWorkRequest)>
pub fn[T : IsOneTimeWorkRequest] WorkContinuation::then(
  self : WorkContinuation,
  work : T,
) -> WorkContinuation {
  let value = m_work_continuation__then.invoke_obj_obj(
    self.0,
    work.as_one_time_work_request().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_continuation__then_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"then", b"(Ljava/util/List;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// Adds new `OneTimeWorkRequest` items that depend on the successful completion of all previously added `OneTimeWorkRequest`s.
/// signature: (Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;)Landroidx/work/WorkContinuation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#then(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkContinuation::then_list(
  self : WorkContinuation,
  work : T,
) -> WorkContinuation {
  let value = m_work_continuation__then_list.invoke_obj_obj(
    self.0,
    work.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_continuation__work_infos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"getWorkInfos", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Returns a `ListenableFuture` of a `List` of `WorkInfo`s that provides information about the status of each `OneTimeWorkRequest` in this `WorkContinuation`, as well as their prerequisites.
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#getWorkInfos()>
pub fn WorkContinuation::work_infos(
  self : WorkContinuation,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaUtil.List[WorkInfo]] {
  let value = m_work_continuation__work_infos.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
let m_work_continuation__work_infos_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkContinuation", b"getWorkInfosLiveData", b"()Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// Returns a `LiveData` list of `WorkInfo`s that provide information about the status of each `OneTimeWorkRequest` in this `WorkContinuation`, as well as their prerequisites.
/// signature: ()Landroidx/lifecycle/LiveData<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkContinuation#getWorkInfosLiveData()>
pub fn WorkContinuation::work_infos_live_data(
  self : WorkContinuation,
) -> @AndroidxLifecycle.LiveData[@JavaUtil.List[WorkInfo]] {
  let value = m_work_continuation__work_infos_live_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkContinuation::cast(
  obj : T,
) -> WorkContinuation? {
  @JniRuntime.cast(obj.as_jobject())
}
