///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroid/net/Uri;Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CaptureVideo>
/// java: androidx.activity.result.contract.ActivityResultContracts$CaptureVideo
pub struct ActivityResultContracts_CaptureVideo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CaptureVideo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CaptureVideo with fn from_jobject(
  obj,
) {
  ActivityResultContracts_CaptureVideo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_CaptureVideo with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$CaptureVideo",
  )
}

///|
pub impl Eq for ActivityResultContracts_CaptureVideo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_CaptureVideo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_CaptureVideo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_CaptureVideo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_CaptureVideo with Eq::{equal, not_equal}

///|
pub extend ActivityResultContracts_CaptureVideo with Hash::{hash_combine, hash}

///|
pub extend ActivityResultContracts_CaptureVideo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultContracts_CaptureVideo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_CaptureVideo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_CaptureVideo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultContracts_CaptureVideo {
  fn as_activity_result_contracts_capture_video(Self) -> ActivityResultContracts_CaptureVideo
}

///|
pub impl IsActivityResultContracts_CaptureVideo for ActivityResultContracts_CaptureVideo with fn as_activity_result_contracts_capture_video(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_CaptureVideo with IsActivityResultContracts_CaptureVideo::{
  as_activity_result_contracts_capture_video,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_CaptureVideo with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_CaptureVideo with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_CaptureVideo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_CaptureVideo with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contracts_capture_video__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CaptureVideo", b"createIntent",
  b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CaptureVideo#createIntent(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_CaptureVideo::create_intent(
  self : ActivityResultContracts_CaptureVideo,
  context : T0,
  input : T1,
) -> @AndroidContent.Intent {
  let value = m_activity_result_contracts_capture_video__create_intent.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_activity_result_contracts_capture_video__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CaptureVideo", b"getSynchronousResult",
  b"(Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CaptureVideo#getSynchronousResult(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_CaptureVideo::get_synchronous_result(
  self : ActivityResultContracts_CaptureVideo,
  context : T0,
  input : T1,
) -> ActivityResultContract_SynchronousResult[@JavaLang.Boolean]? {
  let value = m_activity_result_contracts_capture_video__get_synchronous_result.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_capture_video__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CaptureVideo", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CaptureVideo#CaptureVideo()>
pub fn ActivityResultContracts_CaptureVideo::new() -> ActivityResultContracts_CaptureVideo {
  let made = m_activity_result_contracts_capture_video__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_CaptureVideo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_CaptureVideo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_capture_video__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$CaptureVideo", b"parseResult",
  b"(ILandroid/content/Intent;)Ljava/lang/Boolean;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.CaptureVideo#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_CaptureVideo::parse_result(
  self : ActivityResultContracts_CaptureVideo,
  result_code : Int32,
  intent : T?,
) -> @JavaLang.Boolean {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_capture_video__parse_result.invoke_obj_i32_obj(
    self.0,
    result_code,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Boolean::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Boolean::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_CaptureVideo::cast(
  obj : T,
) -> ActivityResultContracts_CaptureVideo? {
  @JniRuntime.cast(obj.as_jobject())
}
