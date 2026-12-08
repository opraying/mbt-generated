///|
/// Updates progress for a `androidx.work.ListenableWorker`.
/// Docs: <https://developer.android.com/reference/androidx/work/ProgressUpdater>
/// java: androidx.work.ProgressUpdater
pub struct ProgressUpdater(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProgressUpdater with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProgressUpdater with fn from_jobject(obj) {
  ProgressUpdater(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProgressUpdater with fn static_class_name() {
  Some(b"androidx/work/ProgressUpdater")
}

///|
pub impl Eq for ProgressUpdater with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProgressUpdater with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProgressUpdater with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProgressUpdater with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProgressUpdater with Eq::{equal, not_equal}

///|
pub extend ProgressUpdater with Hash::{hash_combine, hash}

///|
pub extend ProgressUpdater with Show::{output, to_string}

///|
pub impl @debug.Debug for ProgressUpdater with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProgressUpdater",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProgressUpdater with @debug.Debug::{to_repr}

///|
pub(open) trait IsProgressUpdater {
  fn as_progress_updater(Self) -> ProgressUpdater
}

///|
pub impl IsProgressUpdater for ProgressUpdater with fn as_progress_updater(self) {
  self
}

///|
pub extend ProgressUpdater with IsProgressUpdater::{as_progress_updater}

///|
pub impl @JavaLang.IsObject for ProgressUpdater with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProgressUpdater with @JavaLang.IsObject::{as_object}

///|
let m_progress_updater__update_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ProgressUpdater", b"updateProgress", b"(Landroid/content/Context;Ljava/util/UUID;Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/util/UUID;Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ProgressUpdater#updateProgress(android.content.Context,%20java.util.UUID,%20androidx.work.Data)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsUUID, T2 : IsData] ProgressUpdater::update_progress(
  self : ProgressUpdater,
  context : T0,
  id : T1,
  data : T2,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  let args = m_progress_updater__update_progress.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = id.as_uuid().as_jobject()
  args.set_obj(1, held1)
  let held2 = data.as_data().as_jobject()
  args.set_obj(2, held2)
  let value = m_progress_updater__update_progress.invoke_obj(self.0, args)
  m_progress_updater__update_progress.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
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
pub fn[T : @JniRuntime.JavaObject] ProgressUpdater::cast(
  obj : T,
) -> ProgressUpdater? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.ProgressUpdater.updateProgress`.
pub fn ProgressUpdater::implement(
  update_progress : (@AndroidContent.Context, @JavaUtil.UUID, Data) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[
    @JniRuntime.JObject,
  ] raise?,
) -> ProgressUpdater raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/work/ProgressUpdater"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "updateProgress(Landroid/content/Context;Ljava/util/UUID;Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture;" &&
      __args.length() >= 3 {
      let __a0 : @AndroidContent.Context = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidContent.Context::from_jobject(obj)
      }
      let __a1 : @JavaUtil.UUID = match __args[1] {
        None => {
          @JniRuntime.abort_null()
          @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JavaUtil.UUID::from_jobject(obj)
      }
      let __a2 : Data = match __args[2] {
        None => {
          @JniRuntime.abort_null()
          Data::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => Data::from_jobject(obj)
      }
      Some(update_progress(__a0, __a1, __a2).as_jobject())
    } else {
      None
    }
  })
  ProgressUpdater::from_jobject(__proxy)
}
