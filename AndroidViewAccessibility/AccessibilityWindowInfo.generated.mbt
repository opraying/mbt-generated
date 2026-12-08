///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo>
/// java: android.view.accessibility.AccessibilityWindowInfo
pub struct AccessibilityWindowInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityWindowInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityWindowInfo with fn from_jobject(
  obj,
) {
  AccessibilityWindowInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityWindowInfo with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityWindowInfo")
}

///|
pub impl Eq for AccessibilityWindowInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityWindowInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityWindowInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityWindowInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityWindowInfo with Eq::{equal, not_equal}

///|
pub extend AccessibilityWindowInfo with Hash::{hash_combine, hash}

///|
pub extend AccessibilityWindowInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityWindowInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityWindowInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityWindowInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityWindowInfo {
  fn as_accessibility_window_info(Self) -> AccessibilityWindowInfo
}

///|
pub impl IsAccessibilityWindowInfo for AccessibilityWindowInfo with fn as_accessibility_window_info(
  self,
) {
  self
}

///|
pub extend AccessibilityWindowInfo with IsAccessibilityWindowInfo::{
  as_accessibility_window_info,
}

///|
pub impl @AndroidOs.IsParcelable for AccessibilityWindowInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AccessibilityWindowInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AccessibilityWindowInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityWindowInfo with @JavaLang.IsObject::{as_object}

///|
let f_accessibility_window_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/accessibility/AccessibilityWindowInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#CREATOR>
pub fn AccessibilityWindowInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_accessibility_window_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_ACCESSIBILITY_OVERLAY>
pub const AccessibilityWindowInfo_TYPE_ACCESSIBILITY_OVERLAY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_APPLICATION>
pub const AccessibilityWindowInfo_TYPE_APPLICATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_INPUT_METHOD>
pub const AccessibilityWindowInfo_TYPE_INPUT_METHOD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_MAGNIFICATION_OVERLAY>
pub const AccessibilityWindowInfo_TYPE_MAGNIFICATION_OVERLAY : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_SPLIT_SCREEN_DIVIDER>
pub const AccessibilityWindowInfo_TYPE_SPLIT_SCREEN_DIVIDER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#TYPE_SYSTEM>
pub const AccessibilityWindowInfo_TYPE_SYSTEM : Int32 = 3

