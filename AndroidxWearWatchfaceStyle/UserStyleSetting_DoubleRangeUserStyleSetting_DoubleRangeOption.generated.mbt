///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption>
/// java: androidx.wear.watchface.style.UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption
pub struct UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn from_jobject(
  obj,
) {
  UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  )
}

///|
pub impl Eq for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption {
  fn as_user_style_setting_double_range_user_style_setting_double_range_option(
    Self,
  ) -> UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption
}

///|
pub impl IsUserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn as_user_style_setting_double_range_user_style_setting_double_range_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with IsUserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::{
  as_user_style_setting_double_range_user_style_setting_double_range_option,
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn as_user_style_setting_option(
  self,
) {
  UserStyleSetting_Option::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_double_range_user_style_setting_double_range_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  b"<init>", b"(Landroidx/wear/watchface/style/data/DoubleRangeOptionWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption#DoubleRangeOption(androidx.wear.watchface.style.data.DoubleRangeOptionWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsDoubleRangeOptionWireFormat] UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::new(
  wire_format : T,
) -> UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption {
  let made = m_user_style_setting_double_range_user_style_setting_double_range_option__new.invoke_new_obj(
    wire_format.as_double_range_option_wire_format().as_jobject(),
  )
  match made {
    Some(obj) =>
      UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting_double_range_option__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  b"<init>", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption#DoubleRangeOption(double)>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::new_double(
  value : Double,
) -> UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption {
  let args = m_user_style_setting_double_range_user_style_setting_double_range_option__new_double.borrow_args(
    1,
  )
  args.set_f64(0, value)
  let made = m_user_style_setting_double_range_user_style_setting_double_range_option__new_double.invoke_new(
    args,
  )
  m_user_style_setting_double_range_user_style_setting_double_range_option__new_double.release_args()
  match made {
    Some(obj) =>
      UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_double_range_user_style_setting_double_range_option__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption#toString()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::to_string_(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> String {
  let value = m_user_style_setting_double_range_user_style_setting_double_range_option__to_string_.invoke_string_0(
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
let m_user_style_setting_double_range_user_style_setting_double_range_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/DoubleRangeOptionWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption#toWireFormat()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::to_wire_format(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> @AndroidxWearWatchfaceStyleData.DoubleRangeOptionWireFormat {
  let value = m_user_style_setting_double_range_user_style_setting_double_range_option__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.DoubleRangeOptionWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.DoubleRangeOptionWireFormat::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_double_range_user_style_setting_double_range_option__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$DoubleRangeUserStyleSetting$DoubleRangeOption",
  b"getValue", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.DoubleRangeUserStyleSetting.DoubleRangeOption#getValue()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::value(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> Double {
  let value = m_user_style_setting_double_range_user_style_setting_double_range_option__value.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::cast(
  obj : T,
) -> UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::id(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> UserStyleSetting_Option_Id {
  self.as_user_style_setting_option().id()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::child_settings(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> @JavaUtil.Collection[UserStyleSetting] {
  self.as_user_style_setting_option().child_settings()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::equals(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
  other : T?,
) -> Bool {
  self.as_user_style_setting_option().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption::hash_code(
  self : UserStyleSetting_DoubleRangeUserStyleSetting_DoubleRangeOption,
) -> Int32 {
  self.as_user_style_setting_option().hash_code()
}
