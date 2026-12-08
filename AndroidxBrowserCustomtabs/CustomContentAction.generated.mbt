///|
/// Represents a custom action that can be invoked on specific content types (image or link) within a Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction>
/// java: androidx.browser.customtabs.CustomContentAction
pub struct CustomContentAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomContentAction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomContentAction with fn from_jobject(
  obj,
) {
  CustomContentAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomContentAction with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomContentAction")
}

///|
pub impl Eq for CustomContentAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomContentAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomContentAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomContentAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomContentAction with Eq::{equal, not_equal}

///|
pub extend CustomContentAction with Hash::{hash_combine, hash}

///|
pub extend CustomContentAction with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomContentAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomContentAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomContentAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomContentAction {
  fn as_custom_content_action(Self) -> CustomContentAction
}

///|
pub impl IsCustomContentAction for CustomContentAction with fn as_custom_content_action(
  self,
) {
  self
}

///|
pub extend CustomContentAction with IsCustomContentAction::{
  as_custom_content_action,
}

///|
pub impl @JavaLang.IsObject for CustomContentAction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomContentAction with @JavaLang.IsObject::{as_object}

///|
let m_custom_content_action__from_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction", b"fromBundle", b"(Landroid/os/Bundle;)Landroidx/browser/customtabs/CustomContentAction;",
  true,
)

///|
/// Creates a `CustomContentAction` from a `Bundle`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction#fromBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomContentAction::from_bundle(
  bundle : T,
) -> CustomContentAction {
  let value = m_custom_content_action__from_bundle.invoke_static_obj_obj(
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomContentAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomContentAction::from_jobject(obj)
  }
}

///|
let m_custom_content_action__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction#getId()>
pub fn CustomContentAction::id(self : CustomContentAction) -> Int32 {
  let value = m_custom_content_action__id.invoke_i32_0(self.0)
  value
}

///|
let m_custom_content_action__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction", b"getLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction#getLabel()>
pub fn CustomContentAction::label(self : CustomContentAction) -> String {
  let value = m_custom_content_action__label.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_custom_content_action__pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction", b"getPendingIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction#getPendingIntent()>
pub fn CustomContentAction::pending_intent(
  self : CustomContentAction,
) -> @AndroidApp.PendingIntent {
  let value = m_custom_content_action__pending_intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_custom_content_action__target_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction", b"getTargetType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction#getTargetType()>
pub fn CustomContentAction::target_type(self : CustomContentAction) -> Int32 {
  let value = m_custom_content_action__target_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomContentAction::cast(
  obj : T,
) -> CustomContentAction? {
  @JniRuntime.cast(obj.as_jobject())
}