///|
let m_accessibility_window_info__anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getAnchor", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getAnchor()>
pub fn AccessibilityWindowInfo::anchor(
  self : AccessibilityWindowInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_window_info__anchor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getChildCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getChildCount()>
pub fn AccessibilityWindowInfo::child_count(
  self : AccessibilityWindowInfo,
) -> Int32 {
  let value = m_accessibility_window_info__child_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_window_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#describeContents()>
pub fn AccessibilityWindowInfo::describe_contents(
  self : AccessibilityWindowInfo,
) -> Int32 {
  let value = m_accessibility_window_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_window_info__display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getDisplayId", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getDisplayId()>
pub fn AccessibilityWindowInfo::display_id(
  self : AccessibilityWindowInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_window_info__display_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AccessibilityWindowInfo::display_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_window_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AccessibilityWindowInfo::equals(
  self : AccessibilityWindowInfo,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_accessibility_window_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_accessibility_window_info__get_bounds_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getBoundsInScreen", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getBoundsInScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AccessibilityWindowInfo::get_bounds_in_screen(
  self : AccessibilityWindowInfo,
  out_bounds : T,
) -> Unit {
  m_accessibility_window_info__get_bounds_in_screen.invoke_void_obj(
    self.0,
    out_bounds.as_rect().as_jobject(),
  )
}

///|
let m_accessibility_window_info__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getChild", b"(I)Landroid/view/accessibility/AccessibilityWindowInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getChild(int)>
pub fn AccessibilityWindowInfo::get_child(
  self : AccessibilityWindowInfo,
  index : Int32,
) -> AccessibilityWindowInfo? {
  let value = m_accessibility_window_info__get_child.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityWindowInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__get_region_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getRegionInScreen", b"(Landroid/graphics/Region;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getRegionInScreen(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] AccessibilityWindowInfo::get_region_in_screen(
  self : AccessibilityWindowInfo,
  out_region : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_accessibility_window_info__get_region_in_screen.invoke_void_obj(
    self.0,
    out_region.as_region().as_jobject(),
  )
}

///|
pub fn AccessibilityWindowInfo::get_region_in_screen_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_window_info__get_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getRoot", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getRoot(int)>
pub fn AccessibilityWindowInfo::get_root(
  self : AccessibilityWindowInfo,
  prefetching_strategy : Int32,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_window_info__get_root.invoke_obj_i32(
    self.0,
    prefetching_strategy,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
pub fn AccessibilityWindowInfo::get_root_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_window_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getType()>
pub fn AccessibilityWindowInfo::get_type(
  self : AccessibilityWindowInfo,
) -> Int32 {
  let value = m_accessibility_window_info__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_window_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#hashCode()>
pub fn AccessibilityWindowInfo::hash_code(
  self : AccessibilityWindowInfo,
) -> Int32 {
  let value = m_accessibility_window_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_window_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getId()>
pub fn AccessibilityWindowInfo::id(self : AccessibilityWindowInfo) -> Int32 {
  let value = m_accessibility_window_info__id.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_window_info__is_accessibility_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"isAccessibilityFocused",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#isAccessibilityFocused()>
pub fn AccessibilityWindowInfo::is_accessibility_focused(
  self : AccessibilityWindowInfo,
) -> Bool {
  let value = m_accessibility_window_info__is_accessibility_focused.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_window_info__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"isActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#isActive()>
pub fn AccessibilityWindowInfo::is_active(
  self : AccessibilityWindowInfo,
) -> Bool {
  let value = m_accessibility_window_info__is_active.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_window_info__is_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"isFocused", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#isFocused()>
pub fn AccessibilityWindowInfo::is_focused(
  self : AccessibilityWindowInfo,
) -> Bool {
  let value = m_accessibility_window_info__is_focused.invoke_bool_0(self.0)
  value
}

///|
let m_accessibility_window_info__is_in_picture_in_picture_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"isInPictureInPictureMode",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#isInPictureInPictureMode()>
pub fn AccessibilityWindowInfo::is_in_picture_in_picture_mode(
  self : AccessibilityWindowInfo,
) -> Bool {
  let value = m_accessibility_window_info__is_in_picture_in_picture_mode.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_accessibility_window_info__layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getLayer", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getLayer()>
pub fn AccessibilityWindowInfo::layer(self : AccessibilityWindowInfo) -> Int32 {
  let value = m_accessibility_window_info__layer.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_window_info__locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getLocales()>
pub fn AccessibilityWindowInfo::locales(
  self : AccessibilityWindowInfo,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_window_info__locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn AccessibilityWindowInfo::locales_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_window_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#AccessibilityWindowInfo()>
pub fn AccessibilityWindowInfo::new() -> AccessibilityWindowInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_window_info__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityWindowInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityWindowInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityWindowInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_window_info__new_accessibility_window_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"<init>", b"(Landroid/view/accessibility/AccessibilityWindowInfo;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#AccessibilityWindowInfo(android.view.accessibility.AccessibilityWindowInfo)>
pub fn[T : IsAccessibilityWindowInfo] AccessibilityWindowInfo::new_accessibility_window_info(
  info : T,
) -> AccessibilityWindowInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_window_info__new_accessibility_window_info.invoke_new_obj(
    info.as_accessibility_window_info().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityWindowInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityWindowInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityWindowInfo::new_accessibility_window_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_window_info__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"obtain", b"()Landroid/view/accessibility/AccessibilityWindowInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#obtain()>
pub fn AccessibilityWindowInfo::obtain() -> AccessibilityWindowInfo? {
  let value = m_accessibility_window_info__obtain.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(AccessibilityWindowInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__obtain_accessibility_window_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"obtain", b"(Landroid/view/accessibility/AccessibilityWindowInfo;)Landroid/view/accessibility/AccessibilityWindowInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#obtain(android.view.accessibility.AccessibilityWindowInfo)>
pub fn[T : IsAccessibilityWindowInfo] AccessibilityWindowInfo::obtain_accessibility_window_info(
  info : T,
) -> AccessibilityWindowInfo? {
  let value = m_accessibility_window_info__obtain_accessibility_window_info.invoke_static_obj_obj(
    info.as_accessibility_window_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityWindowInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getParent", b"()Landroid/view/accessibility/AccessibilityWindowInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getParent()>
pub fn AccessibilityWindowInfo::parent(
  self : AccessibilityWindowInfo,
) -> AccessibilityWindowInfo? {
  let value = m_accessibility_window_info__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityWindowInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"recycle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#recycle()>
pub fn AccessibilityWindowInfo::recycle(self : AccessibilityWindowInfo) -> Unit {
  m_accessibility_window_info__recycle.invoke_void_0(self.0)
}

///|
let m_accessibility_window_info__root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getRoot", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getRoot()>
pub fn AccessibilityWindowInfo::root(
  self : AccessibilityWindowInfo,
) -> AccessibilityNodeInfo? {
  let value = m_accessibility_window_info__root.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getTitle()>
pub fn AccessibilityWindowInfo::title(
  self : AccessibilityWindowInfo,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_window_info__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_window_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#toString()>
pub fn AccessibilityWindowInfo::to_string_(
  self : AccessibilityWindowInfo,
) -> String? {
  let value = m_accessibility_window_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_accessibility_window_info__transition_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"getTransitionTimeMillis",
  b"()J", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#getTransitionTimeMillis()>
pub fn AccessibilityWindowInfo::transition_time_millis(
  self : AccessibilityWindowInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_window_info__transition_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityWindowInfo::transition_time_millis_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_window_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityWindowInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityWindowInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityWindowInfo::write_to_parcel(
  self : AccessibilityWindowInfo,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_accessibility_window_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityWindowInfo::cast(
  obj : T,
) -> AccessibilityWindowInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
