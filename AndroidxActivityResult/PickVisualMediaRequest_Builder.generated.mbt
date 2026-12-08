///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder>
/// java: androidx.activity.result.PickVisualMediaRequest$Builder
pub struct PickVisualMediaRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest_Builder with fn from_jobject(
  obj,
) {
  PickVisualMediaRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest_Builder with fn static_class_name() {
  Some(b"androidx/activity/result/PickVisualMediaRequest$Builder")
}

///|
pub impl Eq for PickVisualMediaRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PickVisualMediaRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PickVisualMediaRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PickVisualMediaRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PickVisualMediaRequest_Builder with Eq::{equal, not_equal}

///|
pub extend PickVisualMediaRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend PickVisualMediaRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PickVisualMediaRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PickVisualMediaRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PickVisualMediaRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPickVisualMediaRequest_Builder {
  fn as_pick_visual_media_request_builder(Self) -> PickVisualMediaRequest_Builder
}

///|
pub impl IsPickVisualMediaRequest_Builder for PickVisualMediaRequest_Builder with fn as_pick_visual_media_request_builder(
  self,
) {
  self
}

///|
pub extend PickVisualMediaRequest_Builder with IsPickVisualMediaRequest_Builder::{
  as_pick_visual_media_request_builder,
}

///|
pub impl @JavaLang.IsObject for PickVisualMediaRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PickVisualMediaRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_pick_visual_media_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"build", b"()Landroidx/activity/result/PickVisualMediaRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#build()>
pub fn PickVisualMediaRequest_Builder::build(
  self : PickVisualMediaRequest_Builder,
) -> PickVisualMediaRequest {
  let value = m_pick_visual_media_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#Builder()>
pub fn PickVisualMediaRequest_Builder::new() -> PickVisualMediaRequest_Builder {
  let made = m_pick_visual_media_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pick_visual_media_request_builder__set_accent_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setAccentColor",
  b"(J)Landroidx/activity/result/PickVisualMediaRequest$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setAccentColor(long)>
pub fn PickVisualMediaRequest_Builder::set_accent_color(
  self : PickVisualMediaRequest_Builder,
  accent_color : Int64,
) -> PickVisualMediaRequest_Builder {
  let value = m_pick_visual_media_request_builder__set_accent_color.invoke_obj_i64(
    self.0,
    accent_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__set_default_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setDefaultTab", b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;)Landroidx/activity/result/PickVisualMediaRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setDefaultTab(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.DefaultTab)>
pub fn[
  T : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_DefaultTab,
] PickVisualMediaRequest_Builder::set_default_tab(
  self : PickVisualMediaRequest_Builder,
  default_tab : T,
) -> PickVisualMediaRequest_Builder {
  let value = m_pick_visual_media_request_builder__set_default_tab.invoke_obj_obj(
    self.0,
    default_tab
    .as_activity_result_contracts_pick_visual_media_default_tab()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__set_max_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setMaxItems", b"(I)Landroidx/activity/result/PickVisualMediaRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setMaxItems(int)>
pub fn PickVisualMediaRequest_Builder::set_max_items(
  self : PickVisualMediaRequest_Builder,
  max_items : Int32,
) -> PickVisualMediaRequest_Builder {
  let value = m_pick_visual_media_request_builder__set_max_items.invoke_obj_i32(
    self.0,
    max_items,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__set_media_capabilities_for_transcoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setMediaCapabilitiesForTranscoding",
  b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities;)Landroidx/activity/result/PickVisualMediaRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setMediaCapabilitiesForTranscoding(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.MediaCapabilities)>
pub fn[
  T : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_MediaCapabilities,
] PickVisualMediaRequest_Builder::set_media_capabilities_for_transcoding(
  self : PickVisualMediaRequest_Builder,
  media_capabilities : T?,
) -> PickVisualMediaRequest_Builder {
  let held0 = match media_capabilities {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_activity_result_contracts_pick_visual_media_media_capabilities()
      .as_jobject()
  }
  let value = m_pick_visual_media_request_builder__set_media_capabilities_for_transcoding.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__set_media_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setMediaType", b"(Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;)Landroidx/activity/result/PickVisualMediaRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setMediaType(androidx.activity.result.contract.ActivityResultContracts.PickVisualMedia.VisualMediaType)>
pub fn[
  T : @AndroidxActivityResultContract.IsActivityResultContracts_PickVisualMedia_VisualMediaType,
] PickVisualMediaRequest_Builder::set_media_type(
  self : PickVisualMediaRequest_Builder,
  media_type : T,
) -> PickVisualMediaRequest_Builder {
  let value = m_pick_visual_media_request_builder__set_media_type.invoke_obj_obj(
    self.0,
    media_type
    .as_activity_result_contracts_pick_visual_media_visual_media_type()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
let m_pick_visual_media_request_builder__set_ordered_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest$Builder", b"setOrderedSelection",
  b"(Z)Landroidx/activity/result/PickVisualMediaRequest$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest.Builder#setOrderedSelection(boolean)>
pub fn PickVisualMediaRequest_Builder::set_ordered_selection(
  self : PickVisualMediaRequest_Builder,
  is_ordered_selection : Bool,
) -> PickVisualMediaRequest_Builder {
  let args = m_pick_visual_media_request_builder__set_ordered_selection.borrow_args(
    1,
  )
  args.set_bool(0, is_ordered_selection)
  let value = m_pick_visual_media_request_builder__set_ordered_selection.invoke_obj(
    self.0,
    args,
  )
  m_pick_visual_media_request_builder__set_ordered_selection.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PickVisualMediaRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PickVisualMediaRequest_Builder::cast(
  obj : T,
) -> PickVisualMediaRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
