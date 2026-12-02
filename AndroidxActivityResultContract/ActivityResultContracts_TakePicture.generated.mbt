/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroid/net/Uri;Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicture>
/// java: androidx.activity.result.contract.ActivityResultContracts$TakePicture
pub struct ActivityResultContracts_TakePicture(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicture with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicture with from_jobject(obj) {
  ActivityResultContracts_TakePicture(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicture with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$TakePicture")
}

pub impl Eq for ActivityResultContracts_TakePicture with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_TakePicture with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_TakePicture with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_TakePicture with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_TakePicture with Eq::{equal, not_equal}

pub extend ActivityResultContracts_TakePicture with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_TakePicture with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_TakePicture with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_TakePicture", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_TakePicture with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_TakePicture {
  as_activity_result_contracts_take_picture(Self) -> ActivityResultContracts_TakePicture
}

pub impl IsActivityResultContracts_TakePicture for ActivityResultContracts_TakePicture with as_activity_result_contracts_take_picture(self) {
  self
}

pub extend ActivityResultContracts_TakePicture with IsActivityResultContracts_TakePicture::{as_activity_result_contracts_take_picture}

pub impl IsActivityResultContract for ActivityResultContracts_TakePicture with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_TakePicture with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_TakePicture with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_TakePicture with @JavaLang.IsObject::{as_object}

let m_activity_result_contracts_take_picture__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicture", b"createIntent", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicture#createIntent(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_TakePicture::create_intent(self : ActivityResultContracts_TakePicture, context : T0, input : T1) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_take_picture__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture__create_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

let m_activity_result_contracts_take_picture__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicture", b"getSynchronousResult", b"(Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;Landroid/net/Uri;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicture#getSynchronousResult(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] ActivityResultContracts_TakePicture::get_synchronous_result(self : ActivityResultContracts_TakePicture, context : T0, input : T1) -> ActivityResultContract_SynchronousResult[@JavaLang.Boolean]? {
  let args = m_activity_result_contracts_take_picture__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contracts_take_picture__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicture", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicture#TakePicture()>
pub fn ActivityResultContracts_TakePicture::new() -> ActivityResultContracts_TakePicture {
  let made = m_activity_result_contracts_take_picture__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_TakePicture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_TakePicture::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_take_picture__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicture", b"parseResult", b"(ILandroid/content/Intent;)Ljava/lang/Boolean;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicture#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_TakePicture::parse_result(self : ActivityResultContracts_TakePicture, result_code : Int, intent : T?) -> @JavaLang.Boolean {
  let args = m_activity_result_contracts_take_picture__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Boolean::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Boolean::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_TakePicture::cast(obj : T) -> ActivityResultContracts_TakePicture? {
  @JniRuntime.cast(obj.as_jobject())
}

