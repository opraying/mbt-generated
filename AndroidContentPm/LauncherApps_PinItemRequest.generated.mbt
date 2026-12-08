///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest>
/// java: android.content.pm.LauncherApps$PinItemRequest
pub struct LauncherApps_PinItemRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherApps_PinItemRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_PinItemRequest with fn from_jobject(
  obj,
) {
  LauncherApps_PinItemRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_PinItemRequest with fn static_class_name() {
  Some(b"android/content/pm/LauncherApps$PinItemRequest")
}

///|
pub impl Eq for LauncherApps_PinItemRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherApps_PinItemRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherApps_PinItemRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherApps_PinItemRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherApps_PinItemRequest with Eq::{equal, not_equal}

///|
pub extend LauncherApps_PinItemRequest with Hash::{hash_combine, hash}

///|
pub extend LauncherApps_PinItemRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherApps_PinItemRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherApps_PinItemRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherApps_PinItemRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherApps_PinItemRequest {
  fn as_launcher_apps_pin_item_request(Self) -> LauncherApps_PinItemRequest
}

///|
pub impl IsLauncherApps_PinItemRequest for LauncherApps_PinItemRequest with fn as_launcher_apps_pin_item_request(
  self,
) {
  self
}

///|
pub extend LauncherApps_PinItemRequest with IsLauncherApps_PinItemRequest::{
  as_launcher_apps_pin_item_request,
}

///|
pub impl @AndroidOs.IsParcelable for LauncherApps_PinItemRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LauncherApps_PinItemRequest with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for LauncherApps_PinItemRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherApps_PinItemRequest with @JavaLang.IsObject::{as_object}

///|
let f_launcher_apps_pin_item_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/LauncherApps$PinItemRequest;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#CREATOR>
pub fn LauncherApps_PinItemRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_launcher_apps_pin_item_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#REQUEST_TYPE_APPWIDGET>
pub const LauncherApps_PinItemRequest_REQUEST_TYPE_APPWIDGET : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#REQUEST_TYPE_SHORTCUT>
pub const LauncherApps_PinItemRequest_REQUEST_TYPE_SHORTCUT : Int32 = 1

///|
let m_launcher_apps_pin_item_request__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"accept", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#accept()>
pub fn LauncherApps_PinItemRequest::accept(
  self : LauncherApps_PinItemRequest,
) -> Bool {
  let value = m_launcher_apps_pin_item_request__accept.invoke_bool_0(self.0)
  value
}

///|
let m_launcher_apps_pin_item_request__accept_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"accept", b"(Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#accept(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LauncherApps_PinItemRequest::accept_bundle(
  self : LauncherApps_PinItemRequest,
  options : T?,
) -> Bool {
  let held0 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_launcher_apps_pin_item_request__accept_bundle.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_launcher_apps_pin_item_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#describeContents()>
pub fn LauncherApps_PinItemRequest::describe_contents(
  self : LauncherApps_PinItemRequest,
) -> Int32 {
  let value = m_launcher_apps_pin_item_request__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_launcher_apps_pin_item_request__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#getExtras()>
pub fn LauncherApps_PinItemRequest::extras(
  self : LauncherApps_PinItemRequest,
) -> @AndroidOs.Bundle? {
  let value = m_launcher_apps_pin_item_request__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_launcher_apps_pin_item_request__get_app_widget_provider_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"getAppWidgetProviderInfo",
  b"(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#getAppWidgetProviderInfo(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LauncherApps_PinItemRequest::get_app_widget_provider_info(
  self : LauncherApps_PinItemRequest,
  context : T,
) -> @AndroidAppwidget.AppWidgetProviderInfo? {
  let value = m_launcher_apps_pin_item_request__get_app_widget_provider_info.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidAppwidget.AppWidgetProviderInfo::from_jobject(obj))
  }
}

///|
let m_launcher_apps_pin_item_request__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"isValid", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#isValid()>
pub fn LauncherApps_PinItemRequest::is_valid(
  self : LauncherApps_PinItemRequest,
) -> Bool {
  let value = m_launcher_apps_pin_item_request__is_valid.invoke_bool_0(self.0)
  value
}

///|
let m_launcher_apps_pin_item_request__request_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"getRequestType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#getRequestType()>
pub fn LauncherApps_PinItemRequest::request_type(
  self : LauncherApps_PinItemRequest,
) -> Int32 {
  let value = m_launcher_apps_pin_item_request__request_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_launcher_apps_pin_item_request__shortcut_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"getShortcutInfo", b"()Landroid/content/pm/ShortcutInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#getShortcutInfo()>
pub fn LauncherApps_PinItemRequest::shortcut_info(
  self : LauncherApps_PinItemRequest,
) -> ShortcutInfo? {
  let value = m_launcher_apps_pin_item_request__shortcut_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ShortcutInfo::from_jobject(obj))
  }
}

///|
let m_launcher_apps_pin_item_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$PinItemRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.PinItemRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LauncherApps_PinItemRequest::write_to_parcel(
  self : LauncherApps_PinItemRequest,
  dest : T,
  flags : Int32,
) -> Unit {
  m_launcher_apps_pin_item_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherApps_PinItemRequest::cast(
  obj : T,
) -> LauncherApps_PinItemRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
