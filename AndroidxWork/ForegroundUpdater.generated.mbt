///|
/// Manages updating `android.app.Notification`s when a `ListenableWorker` transitions to running in the context of a foreground `android.app.Service`.
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundUpdater>
/// java: androidx.work.ForegroundUpdater
pub struct ForegroundUpdater(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForegroundUpdater with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForegroundUpdater with fn from_jobject(obj) {
  ForegroundUpdater(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForegroundUpdater with fn static_class_name() {
  Some(b"androidx/work/ForegroundUpdater")
}

///|
pub impl Eq for ForegroundUpdater with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ForegroundUpdater with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForegroundUpdater with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForegroundUpdater with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForegroundUpdater with Eq::{equal, not_equal}

///|
pub extend ForegroundUpdater with Hash::{hash_combine, hash}

///|
pub extend ForegroundUpdater with Show::{output, to_string}

///|
pub impl @debug.Debug for ForegroundUpdater with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ForegroundUpdater",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForegroundUpdater with @debug.Debug::{to_repr}

///|
pub(open) trait IsForegroundUpdater {
  fn as_foreground_updater(Self) -> ForegroundUpdater
}

///|
pub impl IsForegroundUpdater for ForegroundUpdater with fn as_foreground_updater(
  self,
) {
  self
}

///|
pub extend ForegroundUpdater with IsForegroundUpdater::{as_foreground_updater}

///|
pub impl @JavaLang.IsObject for ForegroundUpdater with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForegroundUpdater with @JavaLang.IsObject::{as_object}

///|
let m_foreground_updater__set_foreground_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ForegroundUpdater", b"setForegroundAsync", b"(Landroid/content/Context;Ljava/util/UUID;Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/util/UUID;Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ForegroundUpdater#setForegroundAsync(android.content.Context,%20java.util.UUID,%20androidx.work.ForegroundInfo)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtil.IsUUID,
  T2 : IsForegroundInfo,
] ForegroundUpdater::set_foreground_async(
  self : ForegroundUpdater,
  context : T0,
  id : T1,
  foreground_info : T2,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  let args = m_foreground_updater__set_foreground_async.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = id.as_uuid().as_jobject()
  args.set_obj(1, held1)
  let held2 = foreground_info.as_foreground_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_foreground_updater__set_foreground_async.invoke_obj(
    self.0,
    args,
  )
  m_foreground_updater__set_foreground_async.release_args()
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
pub fn[T : @JniRuntime.JavaObject] ForegroundUpdater::cast(
  obj : T,
) -> ForegroundUpdater? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.ForegroundUpdater.setForegroundAsync`.
pub fn ForegroundUpdater::implement(
  set_foreground_async : (
    @AndroidContent.Context,
    @JavaUtil.UUID,
    ForegroundInfo,
  ) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JniRuntime.JObject] raise?,
) -> ForegroundUpdater raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/ForegroundUpdater"],
    (__sig, __args) => {
      if __sig ==
        "setForegroundAsync(Landroid/content/Context;Ljava/util/UUID;Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture;" &&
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
        let __a2 : ForegroundInfo = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            ForegroundInfo::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ForegroundInfo::from_jobject(obj)
        }
        Some(set_foreground_async(__a0, __a1, __a2).as_jobject())
      } else {
        None
      }
    },
  )
  ForegroundUpdater::from_jobject(__proxy)
}
