///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo>
/// java: android.content.pm.ArchivedActivityInfo
pub struct ArchivedActivityInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArchivedActivityInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArchivedActivityInfo with fn from_jobject(
  obj,
) {
  ArchivedActivityInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArchivedActivityInfo with fn static_class_name() {
  Some(b"android/content/pm/ArchivedActivityInfo")
}

///|
pub impl Eq for ArchivedActivityInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArchivedActivityInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArchivedActivityInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArchivedActivityInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArchivedActivityInfo with Eq::{equal, not_equal}

///|
pub extend ArchivedActivityInfo with Hash::{hash_combine, hash}

///|
pub extend ArchivedActivityInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ArchivedActivityInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArchivedActivityInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArchivedActivityInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsArchivedActivityInfo {
  fn as_archived_activity_info(Self) -> ArchivedActivityInfo
}

///|
pub impl IsArchivedActivityInfo for ArchivedActivityInfo with fn as_archived_activity_info(
  self,
) {
  self
}

///|
pub extend ArchivedActivityInfo with IsArchivedActivityInfo::{
  as_archived_activity_info,
}

///|
pub impl @JavaLang.IsObject for ArchivedActivityInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArchivedActivityInfo with @JavaLang.IsObject::{as_object}

///|
let m_archived_activity_info__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#getComponentName()>
pub fn ArchivedActivityInfo::component_name(
  self : ArchivedActivityInfo,
) -> @AndroidContent.ComponentName raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__component_name.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ComponentName::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::component_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#getIcon()>
pub fn ArchivedActivityInfo::icon(
  self : ArchivedActivityInfo,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn ArchivedActivityInfo::icon_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#getLabel()>
pub fn ArchivedActivityInfo::label(
  self : ArchivedActivityInfo,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__label.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::label_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__monochrome_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"getMonochromeIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#getMonochromeIcon()>
pub fn ArchivedActivityInfo::monochrome_icon(
  self : ArchivedActivityInfo,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__monochrome_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn ArchivedActivityInfo::monochrome_icon_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"<init>", b"(Ljava/lang/CharSequence;Landroid/content/ComponentName;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#ArchivedActivityInfo(java.lang.CharSequence,%20android.content.ComponentName)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidContent.IsComponentName] ArchivedActivityInfo::new(
  label : T0,
  component_name : T1,
) -> ArchivedActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_activity_info__new.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = component_name.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let made = m_archived_activity_info__new.invoke_new(args)
  m_archived_activity_info__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ArchivedActivityInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArchivedActivityInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ArchivedActivityInfo::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__set_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"setComponentName", b"(Landroid/content/ComponentName;)Landroid/content/pm/ArchivedActivityInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#setComponentName(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ArchivedActivityInfo::set_component_name(
  self : ArchivedActivityInfo,
  value : T,
) -> ArchivedActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__set_component_name.invoke_obj_obj(
    self.0,
    value.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedActivityInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::set_component_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroid/content/pm/ArchivedActivityInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ArchivedActivityInfo::set_icon(
  self : ArchivedActivityInfo,
  value : T,
) -> ArchivedActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__set_icon.invoke_obj_obj(
    self.0,
    value.as_drawable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedActivityInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::set_icon_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__set_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"setLabel", b"(Ljava/lang/CharSequence;)Landroid/content/pm/ArchivedActivityInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#setLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ArchivedActivityInfo::set_label(
  self : ArchivedActivityInfo,
  value : T,
) -> ArchivedActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__set_label.invoke_obj_obj(
    self.0,
    value.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedActivityInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::set_label_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_activity_info__set_monochrome_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedActivityInfo", b"setMonochromeIcon", b"(Landroid/graphics/drawable/Drawable;)Landroid/content/pm/ArchivedActivityInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedActivityInfo#setMonochromeIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ArchivedActivityInfo::set_monochrome_icon(
  self : ArchivedActivityInfo,
  value : T,
) -> ArchivedActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_activity_info__set_monochrome_icon.invoke_obj_obj(
    self.0,
    value.as_drawable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedActivityInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedActivityInfo::set_monochrome_icon_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ArchivedActivityInfo::cast(
  obj : T,
) -> ArchivedActivityInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
