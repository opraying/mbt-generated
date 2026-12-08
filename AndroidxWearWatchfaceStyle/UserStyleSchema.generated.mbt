///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema>
/// java: androidx.wear.watchface.style.UserStyleSchema
pub struct UserStyleSchema(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSchema with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSchema with fn from_jobject(obj) {
  UserStyleSchema(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSchema with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSchema")
}

///|
pub impl Eq for UserStyleSchema with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSchema with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSchema with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSchema with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSchema with Eq::{equal, not_equal}

///|
pub extend UserStyleSchema with Hash::{hash_combine, hash}

///|
pub extend UserStyleSchema with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSchema with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleSchema",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSchema with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSchema {
  fn as_user_style_schema(Self) -> UserStyleSchema
}

///|
pub impl IsUserStyleSchema for UserStyleSchema with fn as_user_style_schema(
  self,
) {
  self
}

///|
pub extend UserStyleSchema with IsUserStyleSchema::{as_user_style_schema}

///|
pub impl @JavaLang.IsObject for UserStyleSchema with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSchema with @JavaLang.IsObject::{as_object}

///|
let f_user_style_schema__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"Companion", b"Landroidx/wear/watchface/style/UserStyleSchema$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#Companion>
pub fn UserStyleSchema::get_companion() -> UserStyleSchema_Companion {
  match f_user_style_schema__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSchema_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSchema_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_schema__default_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"getDefaultUserStyle", b"()Landroidx/wear/watchface/style/UserStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#getDefaultUserStyle()>
pub fn UserStyleSchema::default_user_style(self : UserStyleSchema) -> UserStyle {
  let value = m_user_style_schema__default_user_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyle::from_jobject(obj)
  }
}

///|
let m_user_style_schema__digest_hash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"getDigestHash", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#getDigestHash()>
pub fn UserStyleSchema::digest_hash(
  self : UserStyleSchema,
) -> @JniRuntime.JByteArray {
  let value = m_user_style_schema__digest_hash.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_user_style_schema__find_complication_slots_option_for_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"findComplicationSlotsOptionForUserStyle",
  b"(Landroidx/wear/watchface/style/UserStyle;)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotsOption;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#findComplicationSlotsOptionForUserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : IsUserStyle] UserStyleSchema::find_complication_slots_option_for_user_style(
  self : UserStyleSchema,
  user_style : T,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption? {
  let value = m_user_style_schema__find_complication_slots_option_for_user_style.invoke_obj_obj(
    self.0,
    user_style.as_user_style().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotsOption::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_user_style_schema__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"get", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;)Landroidx/wear/watchface/style/UserStyleSetting;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#get(androidx.wear.watchface.style.UserStyleSetting.Id)>
pub fn[T : IsUserStyleSetting_Id] UserStyleSchema::get(
  self : UserStyleSchema,
  setting_id : T,
) -> UserStyleSetting? {
  let value = m_user_style_schema__get.invoke_obj_obj(
    self.0,
    setting_id.as_user_style_setting_id().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting::from_jobject(obj))
  }
}

///|
let m_user_style_schema__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"<init>", b"(Landroidx/wear/watchface/style/data/UserStyleSchemaWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#UserStyleSchema(androidx.wear.watchface.style.data.UserStyleSchemaWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsUserStyleSchemaWireFormat] UserStyleSchema::new(
  wire_format : T,
) -> UserStyleSchema {
  let made = m_user_style_schema__new.invoke_new_obj(
    wire_format.as_user_style_schema_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSchema::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSchema::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_schema__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/wear/watchface/style/UserStyleSetting;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#UserStyleSchema(java.util.List)>
pub fn[T : @JavaUtil.IsList] UserStyleSchema::new_list(
  user_style_settings : T,
) -> UserStyleSchema {
  let made = m_user_style_schema__new_list.invoke_new_obj(
    user_style_settings.as_list().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleSchema::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleSchema::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_schema__root_user_style_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"getRootUserStyleSettings",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#getRootUserStyleSettings()>
pub fn UserStyleSchema::root_user_style_settings(
  self : UserStyleSchema,
) -> @JavaUtil.List[UserStyleSetting] {
  let value = m_user_style_schema__root_user_style_settings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_user_style_schema__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#toString()>
pub fn UserStyleSchema::to_string_(self : UserStyleSchema) -> String {
  let value = m_user_style_schema__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_schema__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleSchemaWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#toWireFormat()>
pub fn UserStyleSchema::to_wire_format(
  self : UserStyleSchema,
) -> @AndroidxWearWatchfaceStyleData.UserStyleSchemaWireFormat {
  let value = m_user_style_schema__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.UserStyleSchemaWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.UserStyleSchemaWireFormat::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_schema__user_style_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSchema", b"getUserStyleSettings", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSchema#getUserStyleSettings()>
pub fn UserStyleSchema::user_style_settings(
  self : UserStyleSchema,
) -> @JavaUtil.List[UserStyleSetting] {
  let value = m_user_style_schema__user_style_settings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSchema::cast(
  obj : T,
) -> UserStyleSchema? {
  @JniRuntime.cast(obj.as_jobject())
}
