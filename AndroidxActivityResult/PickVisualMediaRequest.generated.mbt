///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest>
/// java: androidx.activity.result.PickVisualMediaRequest
pub struct PickVisualMediaRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest with fn from_jobject(
  obj,
) {
  PickVisualMediaRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for PickVisualMediaRequest with fn static_class_name() {
  Some(b"androidx/activity/result/PickVisualMediaRequest")
}

///|
pub impl Eq for PickVisualMediaRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PickVisualMediaRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PickVisualMediaRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PickVisualMediaRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PickVisualMediaRequest with Eq::{equal, not_equal}

///|
pub extend PickVisualMediaRequest with Hash::{hash_combine, hash}

///|
pub extend PickVisualMediaRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for PickVisualMediaRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PickVisualMediaRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PickVisualMediaRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsPickVisualMediaRequest {
  fn as_pick_visual_media_request(Self) -> PickVisualMediaRequest
}

///|
pub impl IsPickVisualMediaRequest for PickVisualMediaRequest with fn as_pick_visual_media_request(
  self,
) {
  self
}

///|
pub extend PickVisualMediaRequest with IsPickVisualMediaRequest::{
  as_pick_visual_media_request,
}

///|
pub impl @JavaLang.IsObject for PickVisualMediaRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PickVisualMediaRequest with @JavaLang.IsObject::{as_object}

///|
let m_pick_visual_media_request__accent_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"getAccentColor", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#getAccentColor()>
pub fn PickVisualMediaRequest::accent_color(
  self : PickVisualMediaRequest,
) -> Int64 {
  let value = m_pick_visual_media_request__accent_color.invoke_i64_0(self.0)
  value
}

///|
let m_pick_visual_media_request__default_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"getDefaultTab", b"()Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#getDefaultTab()>
pub fn PickVisualMediaRequest::default_tab(
  self : PickVisualMediaRequest,
) -> @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_DefaultTab {
  let value = m_pick_visual_media_request__default_tab.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_DefaultTab::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_DefaultTab::from_jobject(
        obj,
      )
  }
}

///|
let m_pick_visual_media_request__is_custom_accent_color_applied : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"isCustomAccentColorApplied",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#isCustomAccentColorApplied()>
pub fn PickVisualMediaRequest::is_custom_accent_color_applied(
  self : PickVisualMediaRequest,
) -> Bool {
  let value = m_pick_visual_media_request__is_custom_accent_color_applied.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_pick_visual_media_request__is_ordered_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"isOrderedSelection", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#isOrderedSelection()>
pub fn PickVisualMediaRequest::is_ordered_selection(
  self : PickVisualMediaRequest,
) -> Bool {
  let value = m_pick_visual_media_request__is_ordered_selection.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_pick_visual_media_request__max_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"getMaxItems", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#getMaxItems()>
pub fn PickVisualMediaRequest::max_items(
  self : PickVisualMediaRequest,
) -> Int32 {
  let value = m_pick_visual_media_request__max_items.invoke_i32_0(self.0)
  value
}

///|
let m_pick_visual_media_request__media_capabilities_for_transcoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"getMediaCapabilitiesForTranscoding",
  b"()Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$MediaCapabilities;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#getMediaCapabilitiesForTranscoding()>
pub fn PickVisualMediaRequest::media_capabilities_for_transcoding(
  self : PickVisualMediaRequest,
) -> @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_MediaCapabilities? {
  let value = m_pick_visual_media_request__media_capabilities_for_transcoding.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_MediaCapabilities::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_pick_visual_media_request__media_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"getMediaType", b"()Landroidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#getMediaType()>
pub fn PickVisualMediaRequest::media_type(
  self : PickVisualMediaRequest,
) -> @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_VisualMediaType {
  let value = m_pick_visual_media_request__media_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_VisualMediaType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxActivityResultContract.ActivityResultContracts_PickVisualMedia_VisualMediaType::from_jobject(
        obj,
      )
  }
}

///|
let m_pick_visual_media_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/PickVisualMediaRequest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/PickVisualMediaRequest#PickVisualMediaRequest()>
pub fn PickVisualMediaRequest::new() -> PickVisualMediaRequest {
  let made = m_pick_visual_media_request__new.invoke_new_0()
  match made {
    Some(obj) => PickVisualMediaRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PickVisualMediaRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PickVisualMediaRequest::cast(
  obj : T,
) -> PickVisualMediaRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
