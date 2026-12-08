///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption>
/// java: androidx.wear.watchface.style.UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption
pub struct UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn from_jobject(
  obj,
) {
  UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  )
}

///|
pub impl Eq for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_LongRangeUserStyleSetting_LongRangeOption {
  fn as_user_style_setting_long_range_user_style_setting_long_range_option(Self) -> UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption
}

///|
pub impl IsUserStyleSetting_LongRangeUserStyleSetting_LongRangeOption for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn as_user_style_setting_long_range_user_style_setting_long_range_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with IsUserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::{
  as_user_style_setting_long_range_user_style_setting_long_range_option,
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn as_user_style_setting_option(
  self,
) {
  UserStyleSetting_Option::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_long_range_user_style_setting_long_range_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  b"<init>", b"(Landroidx/wear/watchface/style/data/LongRangeOptionWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption#LongRangeOption(androidx.wear.watchface.style.data.LongRangeOptionWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsLongRangeOptionWireFormat] UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::new(
  wire_format : T,
) -> UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption {
  let made = m_user_style_setting_long_range_user_style_setting_long_range_option__new.invoke_new_obj(
    wire_format.as_long_range_option_wire_format().as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting_long_range_option__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  b"<init>", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption#LongRangeOption(long)>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::new_long(
  value : Int64,
) -> UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption {
  let args = m_user_style_setting_long_range_user_style_setting_long_range_option__new_long.borrow_args(
    1,
  )
  args.set_i64(0, value)
  let made = m_user_style_setting_long_range_user_style_setting_long_range_option__new_long.invoke_new(
    args,
  )
  m_user_style_setting_long_range_user_style_setting_long_range_option__new_long.release_args()
  match made {
    Some(obj) =>
      UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_long_range_user_style_setting_long_range_option__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption#toString()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::to_string_(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> String {
  let value = m_user_style_setting_long_range_user_style_setting_long_range_option__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_setting_long_range_user_style_setting_long_range_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/LongRangeOptionWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption#toWireFormat()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::to_wire_format(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> @AndroidxWearWatchfaceStyleData.LongRangeOptionWireFormat {
  let value = m_user_style_setting_long_range_user_style_setting_long_range_option__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.LongRangeOptionWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.LongRangeOptionWireFormat::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_long_range_user_style_setting_long_range_option__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$LongRangeUserStyleSetting$LongRangeOption",
  b"getValue", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.LongRangeUserStyleSetting.LongRangeOption#getValue()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::value(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> Int64 {
  let value = m_user_style_setting_long_range_user_style_setting_long_range_option__value.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::cast(
  obj : T,
) -> UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::id(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> UserStyleSetting_Option_Id {
  self.as_user_style_setting_option().id()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::child_settings(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> @JavaUtil.Collection[UserStyleSetting] {
  self.as_user_style_setting_option().child_settings()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::equals(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
  other : T?,
) -> Bool {
  self.as_user_style_setting_option().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption::hash_code(
  self : UserStyleSetting_LongRangeUserStyleSetting_LongRangeOption,
) -> Int32 {
  self.as_user_style_setting_option().hash_code()
}
