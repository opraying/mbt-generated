///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption>
/// java: androidx.wear.watchface.style.UserStyleSetting$BooleanUserStyleSetting$BooleanOption
pub struct UserStyleSetting_BooleanUserStyleSetting_BooleanOption(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn from_jobject(
  obj,
) {
  UserStyleSetting_BooleanUserStyleSetting_BooleanOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  )
}

///|
pub impl Eq for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_BooleanUserStyleSetting_BooleanOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption {
  fn as_user_style_setting_boolean_user_style_setting_boolean_option(Self) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption
}

///|
pub impl IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn as_user_style_setting_boolean_user_style_setting_boolean_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with IsUserStyleSetting_BooleanUserStyleSetting_BooleanOption::{
  as_user_style_setting_boolean_user_style_setting_boolean_option,
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn as_user_style_setting_option(
  self,
) {
  UserStyleSetting_Option::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_BooleanUserStyleSetting_BooleanOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_BooleanUserStyleSetting_BooleanOption with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_boolean_user_style_setting_boolean_option__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#Companion>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::get_companion() -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion {
  match
    f_user_style_setting_boolean_user_style_setting_boolean_option__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption_Companion::from_jobject(
        obj,
      )
  }
}

///|
let f_user_style_setting_boolean_user_style_setting_boolean_option__false : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"FALSE", b"Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#FALSE>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::get_false() -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption {
  match
    f_user_style_setting_boolean_user_style_setting_boolean_option__false.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(obj)
  }
}

///|
let f_user_style_setting_boolean_user_style_setting_boolean_option__true : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"TRUE", b"Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#TRUE>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::get_true() -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption {
  match
    f_user_style_setting_boolean_user_style_setting_boolean_option__true.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(obj)
  }
}

///|
let m_user_style_setting_boolean_user_style_setting_boolean_option__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"from", b"(Z)Landroidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#from(boolean)>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from(
  value : Bool,
) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption {
  let args = m_user_style_setting_boolean_user_style_setting_boolean_option__from.borrow_args(
    1,
  )
  args.set_bool(0, value)
  let value = m_user_style_setting_boolean_user_style_setting_boolean_option__from.invoke_static_obj(
    args,
  )
  m_user_style_setting_boolean_user_style_setting_boolean_option__from.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_BooleanUserStyleSetting_BooleanOption::from_jobject(obj)
  }
}

///|
let m_user_style_setting_boolean_user_style_setting_boolean_option__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#toString()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::to_string_(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> String {
  let value = m_user_style_setting_boolean_user_style_setting_boolean_option__to_string_.invoke_string_0(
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
let m_user_style_setting_boolean_user_style_setting_boolean_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"toWireFormat", b"()Landroidx/wear/watchface/style/data/BooleanOptionWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#toWireFormat()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::to_wire_format(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> @AndroidxWearWatchfaceStyleData.BooleanOptionWireFormat {
  let value = m_user_style_setting_boolean_user_style_setting_boolean_option__to_wire_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.BooleanOptionWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.BooleanOptionWireFormat::from_jobject(obj)
  }
}

///|
let m_user_style_setting_boolean_user_style_setting_boolean_option__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$BooleanUserStyleSetting$BooleanOption",
  b"getValue", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.BooleanUserStyleSetting.BooleanOption#getValue()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::value(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> Bool {
  let value = m_user_style_setting_boolean_user_style_setting_boolean_option__value.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_BooleanUserStyleSetting_BooleanOption::cast(
  obj : T,
) -> UserStyleSetting_BooleanUserStyleSetting_BooleanOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::id(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> UserStyleSetting_Option_Id {
  self.as_user_style_setting_option().id()
}

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::child_settings(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> @JavaUtil.Collection[UserStyleSetting] {
  self.as_user_style_setting_option().child_settings()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_BooleanUserStyleSetting_BooleanOption::equals(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
  other : T?,
) -> Bool {
  self.as_user_style_setting_option().equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_BooleanUserStyleSetting_BooleanOption::hash_code(
  self : UserStyleSetting_BooleanUserStyleSetting_BooleanOption,
) -> Int32 {
  self.as_user_style_setting_option().hash_code()
}
