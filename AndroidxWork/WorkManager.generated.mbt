///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager>
/// java: androidx.work.WorkManager
pub struct WorkManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkManager with fn from_jobject(obj) {
  WorkManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkManager with fn static_class_name() {
  Some(b"androidx/work/WorkManager")
}

///|
pub impl Eq for WorkManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkManager with Eq::{equal, not_equal}

///|
pub extend WorkManager with Hash::{hash_combine, hash}

///|
pub extend WorkManager with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkManager with fn to_repr(self) {
  @debug.Repr::opaque_("WorkManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkManager {
  fn as_work_manager(Self) -> WorkManager
}

///|
pub impl IsWorkManager for WorkManager with fn as_work_manager(self) {
  self
}

///|
pub extend WorkManager with IsWorkManager::{as_work_manager}

///|
pub impl @JavaLang.IsObject for WorkManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkManager with @JavaLang.IsObject::{as_object}

///|
let f_work_manager__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkManager", b"Companion", b"Landroidx/work/WorkManager$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#Companion>
pub fn WorkManager::get_companion() -> WorkManager_Companion {
  match f_work_manager__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkManager_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager_Companion::from_jobject(obj)
  }
}

///|
let m_work_manager__begin_unique_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"beginUniqueWork", b"(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#beginUniqueWork(java.lang.String,%20androidx.work.ExistingWorkPolicy,%20androidx.work.OneTimeWorkRequest)>
pub fn[T1 : IsExistingWorkPolicy, T2 : IsOneTimeWorkRequest] WorkManager::begin_unique_work(
  self : WorkManager,
  unique_work_name : String,
  existing_work_policy : T1,
  request : T2,
) -> WorkContinuation {
  let args = m_work_manager__begin_unique_work.borrow_args(3)
  args.set_string(0, unique_work_name)
  let held1 = existing_work_policy.as_existing_work_policy().as_jobject()
  args.set_obj(1, held1)
  let held2 = request.as_one_time_work_request().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_manager__begin_unique_work.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__begin_unique_work.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_manager__begin_unique_work_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"beginUniqueWork", b"(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Ljava/util/List;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;)Landroidx/work/WorkContinuation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#beginUniqueWork(java.lang.String,%20androidx.work.ExistingWorkPolicy,%20java.util.List)>
pub fn[T1 : IsExistingWorkPolicy, T2 : @JavaUtil.IsList] WorkManager::begin_unique_work_list(
  self : WorkManager,
  uniqueWorkName : String,
  existingWorkPolicy : T1,
  requests : T2,
) -> WorkContinuation {
  let args = m_work_manager__begin_unique_work_list.borrow_args(3)
  args.set_string(0, uniqueWorkName)
  let held1 = existingWorkPolicy.as_existing_work_policy().as_jobject()
  args.set_obj(1, held1)
  let held2 = requests.as_list().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_manager__begin_unique_work_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__begin_unique_work_list.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkContinuation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkContinuation::from_jobject(obj)
  }
}

///|
let m_work_manager__begin_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"beginWith", b"(Landroidx/work/OneTimeWorkRequest;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#beginWith(androidx.work.OneTimeWorkRequest)>
pub fn[T : IsOneTimeWorkRequest] WorkManager::begin_with(
  self : WorkManager,
  request : T,
) -> WorkContinuation {
  let value = m_work_manager__begin_with.invoke_obj_obj(
    self.0,
    request.as_one_time_work_request().as_jobject(),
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
let m_work_manager__begin_with_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"beginWith", b"(Ljava/util/List;)Landroidx/work/WorkContinuation;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;)Landroidx/work/WorkContinuation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#beginWith(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkManager::begin_with_list(
  self : WorkManager,
  requests : T,
) -> WorkContinuation {
  let value = m_work_manager__begin_with_list.invoke_obj_obj(
    self.0,
    requests.as_list().as_jobject(),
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
let m_work_manager__cancel_all_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"cancelAllWork", b"()Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#cancelAllWork()>
pub fn WorkManager::cancel_all_work(self : WorkManager) -> Operation {
  let value = m_work_manager__cancel_all_work.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__cancel_all_work_by_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"cancelAllWorkByTag", b"(Ljava/lang/String;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#cancelAllWorkByTag(java.lang.String)>
pub fn WorkManager::cancel_all_work_by_tag(
  self : WorkManager,
  tag : String,
) -> Operation {
  let args = m_work_manager__cancel_all_work_by_tag.borrow_args(1)
  args.set_string(0, tag)
  let value = m_work_manager__cancel_all_work_by_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__cancel_all_work_by_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__cancel_unique_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"cancelUniqueWork", b"(Ljava/lang/String;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#cancelUniqueWork(java.lang.String)>
pub fn WorkManager::cancel_unique_work(
  self : WorkManager,
  uniqueWorkName : String,
) -> Operation {
  let args = m_work_manager__cancel_unique_work.borrow_args(1)
  args.set_string(0, uniqueWorkName)
  let value = m_work_manager__cancel_unique_work.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__cancel_unique_work.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__cancel_work_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"cancelWorkById", b"(Ljava/util/UUID;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#cancelWorkById(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] WorkManager::cancel_work_by_id(
  self : WorkManager,
  id : T,
) -> Operation {
  let value = m_work_manager__cancel_work_by_id.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getConfiguration", b"()Landroidx/work/Configuration;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getConfiguration()>
pub fn WorkManager::configuration(self : WorkManager) -> Configuration {
  let value = m_work_manager__configuration.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration::from_jobject(obj)
  }
}

///|
let m_work_manager__create_cancel_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"createCancelPendingIntent", b"(Ljava/util/UUID;)Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#createCancelPendingIntent(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] WorkManager::create_cancel_pending_intent(
  self : WorkManager,
  id : T,
) -> @AndroidApp.PendingIntent {
  let value = m_work_manager__create_cancel_pending_intent.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_work_manager__enqueue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"enqueue", b"(Landroidx/work/WorkRequest;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#enqueue(androidx.work.WorkRequest)>
pub fn[T : IsWorkRequest] WorkManager::enqueue(
  self : WorkManager,
  request : T,
) -> Operation {
  let value = m_work_manager__enqueue.invoke_obj_obj(
    self.0,
    request.as_work_request().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__enqueue_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"enqueue", b"(Ljava/util/List;)Landroidx/work/Operation;",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkRequest;>;)Landroidx/work/Operation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#enqueue(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkManager::enqueue_list(
  self : WorkManager,
  requests : T,
) -> Operation {
  let value = m_work_manager__enqueue_list.invoke_obj_obj(
    self.0,
    requests.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__enqueue_unique_periodic_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"enqueueUniquePeriodicWork", b"(Ljava/lang/String;Landroidx/work/ExistingPeriodicWorkPolicy;Landroidx/work/PeriodicWorkRequest;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#enqueueUniquePeriodicWork(java.lang.String,%20androidx.work.ExistingPeriodicWorkPolicy,%20androidx.work.PeriodicWorkRequest)>
pub fn[T1 : IsExistingPeriodicWorkPolicy, T2 : IsPeriodicWorkRequest] WorkManager::enqueue_unique_periodic_work(
  self : WorkManager,
  uniqueWorkName : String,
  existingPeriodicWorkPolicy : T1,
  request : T2,
) -> Operation {
  let args = m_work_manager__enqueue_unique_periodic_work.borrow_args(3)
  args.set_string(0, uniqueWorkName)
  let held1 = existingPeriodicWorkPolicy
    .as_existing_periodic_work_policy()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = request.as_periodic_work_request().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_manager__enqueue_unique_periodic_work.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__enqueue_unique_periodic_work.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__enqueue_unique_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"enqueueUniqueWork", b"(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/Operation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#enqueueUniqueWork(java.lang.String,%20androidx.work.ExistingWorkPolicy,%20androidx.work.OneTimeWorkRequest)>
pub fn[T1 : IsExistingWorkPolicy, T2 : IsOneTimeWorkRequest] WorkManager::enqueue_unique_work(
  self : WorkManager,
  unique_work_name : String,
  existing_work_policy : T1,
  request : T2,
) -> Operation {
  let args = m_work_manager__enqueue_unique_work.borrow_args(3)
  args.set_string(0, unique_work_name)
  let held1 = existing_work_policy.as_existing_work_policy().as_jobject()
  args.set_obj(1, held1)
  let held2 = request.as_one_time_work_request().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_manager__enqueue_unique_work.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__enqueue_unique_work.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__enqueue_unique_work_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"enqueueUniqueWork", b"(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Ljava/util/List;)Landroidx/work/Operation;",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;)Landroidx/work/Operation;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#enqueueUniqueWork(java.lang.String,%20androidx.work.ExistingWorkPolicy,%20java.util.List)>
pub fn[T1 : IsExistingWorkPolicy, T2 : @JavaUtil.IsList] WorkManager::enqueue_unique_work_list(
  self : WorkManager,
  uniqueWorkName : String,
  existingWorkPolicy : T1,
  requests : T2,
) -> Operation {
  let args = m_work_manager__enqueue_unique_work_list.borrow_args(3)
  args.set_string(0, uniqueWorkName)
  let held1 = existingWorkPolicy.as_existing_work_policy().as_jobject()
  args.set_obj(1, held1)
  let held2 = requests.as_list().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_manager__enqueue_unique_work_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__enqueue_unique_work_list.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getInstance", b"(Landroid/content/Context;)Landroidx/work/WorkManager;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WorkManager::get_instance(
  context : T,
) -> WorkManager {
  let value = m_work_manager__get_instance.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_info_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfoById", b"(Ljava/util/UUID;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Ljava/util/UUID;)Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/WorkInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfoById(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] WorkManager::get_work_info_by_id(
  self : WorkManager,
  id : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[WorkInfo] {
  let value = m_work_manager__get_work_info_by_id.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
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
let m_work_manager__get_work_info_by_id_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfoByIdFlow", b"(Ljava/util/UUID;)Lkotlinx/coroutines/flow/Flow;",
  false,
)

///|
/// signature: (Ljava/util/UUID;)Lkotlinx/coroutines/flow/Flow<Landroidx/work/WorkInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfoByIdFlow(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] WorkManager::get_work_info_by_id_flow(
  self : WorkManager,
  id : T,
) -> @KotlinxCoroutinesFlow.Flow[WorkInfo] {
  let value = m_work_manager__get_work_info_by_id_flow.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_info_by_id_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfoByIdLiveData", b"(Ljava/util/UUID;)Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: (Ljava/util/UUID;)Landroidx/lifecycle/LiveData<Landroidx/work/WorkInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfoByIdLiveData(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] WorkManager::get_work_info_by_id_live_data(
  self : WorkManager,
  id : T,
) -> @AndroidxLifecycle.LiveData[WorkInfo] {
  let value = m_work_manager__get_work_info_by_id_live_data.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfos", b"(Landroidx/work/WorkQuery;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Landroidx/work/WorkQuery;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfos(androidx.work.WorkQuery)>
pub fn[T : IsWorkQuery] WorkManager::get_work_infos(
  self : WorkManager,
  workQuery : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaUtil.List[WorkInfo]] {
  let value = m_work_manager__get_work_infos.invoke_obj_obj(
    self.0,
    workQuery.as_work_query().as_jobject(),
  )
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
let m_work_manager__get_work_infos_by_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosByTag", b"(Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosByTag(java.lang.String)>
pub fn WorkManager::get_work_infos_by_tag(
  self : WorkManager,
  tag : String,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_by_tag.borrow_args(1)
  args.set_string(0, tag)
  let value = m_work_manager__get_work_infos_by_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_manager__get_work_infos_by_tag.release_args()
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
let m_work_manager__get_work_infos_by_tag_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosByTagFlow", b"(Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosByTagFlow(java.lang.String)>
pub fn WorkManager::get_work_infos_by_tag_flow(
  self : WorkManager,
  tag : String,
) -> @KotlinxCoroutinesFlow.Flow[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_by_tag_flow.borrow_args(1)
  args.set_string(0, tag)
  let value = m_work_manager__get_work_infos_by_tag_flow.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__get_work_infos_by_tag_flow.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos_by_tag_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosByTagLiveData", b"(Ljava/lang/String;)Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Landroidx/lifecycle/LiveData<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosByTagLiveData(java.lang.String)>
pub fn WorkManager::get_work_infos_by_tag_live_data(
  self : WorkManager,
  tag : String,
) -> @AndroidxLifecycle.LiveData[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_by_tag_live_data.borrow_args(1)
  args.set_string(0, tag)
  let value = m_work_manager__get_work_infos_by_tag_live_data.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__get_work_infos_by_tag_live_data.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosFlow", b"(Landroidx/work/WorkQuery;)Lkotlinx/coroutines/flow/Flow;",
  false,
)

///|
/// signature: (Landroidx/work/WorkQuery;)Lkotlinx/coroutines/flow/Flow<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosFlow(androidx.work.WorkQuery)>
pub fn[T : IsWorkQuery] WorkManager::get_work_infos_flow(
  self : WorkManager,
  workQuery : T,
) -> @KotlinxCoroutinesFlow.Flow[@JavaUtil.List[WorkInfo]] {
  let value = m_work_manager__get_work_infos_flow.invoke_obj_obj(
    self.0,
    workQuery.as_work_query().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos_for_unique_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosForUniqueWork", b"(Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosForUniqueWork(java.lang.String)>
pub fn WorkManager::get_work_infos_for_unique_work(
  self : WorkManager,
  uniqueWorkName : String,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_for_unique_work.borrow_args(1)
  args.set_string(0, uniqueWorkName)
  let value = m_work_manager__get_work_infos_for_unique_work.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__get_work_infos_for_unique_work.release_args()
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
let m_work_manager__get_work_infos_for_unique_work_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosForUniqueWorkFlow", b"(Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosForUniqueWorkFlow(java.lang.String)>
pub fn WorkManager::get_work_infos_for_unique_work_flow(
  self : WorkManager,
  uniqueWorkName : String,
) -> @KotlinxCoroutinesFlow.Flow[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_for_unique_work_flow.borrow_args(1)
  args.set_string(0, uniqueWorkName)
  let value = m_work_manager__get_work_infos_for_unique_work_flow.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__get_work_infos_for_unique_work_flow.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos_for_unique_work_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosForUniqueWorkLiveData", b"(Ljava/lang/String;)Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Landroidx/lifecycle/LiveData<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosForUniqueWorkLiveData(java.lang.String)>
pub fn WorkManager::get_work_infos_for_unique_work_live_data(
  self : WorkManager,
  uniqueWorkName : String,
) -> @AndroidxLifecycle.LiveData[@JavaUtil.List[WorkInfo]] {
  let args = m_work_manager__get_work_infos_for_unique_work_live_data.borrow_args(
    1,
  )
  args.set_string(0, uniqueWorkName)
  let value = m_work_manager__get_work_infos_for_unique_work_live_data.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_work_manager__get_work_infos_for_unique_work_live_data.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
let m_work_manager__get_work_infos_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getWorkInfosLiveData", b"(Landroidx/work/WorkQuery;)Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: (Landroidx/work/WorkQuery;)Landroidx/lifecycle/LiveData<Ljava/util/List<Landroidx/work/WorkInfo;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getWorkInfosLiveData(androidx.work.WorkQuery)>
pub fn[T : IsWorkQuery] WorkManager::get_work_infos_live_data(
  self : WorkManager,
  workQuery : T,
) -> @AndroidxLifecycle.LiveData[@JavaUtil.List[WorkInfo]] {
  let value = m_work_manager__get_work_infos_live_data.invoke_obj_obj(
    self.0,
    workQuery.as_work_query().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
let m_work_manager__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"initialize", b"(Landroid/content/Context;Landroidx/work/Configuration;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#initialize(android.content.Context,%20androidx.work.Configuration)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsConfiguration] WorkManager::initialize(
  context : T0,
  configuration : T1,
) -> Unit {
  let args = m_work_manager__initialize.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = configuration.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_work_manager__initialize.invoke_static_void(args)
  m_work_manager__initialize.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_work_manager__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getInstance", b"()Landroidx/work/WorkManager;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getInstance()>
pub fn WorkManager::instance() -> WorkManager {
  let value = m_work_manager__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager::from_jobject(obj)
  }
}

///|
let m_work_manager__is_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"isInitialized", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#isInitialized()>
pub fn WorkManager::is_initialized() -> Bool {
  let value = m_work_manager__is_initialized.invoke_static_bool_0()
  value
}

///|
let m_work_manager__last_cancel_all_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getLastCancelAllTimeMillis", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getLastCancelAllTimeMillis()>
pub fn WorkManager::last_cancel_all_time_millis(
  self : WorkManager,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Long] {
  let value = m_work_manager__last_cancel_all_time_millis.invoke_obj_0(self.0)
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
let m_work_manager__last_cancel_all_time_millis_live_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"getLastCancelAllTimeMillisLiveData", b"()Landroidx/lifecycle/LiveData;",
  false,
)

///|
/// signature: ()Landroidx/lifecycle/LiveData<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#getLastCancelAllTimeMillisLiveData()>
pub fn WorkManager::last_cancel_all_time_millis_live_data(
  self : WorkManager,
) -> @AndroidxLifecycle.LiveData[@JavaLang.Long] {
  let value = m_work_manager__last_cancel_all_time_millis_live_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.LiveData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.LiveData::from_jobject(obj)
  }
}

///|
let m_work_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#WorkManager()>
pub fn WorkManager::new() -> WorkManager {
  let made = m_work_manager__new.invoke_new_0()
  match made {
    Some(obj) => WorkManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_manager__prune_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"pruneWork", b"()Landroidx/work/Operation;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#pruneWork()>
pub fn WorkManager::prune_work(self : WorkManager) -> Operation {
  let value = m_work_manager__prune_work.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Operation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Operation::from_jobject(obj)
  }
}

///|
let m_work_manager__update_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager", b"updateWork", b"(Landroidx/work/WorkRequest;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Landroidx/work/WorkRequest;)Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/WorkManager$UpdateResult;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager#updateWork(androidx.work.WorkRequest)>
pub fn[T : IsWorkRequest] WorkManager::update_work(
  self : WorkManager,
  request : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[WorkManager_UpdateResult] {
  let value = m_work_manager__update_work.invoke_obj_obj(
    self.0,
    request.as_work_request().as_jobject(),
  )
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
pub fn[T : @JniRuntime.JavaObject] WorkManager::cast(obj : T) -> WorkManager? {
  @JniRuntime.cast(obj.as_jobject())
}
