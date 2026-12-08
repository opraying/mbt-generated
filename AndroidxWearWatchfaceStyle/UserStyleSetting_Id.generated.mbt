///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id>
/// java: androidx.wear.watchface.style.UserStyleSetting$Id
pub struct UserStyleSetting_Id(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Id with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Id with fn from_jobject(
  obj,
) {
  UserStyleSetting_Id(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Id with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$Id")
}

///|
pub impl Eq for UserStyleSetting_Id with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_Id with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_Id with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_Id with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_Id with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_Id with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_Id with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_Id with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleSetting_Id",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_Id with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_Id {
  fn as_user_style_setting_id(Self) -> UserStyleSetting_Id
}

///|
pub impl IsUserStyleSetting_Id for UserStyleSetting_Id with fn as_user_style_setting_id(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_Id with IsUserStyleSetting_Id::{
  as_user_style_setting_id,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_Id with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_Id with @JavaLang.IsObject::{as_object}

///|
let f_user_style_setting_id__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$Id$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#Companion>
pub fn UserStyleSetting_Id::get_companion() -> UserStyleSetting_Id_Companion {
  match f_user_style_setting_id__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Id_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Id_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#MAX_LENGTH>
pub const UserStyleSetting_Id_MAX_LENGTH : Int32 = 40

///|
let m_user_style_setting_id__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_Id::equals(
  self : UserStyleSetting_Id,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_setting_id__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_setting_id__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#hashCode()>
pub fn UserStyleSetting_Id::hash_code(self : UserStyleSetting_Id) -> Int32 {
  let value = m_user_style_setting_id__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_setting_id__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#Id(java.lang.String)>
pub fn UserStyleSetting_Id::new(value : String) -> UserStyleSetting_Id {
  let args = m_user_style_setting_id__new.borrow_args(1)
  args.set_string(0, value)
  let made = m_user_style_setting_id__new.invoke_new(args)
  args.drop_locals()
  m_user_style_setting_id__new.release_args()
  match made {
    Some(obj) => UserStyleSetting_Id::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Id::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_setting_id__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#toString()>
pub fn UserStyleSetting_Id::to_string_(self : UserStyleSetting_Id) -> String {
  let value = m_user_style_setting_id__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_setting_id__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Id", b"getValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Id#getValue()>
pub fn UserStyleSetting_Id::value(self : UserStyleSetting_Id) -> String {
  let value = m_user_style_setting_id__value.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_Id::cast(
  obj : T,
) -> UserStyleSetting_Id? {
  @JniRuntime.cast(obj.as_jobject())
}
