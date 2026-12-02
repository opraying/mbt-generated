/// signature: Landroidx/activity/result/contract/ActivityResultContract<Ljava/lang/Void;Landroid/graphics/Bitmap;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicturePreview>
/// java: androidx.activity.result.contract.ActivityResultContracts$TakePicturePreview
pub struct ActivityResultContracts_TakePicturePreview(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicturePreview with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicturePreview with from_jobject(obj) {
  ActivityResultContracts_TakePicturePreview(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_TakePicturePreview with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$TakePicturePreview")
}

pub impl Eq for ActivityResultContracts_TakePicturePreview with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_TakePicturePreview with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_TakePicturePreview with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_TakePicturePreview with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_TakePicturePreview with Eq::{equal, not_equal}

pub extend ActivityResultContracts_TakePicturePreview with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_TakePicturePreview with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_TakePicturePreview with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_TakePicturePreview", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_TakePicturePreview with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_TakePicturePreview {
  as_activity_result_contracts_take_picture_preview(Self) -> ActivityResultContracts_TakePicturePreview
}

pub impl IsActivityResultContracts_TakePicturePreview for ActivityResultContracts_TakePicturePreview with as_activity_result_contracts_take_picture_preview(self) {
  self
}

pub extend ActivityResultContracts_TakePicturePreview with IsActivityResultContracts_TakePicturePreview::{as_activity_result_contracts_take_picture_preview}

pub impl IsActivityResultContract for ActivityResultContracts_TakePicturePreview with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_TakePicturePreview with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_TakePicturePreview with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_TakePicturePreview with @JavaLang.IsObject::{as_object}

let m_activity_result_contracts_take_picture_preview__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicturePreview", b"createIntent", b"(Landroid/content/Context;Ljava/lang/Void;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicturePreview#createIntent(android.content.Context,%20java.lang.Void)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsVoid] ActivityResultContracts_TakePicturePreview::create_intent(self : ActivityResultContracts_TakePicturePreview, context : T0, input : T1?) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_take_picture_preview__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_void().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture_preview__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture_preview__create_intent.release_args()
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

let m_activity_result_contracts_take_picture_preview__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicturePreview", b"getSynchronousResult", b"(Landroid/content/Context;Ljava/lang/Void;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;Ljava/lang/Void;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Landroid/graphics/Bitmap;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicturePreview#getSynchronousResult(android.content.Context,%20java.lang.Void)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsVoid] ActivityResultContracts_TakePicturePreview::get_synchronous_result(self : ActivityResultContracts_TakePicturePreview, context : T0, input : T1?) -> ActivityResultContract_SynchronousResult[@AndroidGraphics.Bitmap]? {
  let args = m_activity_result_contracts_take_picture_preview__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_void().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture_preview__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture_preview__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contracts_take_picture_preview__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicturePreview", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicturePreview#TakePicturePreview()>
pub fn ActivityResultContracts_TakePicturePreview::new() -> ActivityResultContracts_TakePicturePreview {
  let made = m_activity_result_contracts_take_picture_preview__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_TakePicturePreview::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_TakePicturePreview::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_take_picture_preview__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$TakePicturePreview", b"parseResult", b"(ILandroid/content/Intent;)Landroid/graphics/Bitmap;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.TakePicturePreview#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_TakePicturePreview::parse_result(self : ActivityResultContracts_TakePicturePreview, result_code : Int, intent : T?) -> @AndroidGraphics.Bitmap? {
  let args = m_activity_result_contracts_take_picture_preview__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_take_picture_preview__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_take_picture_preview__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_TakePicturePreview::cast(obj : T) -> ActivityResultContracts_TakePicturePreview? {
  @JniRuntime.cast(obj.as_jobject())
}

