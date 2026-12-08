///|
/// Represents the data passed by a browser when a custom content action is triggered from a Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData>
/// java: androidx.browser.customtabs.ContentActionSelectedData
pub struct ContentActionSelectedData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentActionSelectedData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentActionSelectedData with fn from_jobject(
  obj,
) {
  ContentActionSelectedData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentActionSelectedData with fn static_class_name() {
  Some(b"androidx/browser/customtabs/ContentActionSelectedData")
}

///|
pub impl Eq for ContentActionSelectedData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentActionSelectedData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentActionSelectedData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentActionSelectedData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentActionSelectedData with Eq::{equal, not_equal}

///|
pub extend ContentActionSelectedData with Hash::{hash_combine, hash}

///|
pub extend ContentActionSelectedData with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentActionSelectedData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentActionSelectedData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentActionSelectedData with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentActionSelectedData {
  fn as_content_action_selected_data(Self) -> ContentActionSelectedData
}

///|
pub impl IsContentActionSelectedData for ContentActionSelectedData with fn as_content_action_selected_data(
  self,
) {
  self
}

///|
pub extend ContentActionSelectedData with IsContentActionSelectedData::{
  as_content_action_selected_data,
}

///|
pub impl @JavaLang.IsObject for ContentActionSelectedData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentActionSelectedData with @JavaLang.IsObject::{as_object}

///|
let m_content_action_selected_data__clicked_content_target_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getClickedContentTargetType",
  b"()I", false,
)

///|
/// Gets the specific type of content that was interacted with (e.g., via long-press) to trigger the custom content action.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getClickedContentTargetType()>
pub fn ContentActionSelectedData::clicked_content_target_type(
  self : ContentActionSelectedData,
) -> Int32 {
  let value = m_content_action_selected_data__clicked_content_target_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_content_action_selected_data__from_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"fromIntent", b"(Landroid/content/Intent;)Landroidx/browser/customtabs/ContentActionSelectedData;",
  true,
)

///|
/// Creates a `ContentActionSelectedData` instance from the given `Intent`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#fromIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ContentActionSelectedData::from_intent(
  intent : T?,
) -> ContentActionSelectedData? {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_content_action_selected_data__from_intent.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(ContentActionSelectedData::from_jobject(obj))
  }
}

///|
let m_content_action_selected_data__image_alt_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getImageAltText", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the alt text of the clicked element (e.g., an image or link), if available.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getImageAltText()>
pub fn ContentActionSelectedData::image_alt_text(
  self : ContentActionSelectedData,
) -> String? {
  let value = m_content_action_selected_data__image_alt_text.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_content_action_selected_data__image_data_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getImageDataUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Gets a `Uri` pointing to the data of the clicked image, if the interacted element was an image and the browser supports providing this information.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getImageDataUri()>
pub fn ContentActionSelectedData::image_data_uri(
  self : ContentActionSelectedData,
) -> @AndroidNet.Uri? {
  let value = m_content_action_selected_data__image_data_uri.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_action_selected_data__image_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getImageUrl", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the URL of the clicked image, if the interacted element was an image and the browser supports providing this information.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getImageUrl()>
pub fn ContentActionSelectedData::image_url(
  self : ContentActionSelectedData,
) -> String? {
  let value = m_content_action_selected_data__image_url.invoke_string_0(self.0)
  value
}

///|
let m_content_action_selected_data__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Returns the underlying `Intent` object that this data was parsed from.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getIntent()>
pub fn ContentActionSelectedData::intent(
  self : ContentActionSelectedData,
) -> @AndroidContent.Intent {
  let value = m_content_action_selected_data__intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_content_action_selected_data__link_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getLinkText", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the visible text content of the clicked link, if the interacted element was a link and the browser provides this information.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getLinkText()>
pub fn ContentActionSelectedData::link_text(
  self : ContentActionSelectedData,
) -> String? {
  let value = m_content_action_selected_data__link_text.invoke_string_0(self.0)
  value
}

///|
let m_content_action_selected_data__link_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getLinkUrl", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the URL of the clicked link, if the interacted element was a link (i.e., `#getClickedContentTargetType()` returns `CustomTabsIntent#CONTENT_TARGET_TYPE_LINK`) and the browser supports providing
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getLinkUrl()>
pub fn ContentActionSelectedData::link_url(
  self : ContentActionSelectedData,
) -> String? {
  let value = m_content_action_selected_data__link_url.invoke_string_0(self.0)
  value
}

///|
let m_content_action_selected_data__page_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getPageUrl", b"()Landroid/net/Uri;",
  false,
)

///|
/// Gets the URL of the current web page in the Custom Tab when the action was triggered.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getPageUrl()>
pub fn ContentActionSelectedData::page_url(
  self : ContentActionSelectedData,
) -> @AndroidNet.Uri? {
  let value = m_content_action_selected_data__page_url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_action_selected_data__triggered_action_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/ContentActionSelectedData", b"getTriggeredActionId",
  b"()I", false,
)

///|
/// Gets the ID of the specific `CustomContentAction` that was triggered by the user.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ContentActionSelectedData#getTriggeredActionId()>
pub fn ContentActionSelectedData::triggered_action_id(
  self : ContentActionSelectedData,
) -> Int32 {
  let value = m_content_action_selected_data__triggered_action_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentActionSelectedData::cast(
  obj : T,
) -> ContentActionSelectedData? {
  @JniRuntime.cast(obj.as_jobject())
}
