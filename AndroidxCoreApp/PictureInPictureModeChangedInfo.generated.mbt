///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureModeChangedInfo>
/// java: androidx.core.app.PictureInPictureModeChangedInfo
pub struct PictureInPictureModeChangedInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureModeChangedInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureModeChangedInfo with fn from_jobject(
  obj,
) {
  PictureInPictureModeChangedInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureModeChangedInfo with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureModeChangedInfo")
}

///|
pub impl Eq for PictureInPictureModeChangedInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureModeChangedInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureModeChangedInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureModeChangedInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureModeChangedInfo with Eq::{equal, not_equal}

///|
pub extend PictureInPictureModeChangedInfo with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureModeChangedInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureModeChangedInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureModeChangedInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureModeChangedInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureModeChangedInfo {
  fn as_picture_in_picture_mode_changed_info(Self) -> PictureInPictureModeChangedInfo
}

///|
pub impl IsPictureInPictureModeChangedInfo for PictureInPictureModeChangedInfo with fn as_picture_in_picture_mode_changed_info(
  self,
) {
  self
}

///|
pub extend PictureInPictureModeChangedInfo with IsPictureInPictureModeChangedInfo::{
  as_picture_in_picture_mode_changed_info,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureModeChangedInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureModeChangedInfo with @JavaLang.IsObject::{as_object}

///|
let m_picture_in_picture_mode_changed_info__is_in_picture_in_picture_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureModeChangedInfo", b"isInPictureInPictureMode",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureModeChangedInfo#isInPictureInPictureMode()>
pub fn PictureInPictureModeChangedInfo::is_in_picture_in_picture_mode(
  self : PictureInPictureModeChangedInfo,
) -> Bool {
  let value = m_picture_in_picture_mode_changed_info__is_in_picture_in_picture_mode.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_mode_changed_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureModeChangedInfo", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureModeChangedInfo#PictureInPictureModeChangedInfo(boolean)>
pub fn PictureInPictureModeChangedInfo::new(
  is_in_picture_in_picture_mode : Bool,
) -> PictureInPictureModeChangedInfo {
  let args = m_picture_in_picture_mode_changed_info__new.borrow_args(1)
  args.set_bool(0, is_in_picture_in_picture_mode)
  let made = m_picture_in_picture_mode_changed_info__new.invoke_new(args)
  m_picture_in_picture_mode_changed_info__new.release_args()
  match made {
    Some(obj) => PictureInPictureModeChangedInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureModeChangedInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture_in_picture_mode_changed_info__new_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureModeChangedInfo", b"getNewConfig", b"()Landroid/content/res/Configuration;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureModeChangedInfo#getNewConfig()>
pub fn PictureInPictureModeChangedInfo::new_config(
  self : PictureInPictureModeChangedInfo,
) -> @AndroidContentRes.Configuration {
  let value = m_picture_in_picture_mode_changed_info__new_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Configuration::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_mode_changed_info__new_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureModeChangedInfo", b"<init>", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureModeChangedInfo#PictureInPictureModeChangedInfo(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PictureInPictureModeChangedInfo::new_configuration(
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> PictureInPictureModeChangedInfo {
  let args = m_picture_in_picture_mode_changed_info__new_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_picture_in_picture_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  let made = m_picture_in_picture_mode_changed_info__new_configuration.invoke_new(
    args,
  )
  m_picture_in_picture_mode_changed_info__new_configuration.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PictureInPictureModeChangedInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureModeChangedInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureModeChangedInfo::cast(
  obj : T,
) -> PictureInPictureModeChangedInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
