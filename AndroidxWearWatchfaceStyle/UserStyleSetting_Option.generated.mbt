///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option>
/// java: androidx.wear.watchface.style.UserStyleSetting$Option
pub struct UserStyleSetting_Option(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option with fn from_jobject(
  obj,
) {
  UserStyleSetting_Option(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_Option with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSetting$Option")
}

///|
pub impl Eq for UserStyleSetting_Option with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_Option with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_Option with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_Option with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_Option with Eq::{equal, not_equal}

///|
pub extend UserStyleSetting_Option with Hash::{hash_combine, hash}

///|
pub extend UserStyleSetting_Option with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSetting_Option with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleSetting_Option",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_Option with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSetting_Option {
  fn as_user_style_setting_option(Self) -> UserStyleSetting_Option
}

///|
pub impl IsUserStyleSetting_Option for UserStyleSetting_Option with fn as_user_style_setting_option(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_Option with IsUserStyleSetting_Option::{
  as_user_style_setting_option,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_Option with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_Option with @JavaLang.IsObject::{as_object}

///|
let f_user_style_setting_option__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$Option$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#Companion>
pub fn UserStyleSetting_Option::get_companion() -> UserStyleSetting_Option_Companion {
  match f_user_style_setting_option__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Option_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_setting_option__child_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"getChildSettings",
  b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getChildSettings()>
pub fn UserStyleSetting_Option::child_settings(
  self : UserStyleSetting_Option,
) -> @JavaUtil.Collection[UserStyleSetting] {
  let value = m_user_style_setting_option__child_settings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_user_style_setting_option__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_Option::equals(
  self : UserStyleSetting_Option,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_setting_option__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_setting_option__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#hashCode()>
pub fn UserStyleSetting_Option::hash_code(
  self : UserStyleSetting_Option,
) -> Int32 {
  let value = m_user_style_setting_option__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_setting_option__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"getId", b"()Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#getId()>
pub fn UserStyleSetting_Option::id(
  self : UserStyleSetting_Option,
) -> UserStyleSetting_Option_Id {
  let value = m_user_style_setting_option__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option_Id::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSetting_Option_Id::from_jobject(obj)
  }
}

///|
let m_user_style_setting_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#Option(androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T : IsUserStyleSetting_Option_Id] UserStyleSetting_Option::new(
  id : T,
) -> UserStyleSetting_Option {
  let made = m_user_style_setting_option__new.invoke_new_obj(
    id.as_user_style_setting_option_id().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSetting_Option::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_setting_option__new_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;Ljava/util/Collection<+Landroidx/wear/watchface/style/UserStyleSetting;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#Option(androidx.wear.watchface.style.UserStyleSetting.Option.Id,%20java.util.Collection)>
pub fn[T0 : IsUserStyleSetting_Option_Id, T1 : @JavaUtil.IsCollection] UserStyleSetting_Option::new_collection(
  id : T0,
  child_settings : T1,
) -> UserStyleSetting_Option {
  let args = m_user_style_setting_option__new_collection.borrow_args(2)
  let held0 = id.as_user_style_setting_option_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = child_settings.as_collection().as_jobject()
  args.set_obj(1, held1)
  let made = m_user_style_setting_option__new_collection.invoke_new(args)
  m_user_style_setting_option__new_collection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserStyleSetting_Option::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_Option::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_setting_option__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#toString()>
pub fn UserStyleSetting_Option::to_string_(
  self : UserStyleSetting_Option,
) -> String {
  let value = m_user_style_setting_option__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_setting_option__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$Option", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/OptionWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.Option#toWireFormat()>
pub fn UserStyleSetting_Option::to_wire_format(
  self : UserStyleSetting_Option,
) -> @AndroidxWearWatchfaceStyleData.OptionWireFormat {
  let value = m_user_style_setting_option__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.OptionWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.OptionWireFormat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_Option::cast(
  obj : T,
) -> UserStyleSetting_Option? {
  @JniRuntime.cast(obj.as_jobject())
}
