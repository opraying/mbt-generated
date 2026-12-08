///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/MultiWindowModeChangedInfo>
/// java: androidx.core.app.MultiWindowModeChangedInfo
pub struct MultiWindowModeChangedInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiWindowModeChangedInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiWindowModeChangedInfo with fn from_jobject(
  obj,
) {
  MultiWindowModeChangedInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiWindowModeChangedInfo with fn static_class_name() {
  Some(b"androidx/core/app/MultiWindowModeChangedInfo")
}

///|
pub impl Eq for MultiWindowModeChangedInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiWindowModeChangedInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiWindowModeChangedInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiWindowModeChangedInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiWindowModeChangedInfo with Eq::{equal, not_equal}

///|
pub extend MultiWindowModeChangedInfo with Hash::{hash_combine, hash}

///|
pub extend MultiWindowModeChangedInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiWindowModeChangedInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MultiWindowModeChangedInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiWindowModeChangedInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiWindowModeChangedInfo {
  fn as_multi_window_mode_changed_info(Self) -> MultiWindowModeChangedInfo
}

///|
pub impl IsMultiWindowModeChangedInfo for MultiWindowModeChangedInfo with fn as_multi_window_mode_changed_info(
  self,
) {
  self
}

///|
pub extend MultiWindowModeChangedInfo with IsMultiWindowModeChangedInfo::{
  as_multi_window_mode_changed_info,
}

///|
pub impl @JavaLang.IsObject for MultiWindowModeChangedInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiWindowModeChangedInfo with @JavaLang.IsObject::{as_object}

///|
let m_multi_window_mode_changed_info__is_in_multi_window_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/MultiWindowModeChangedInfo", b"isInMultiWindowMode", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/MultiWindowModeChangedInfo#isInMultiWindowMode()>
pub fn MultiWindowModeChangedInfo::is_in_multi_window_mode(
  self : MultiWindowModeChangedInfo,
) -> Bool {
  let value = m_multi_window_mode_changed_info__is_in_multi_window_mode.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_multi_window_mode_changed_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/MultiWindowModeChangedInfo", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/MultiWindowModeChangedInfo#MultiWindowModeChangedInfo(boolean)>
pub fn MultiWindowModeChangedInfo::new(
  is_in_multi_window_mode : Bool,
) -> MultiWindowModeChangedInfo {
  let args = m_multi_window_mode_changed_info__new.borrow_args(1)
  args.set_bool(0, is_in_multi_window_mode)
  let made = m_multi_window_mode_changed_info__new.invoke_new(args)
  m_multi_window_mode_changed_info__new.release_args()
  match made {
    Some(obj) => MultiWindowModeChangedInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiWindowModeChangedInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_multi_window_mode_changed_info__new_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/MultiWindowModeChangedInfo", b"getNewConfig", b"()Landroid/content/res/Configuration;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/MultiWindowModeChangedInfo#getNewConfig()>
pub fn MultiWindowModeChangedInfo::new_config(
  self : MultiWindowModeChangedInfo,
) -> @AndroidContentRes.Configuration {
  let value = m_multi_window_mode_changed_info__new_config.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Configuration::from_jobject(obj)
  }
}

///|
let m_multi_window_mode_changed_info__new_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/MultiWindowModeChangedInfo", b"<init>", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/MultiWindowModeChangedInfo#MultiWindowModeChangedInfo(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] MultiWindowModeChangedInfo::new_configuration(
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> MultiWindowModeChangedInfo {
  let args = m_multi_window_mode_changed_info__new_configuration.borrow_args(2)
  args.set_bool(0, is_in_multi_window_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  let made = m_multi_window_mode_changed_info__new_configuration.invoke_new(
    args,
  )
  m_multi_window_mode_changed_info__new_configuration.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MultiWindowModeChangedInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiWindowModeChangedInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiWindowModeChangedInfo::cast(
  obj : T,
) -> MultiWindowModeChangedInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
