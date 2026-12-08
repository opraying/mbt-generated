///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequestKt>
/// java: androidx.activity.result.PickVisualMediaRequestKt
pub struct PickVisualMediaRequestKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequestKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequestKt with fn from_jobject(
  obj,
) {
  PickVisualMediaRequestKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequestKt with fn static_class_name() {
  Some(b"androidx/activity/result/PickVisualMediaRequestKt")
}

///|
pub impl Eq for PickVisualMediaRequestKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PickVisualMediaRequestKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PickVisualMediaRequestKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PickVisualMediaRequestKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PickVisualMediaRequestKt with Eq::{equal, not_equal}

///|
pub extend PickVisualMediaRequestKt with Hash::{hash_combine, hash}

///|
pub extend PickVisualMediaRequestKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PickVisualMediaRequestKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PickVisualMediaRequestKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PickVisualMediaRequestKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPickVisualMediaRequestKt {
  fn as_pick_visual_media_request_kt(Self) -> PickVisualMediaRequestKt
}

///|
pub impl IsPickVisualMediaRequestKt for PickVisualMediaRequestKt with fn as_pick_visual_media_request_kt(
  self,
) {
  self
}

///|
pub extend PickVisualMediaRequestKt with IsPickVisualMediaRequestKt::{
  as_pick_visual_media_request_kt,
}

///|
pub impl @JavaLang.IsObject for PickVisualMediaRequestKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PickVisualMediaRequestKt with @JavaLang.IsObject::{as_object}

///|
let m_pick_visual_media_request_kt__pick_visual_media_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequestKt", b"PickVisualMediaRequest",
  b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;IZLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;)Landroidx/activity/result/PickVisualMediaRequest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequestKt#PickVisualMediaRequest(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.VisualMediaType,%20int,%20boolean,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.DefaultTab)>
pub fn[
  T0 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_VisualMediaType,
  T3 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_DefaultTab,
] PickVisualMediaRequestKt::pick_visual_media_request(
  media_type : T0,
  max_items : Int32,
  is_ordered_selection : Bool,
  default_tab : T3,
) -> PickVisualMediaRequest {
  let args = m_pick_visual_media_request_kt__pick_visual_media_request.borrow_args(
    4,
  )
  let held0 = media_type
    .as_activity_result_contracts_pick_visual_media_visual_media_type()
    .as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_items)
  args.set_bool(2, is_ordered_selection)
  let held3 = default_tab
    .as_activity_result_contracts_pick_visual_media_default_tab()
    .as_jobject()
  args.set_obj(3, held3)
  let value = m_pick_visual_media_request_kt__pick_visual_media_request.invoke_static_obj(
    args,
  )
  m_pick_visual_media_request_kt__pick_visual_media_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_kt__pick_visual_media_request_long_visual_media_type_int_bool_default_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequestKt", b"PickVisualMediaRequest",
  b"(JLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;IZLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;)Landroidx/activity/result/PickVisualMediaRequest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequestKt#PickVisualMediaRequest(long,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.VisualMediaType,%20int,%20boolean,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.DefaultTab)>
pub fn[
  T1 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_VisualMediaType,
  T4 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_DefaultTab,
] PickVisualMediaRequestKt::pick_visual_media_request_long_visual_media_type_int_bool_default_tab(
  accent_color : Int64,
  media_type : T1,
  max_items : Int32,
  is_ordered_selection : Bool,
  default_tab : T4,
) -> PickVisualMediaRequest {
  let args = m_pick_visual_media_request_kt__pick_visual_media_request_long_visual_media_type_int_bool_default_tab.borrow_args(
    5,
  )
  args.set_i64(0, accent_color)
  let held1 = media_type
    .as_activity_result_contracts_pick_visual_media_visual_media_type()
    .as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, max_items)
  args.set_bool(3, is_ordered_selection)
  let held4 = default_tab
    .as_activity_result_contracts_pick_visual_media_default_tab()
    .as_jobject()
  args.set_obj(4, held4)
  let value = m_pick_visual_media_request_kt__pick_visual_media_request_long_visual_media_type_int_bool_default_tab.invoke_static_obj(
    args,
  )
  m_pick_visual_media_request_kt__pick_visual_media_request_long_visual_media_type_int_bool_default_tab.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_long_visual_media_type_int_bool_default_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequestKt", b"PickVisualMediaRequest",
  b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities;JLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;IZLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;)Landroidx/activity/result/PickVisualMediaRequest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequestKt#PickVisualMediaRequest(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.MediaCapabilities,%20long,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.VisualMediaType,%20int,%20boolean,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.DefaultTab)>
pub fn[
  T0 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_MediaCapabilities,
  T2 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_VisualMediaType,
  T5 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_DefaultTab,
] PickVisualMediaRequestKt::pick_visual_media_request_media_capabilities_long_visual_media_type_int_bool_default_tab(
  media_capabilities_for_transcoding : T0?,
  accent_color : Int64,
  media_type : T2,
  max_items : Int32,
  is_ordered_selection : Bool,
  default_tab : T5,
) -> PickVisualMediaRequest {
  let args = m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_long_visual_media_type_int_bool_default_tab.borrow_args(
    6,
  )
  let held0 = match media_capabilities_for_transcoding {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_activity_result_contracts_pick_visual_media_media_capabilities()
      .as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i64(1, accent_color)
  let held2 = media_type
    .as_activity_result_contracts_pick_visual_media_visual_media_type()
    .as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, max_items)
  args.set_bool(4, is_ordered_selection)
  let held5 = default_tab
    .as_activity_result_contracts_pick_visual_media_default_tab()
    .as_jobject()
  args.set_obj(5, held5)
  let value = m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_long_visual_media_type_int_bool_default_tab.invoke_static_obj(
    args,
  )
  m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_long_visual_media_type_int_bool_default_tab.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_visual_media_type_int_bool_default_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequestKt", b"PickVisualMediaRequest",
  b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities;Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;IZLandroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;)Landroidx/activity/result/PickVisualMediaRequest;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequestKt#PickVisualMediaRequest(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.MediaCapabilities,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.VisualMediaType,%20int,%20boolean,%20androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.DefaultTab)>
pub fn[
  T0 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_MediaCapabilities,
  T1 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_VisualMediaType,
  T4 : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_DefaultTab,
] PickVisualMediaRequestKt::pick_visual_media_request_media_capabilities_visual_media_type_int_bool_default_tab(
  media_capabilities_for_transcoding : T0?,
  media_type : T1,
  max_items : Int32,
  is_ordered_selection : Bool,
  default_tab : T4,
) -> PickVisualMediaRequest {
  let args = m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_visual_media_type_int_bool_default_tab.borrow_args(
    5,
  )
  let held0 = match media_capabilities_for_transcoding {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_activity_result_contracts_pick_visual_media_media_capabilities()
      .as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = media_type
    .as_activity_result_contracts_pick_visual_media_visual_media_type()
    .as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, max_items)
  args.set_bool(3, is_ordered_selection)
  let held4 = default_tab
    .as_activity_result_contracts_pick_visual_media_default_tab()
    .as_jobject()
  args.set_obj(4, held4)
  let value = m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_visual_media_type_int_bool_default_tab.invoke_static_obj(
    args,
  )
  m_pick_visual_media_request_kt__pick_visual_media_request_media_capabilities_visual_media_type_int_bool_default_tab.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PickVisualMediaRequestKt::cast(
  obj : T,
) -> PickVisualMediaRequestKt? {
  @JniRuntime.cast(obj.as_jobject())
}
