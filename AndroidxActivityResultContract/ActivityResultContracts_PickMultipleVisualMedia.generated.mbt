///|
/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroidx/activity/result/PickVisualMediaRequest;Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickMultipleVisualMedia
pub struct ActivityResultContracts_PickMultipleVisualMedia(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia with fn from_jobject(
  obj,
) {
  ActivityResultContracts_PickMultipleVisualMedia(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickMultipleVisualMedia with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  )
}

///|
pub impl Eq for ActivityResultContracts_PickMultipleVisualMedia with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_PickMultipleVisualMedia with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_PickMultipleVisualMedia with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_PickMultipleVisualMedia with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_PickMultipleVisualMedia",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_PickMultipleVisualMedia {
  fn as_activity_result_contracts_pick_multiple_visual_media(Self) -> ActivityResultContracts_PickMultipleVisualMedia
}

///|
pub impl IsActivityResultContracts_PickMultipleVisualMedia for ActivityResultContracts_PickMultipleVisualMedia with fn as_activity_result_contracts_pick_multiple_visual_media(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with IsActivityResultContracts_PickMultipleVisualMedia::{
  as_activity_result_contracts_pick_multiple_visual_media,
}

///|
pub impl IsActivityResultContract for ActivityResultContracts_PickMultipleVisualMedia with fn as_activity_result_contract(
  self,
) {
  ActivityResultContract::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with IsActivityResultContract::{
  as_activity_result_contract,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_PickMultipleVisualMedia with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_PickMultipleVisualMedia with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_result_contracts_pick_multiple_visual_media__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#Companion>
pub fn ActivityResultContracts_PickMultipleVisualMedia::get_companion() -> ActivityResultContracts_PickMultipleVisualMedia_Companion {
  match
    f_activity_result_contracts_pick_multiple_visual_media__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickMultipleVisualMedia_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ActivityResultContracts_PickMultipleVisualMedia_Companion::from_jobject(
        obj,
      )
  }
}

///|
let m_activity_result_contracts_pick_multiple_visual_media__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"createIntent", b"(Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#createIntent(android.content.Context,%20androidx.activity.result.PickVisualMediaRequest)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_PickMultipleVisualMedia::create_intent(
  self : ActivityResultContracts_PickMultipleVisualMedia,
  context : T,
  input : @JniRuntime.JObject,
) -> @AndroidContent.Intent {
  let value = m_activity_result_contracts_pick_multiple_visual_media__create_intent.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_jobject(),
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
let m_activity_result_contracts_pick_multiple_visual_media__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"getSynchronousResult", b"(Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;",
  false,
)

///|
/// signature: (Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Ljava/util/List<Landroid/net/Uri;>;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#getSynchronousResult(android.content.Context,%20androidx.activity.result.PickVisualMediaRequest)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_PickMultipleVisualMedia::get_synchronous_result(
  self : ActivityResultContracts_PickMultipleVisualMedia,
  context : T,
  input : @JniRuntime.JObject,
) -> ActivityResultContract_SynchronousResult[@JavaUtil.List[@AndroidNet.Uri]]? {
  let value = m_activity_result_contracts_pick_multiple_visual_media__get_synchronous_result.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    input.as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

///|
let m_activity_result_contracts_pick_multiple_visual_media__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#PickMultipleVisualMedia()>
pub fn ActivityResultContracts_PickMultipleVisualMedia::new() -> ActivityResultContracts_PickMultipleVisualMedia {
  let made = m_activity_result_contracts_pick_multiple_visual_media__new.invoke_new_0()
  match made {
    Some(obj) =>
      ActivityResultContracts_PickMultipleVisualMedia::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickMultipleVisualMedia::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_pick_multiple_visual_media__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#PickMultipleVisualMedia(int)>
pub fn ActivityResultContracts_PickMultipleVisualMedia::new_int(
  max_items : Int32,
) -> ActivityResultContracts_PickMultipleVisualMedia {
  let made = m_activity_result_contracts_pick_multiple_visual_media__new_int.invoke_new_i32(
    max_items,
  )
  match made {
    Some(obj) =>
      ActivityResultContracts_PickMultipleVisualMedia::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickMultipleVisualMedia::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contracts_pick_multiple_visual_media__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia",
  b"parseResult", b"(ILandroid/content/Intent;)Ljava/util/List;", false,
)

///|
/// signature: (ILandroid/content/Intent;)Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickMultipleVisualMedia#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_PickMultipleVisualMedia::parse_result(
  self : ActivityResultContracts_PickMultipleVisualMedia,
  result_code : Int32,
  intent : T?,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_activity_result_contracts_pick_multiple_visual_media__parse_result.invoke_obj_i32_obj(
    self.0,
    result_code,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickMultipleVisualMedia::cast(
  obj : T,
) -> ActivityResultContracts_PickMultipleVisualMedia? {
  @JniRuntime.cast(obj.as_jobject())
}
