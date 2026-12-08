///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.UserStyle>
/// java: androidx.wear.watchface.RenderParameters$HighlightedElement$UserStyle
pub struct RenderParameters_HighlightedElement_UserStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_UserStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_UserStyle with fn from_jobject(
  obj,
) {
  RenderParameters_HighlightedElement_UserStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters_HighlightedElement_UserStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderParameters$HighlightedElement$UserStyle")
}

///|
pub impl Eq for RenderParameters_HighlightedElement_UserStyle with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters_HighlightedElement_UserStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters_HighlightedElement_UserStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with Eq::{
  equal,
  not_equal,
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RenderParameters_HighlightedElement_UserStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RenderParameters_HighlightedElement_UserStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRenderParameters_HighlightedElement_UserStyle {
  fn as_render_parameters_highlighted_element_user_style(Self) -> RenderParameters_HighlightedElement_UserStyle
}

///|
pub impl IsRenderParameters_HighlightedElement_UserStyle for RenderParameters_HighlightedElement_UserStyle with fn as_render_parameters_highlighted_element_user_style(
  self,
) {
  self
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with IsRenderParameters_HighlightedElement_UserStyle::{
  as_render_parameters_highlighted_element_user_style,
}

///|
pub impl IsRenderParameters_HighlightedElement for RenderParameters_HighlightedElement_UserStyle with fn as_render_parameters_highlighted_element(
  self,
) {
  RenderParameters_HighlightedElement::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with IsRenderParameters_HighlightedElement::{
  as_render_parameters_highlighted_element,
}

///|
pub impl @JavaLang.IsObject for RenderParameters_HighlightedElement_UserStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters_HighlightedElement_UserStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_render_parameters_highlighted_element_user_style__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$UserStyle", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.UserStyle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RenderParameters_HighlightedElement_UserStyle::equals(
  self : RenderParameters_HighlightedElement_UserStyle,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_render_parameters_highlighted_element_user_style__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_render_parameters_highlighted_element_user_style__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$UserStyle", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.UserStyle#hashCode()>
pub fn RenderParameters_HighlightedElement_UserStyle::hash_code(
  self : RenderParameters_HighlightedElement_UserStyle,
) -> Int32 {
  let value = m_render_parameters_highlighted_element_user_style__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_render_parameters_highlighted_element_user_style__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$UserStyle", b"getId",
  b"()Landroidx/wear/watchface/style/UserStyleSetting$Id;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.UserStyle#getId()>
pub fn RenderParameters_HighlightedElement_UserStyle::id(
  self : RenderParameters_HighlightedElement_UserStyle,
) -> @AndroidxWearWatchfaceStyle.UserStyleSetting_Id {
  let value = m_render_parameters_highlighted_element_user_style__id.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleSetting_Id::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyle.UserStyleSetting_Id::from_jobject(obj)
  }
}

///|
let m_render_parameters_highlighted_element_user_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters$HighlightedElement$UserStyle", b"<init>",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters.HighlightedElement.UserStyle#UserStyle(androidx.wear.watchface.style.UserStyleSetting.Id)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsUserStyleSetting_Id] RenderParameters_HighlightedElement_UserStyle::new(
  id : T,
) -> RenderParameters_HighlightedElement_UserStyle {
  let made = m_render_parameters_highlighted_element_user_style__new.invoke_new_obj(
    id.as_user_style_setting_id().as_jobject(),
  )
  match made {
    Some(obj) =>
      RenderParameters_HighlightedElement_UserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters_HighlightedElement_UserStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters_HighlightedElement_UserStyle::cast(
  obj : T,
) -> RenderParameters_HighlightedElement_UserStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
