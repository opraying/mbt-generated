/// signature: Landroidx/activity/result/contract/ActivityResultContract<Landroidx/activity/result/PickVisualMediaRequest;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia>
/// java: androidx.activity.result.contract.ActivityResultContracts$PickVisualMedia
pub struct ActivityResultContracts_PickVisualMedia(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia with from_jobject(obj) {
  ActivityResultContracts_PickVisualMedia(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_PickVisualMedia with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia")
}

pub impl Eq for ActivityResultContracts_PickVisualMedia with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_PickVisualMedia with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_PickVisualMedia with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_PickVisualMedia with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_PickVisualMedia with Eq::{equal, not_equal}

pub extend ActivityResultContracts_PickVisualMedia with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_PickVisualMedia with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_PickVisualMedia with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_PickVisualMedia", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_PickVisualMedia with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_PickVisualMedia {
  as_activity_result_contracts_pick_visual_media(Self) -> ActivityResultContracts_PickVisualMedia
}

pub impl IsActivityResultContracts_PickVisualMedia for ActivityResultContracts_PickVisualMedia with as_activity_result_contracts_pick_visual_media(self) {
  self
}

pub extend ActivityResultContracts_PickVisualMedia with IsActivityResultContracts_PickVisualMedia::{as_activity_result_contracts_pick_visual_media}

pub impl IsActivityResultContract for ActivityResultContracts_PickVisualMedia with as_activity_result_contract(self) {
  ActivityResultContract::from_jobject(self.0)
}

pub extend ActivityResultContracts_PickVisualMedia with IsActivityResultContract::{as_activity_result_contract}

pub impl @JavaLang.IsObject for ActivityResultContracts_PickVisualMedia with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_PickVisualMedia with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#ACTION_SYSTEM_FALLBACK_PICK_IMAGES>
pub const ActivityResultContracts_PickVisualMedia_ACTION_SYSTEM_FALLBACK_PICK_IMAGES : String = "androidx.activity.result.contract.action.PICK_IMAGES"

let f_activity_result_contracts_pick_visual_media__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"Companion", b"Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$Companion;", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#Companion>
pub fn ActivityResultContracts_PickVisualMedia::get_companion() -> ActivityResultContracts_PickVisualMedia_Companion {
  match f_activity_result_contracts_pick_visual_media__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityResultContracts_PickVisualMedia_Companion::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_ACCENT_COLOR>
pub const ActivityResultContracts_PickVisualMedia_EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_ACCENT_COLOR : String = "androidx.activity.result.contract.extra.PICK_IMAGES_ACCENT_COLOR"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_IN_ORDER>
pub const ActivityResultContracts_PickVisualMedia_EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_IN_ORDER : String = "androidx.activity.result.contract.extra.PICK_IMAGES_IN_ORDER"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_LAUNCH_TAB>
pub const ActivityResultContracts_PickVisualMedia_EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_LAUNCH_TAB : String = "androidx.activity.result.contract.extra.PICK_IMAGES_LAUNCH_TAB"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_MAX>
pub const ActivityResultContracts_PickVisualMedia_EXTRA_SYSTEM_FALLBACK_PICK_IMAGES_MAX : String = "androidx.activity.result.contract.extra.PICK_IMAGES_MAX"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#GMS_ACTION_PICK_IMAGES>
pub const ActivityResultContracts_PickVisualMedia_GMS_ACTION_PICK_IMAGES : String = "com.google.android.gms.provider.action.PICK_IMAGES"

/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#GMS_EXTRA_PICK_IMAGES_MAX>
pub const ActivityResultContracts_PickVisualMedia_GMS_EXTRA_PICK_IMAGES_MAX : String = "com.google.android.gms.provider.extra.PICK_IMAGES_MAX"

let m_activity_result_contracts_pick_visual_media__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"createIntent", b"(Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroid/content/Intent;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#createIntent(android.content.Context,%20androidx.activity.result.PickVisualMediaRequest)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_PickVisualMedia::create_intent(self : ActivityResultContracts_PickVisualMedia, context : T, input : @JniRuntime.JObject) -> @AndroidContent.Intent {
  let args = m_activity_result_contracts_pick_visual_media__create_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_pick_visual_media__create_intent.invoke_obj(self.0, args)
  m_activity_result_contracts_pick_visual_media__create_intent.release_args()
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

let m_activity_result_contracts_pick_visual_media__get_synchronous_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"getSynchronousResult", b"(Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult;", false)
/// signature: (Landroid/content/Context;Landroidx/activity/result/PickVisualMediaRequest;)Landroidx/activity/result/contract/ActivityResultContract$SynchronousResult<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#getSynchronousResult(android.content.Context,%20androidx.activity.result.PickVisualMediaRequest)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_PickVisualMedia::get_synchronous_result(self : ActivityResultContracts_PickVisualMedia, context : T, input : @JniRuntime.JObject) -> ActivityResultContract_SynchronousResult[@AndroidNet.Uri]? {
  let args = m_activity_result_contracts_pick_visual_media__get_synchronous_result.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = input.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_pick_visual_media__get_synchronous_result.invoke_obj(self.0, args)
  m_activity_result_contracts_pick_visual_media__get_synchronous_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityResultContract_SynchronousResult::from_jobject(obj))
  }
}

let m_activity_result_contracts_pick_visual_media__is_photo_picker_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"isPhotoPickerAvailable", b"()Z", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#isPhotoPickerAvailable()>
pub fn ActivityResultContracts_PickVisualMedia::is_photo_picker_available() -> Bool {
  let value = m_activity_result_contracts_pick_visual_media__is_photo_picker_available.invoke_static_bool_0()
  value
}

let m_activity_result_contracts_pick_visual_media__is_photo_picker_available_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"isPhotoPickerAvailable", b"(Landroid/content/Context;)Z", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#isPhotoPickerAvailable(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ActivityResultContracts_PickVisualMedia::is_photo_picker_available_context(context : T) -> Bool {
  let value = m_activity_result_contracts_pick_visual_media__is_photo_picker_available_context.invoke_static_bool_obj(context.as_context().as_jobject())
  value
}

let m_activity_result_contracts_pick_visual_media__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#PickVisualMedia()>
pub fn ActivityResultContracts_PickVisualMedia::new() -> ActivityResultContracts_PickVisualMedia {
  let made = m_activity_result_contracts_pick_visual_media__new.invoke_new_0()
  match made {
    Some(obj) => ActivityResultContracts_PickVisualMedia::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContracts_PickVisualMedia::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_activity_result_contracts_pick_visual_media__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia", b"parseResult", b"(ILandroid/content/Intent;)Landroid/net/Uri;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.PickVisualMedia#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ActivityResultContracts_PickVisualMedia::parse_result(self : ActivityResultContracts_PickVisualMedia, result_code : Int, intent : T?) -> @AndroidNet.Uri? {
  let args = m_activity_result_contracts_pick_visual_media__parse_result.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_result_contracts_pick_visual_media__parse_result.invoke_obj(self.0, args)
  m_activity_result_contracts_pick_visual_media__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_PickVisualMedia::cast(obj : T) -> ActivityResultContracts_PickVisualMedia? {
  @JniRuntime.cast(obj.as_jobject())
}

