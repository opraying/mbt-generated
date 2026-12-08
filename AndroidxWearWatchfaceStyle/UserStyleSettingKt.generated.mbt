///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt>
/// java: androidx.wear.watchface.style.UserStyleSettingKt
pub struct UserStyleSettingKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleSettingKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSettingKt with fn from_jobject(obj) {
  UserStyleSettingKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSettingKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleSettingKt")
}

///|
pub impl Eq for UserStyleSettingKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSettingKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSettingKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSettingKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSettingKt with Eq::{equal, not_equal}

///|
pub extend UserStyleSettingKt with Hash::{hash_combine, hash}

///|
pub extend UserStyleSettingKt with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleSettingKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleSettingKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSettingKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleSettingKt {
  fn as_user_style_setting_kt(Self) -> UserStyleSettingKt
}

///|
pub impl IsUserStyleSettingKt for UserStyleSettingKt with fn as_user_style_setting_kt(
  self,
) {
  self
}

///|
pub extend UserStyleSettingKt with IsUserStyleSettingKt::{
  as_user_style_setting_kt,
}

///|
pub impl @JavaLang.IsObject for UserStyleSettingKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSettingKt with @JavaLang.IsObject::{as_object}

///|
let m_user_style_setting_kt__as_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"asResourceId", b"(I)Ljava/lang/Integer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#asResourceId(int)>
pub fn UserStyleSettingKt::as_resource_id(
  receiver : Int32,
) -> @JavaLang.Integer? {
  let value = m_user_style_setting_kt__as_resource_id.invoke_static_obj_i32(
    receiver,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_kt__get_int_ref_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"getIntRefAttribute", b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/Integer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#getIntRefAttribute(android.content.res.Resources,%20android.content.res.XmlResourceParser,%20java.lang.String)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] UserStyleSettingKt::get_int_ref_attribute(
  resources : T0,
  parser : T1,
  name : String,
) -> @JavaLang.Integer? {
  let args = m_user_style_setting_kt__get_int_ref_attribute.borrow_args(3)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, name)
  let value = m_user_style_setting_kt__get_int_ref_attribute.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_user_style_setting_kt__get_int_ref_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_kt__get_string_ref_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"getStringRefAttribute",
  b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#getStringRefAttribute(android.content.res.Resources,%20android.content.res.XmlResourceParser,%20java.lang.String)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
] UserStyleSettingKt::get_string_ref_attribute(
  resources : T0,
  parser : T1,
  name : String,
) -> String? {
  let args = m_user_style_setting_kt__get_string_ref_attribute.borrow_args(3)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, name)
  let value = m_user_style_setting_kt__get_string_ref_attribute.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_user_style_setting_kt__get_string_ref_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_user_style_setting_kt__get_wire_size_and_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"getWireSizeAndDimensions",
  b"(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroidx/wear/watchface/style/WireSizeAndDimensions;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#getWireSizeAndDimensions(android.graphics.drawable.Icon,%20android.content.Context)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : @AndroidContent.IsContext] UserStyleSettingKt::get_wire_size_and_dimensions(
  receiver : T0,
  context : T1,
) -> WireSizeAndDimensions {
  let args = m_user_style_setting_kt__get_wire_size_and_dimensions.borrow_args(
    2,
  )
  let held0 = receiver.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let value = m_user_style_setting_kt__get_wire_size_and_dimensions.invoke_static_obj(
    args,
  )
  m_user_style_setting_kt__get_wire_size_and_dimensions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WireSizeAndDimensions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WireSizeAndDimensions::from_jobject(obj)
  }
}

///|
let m_user_style_setting_kt__move_to_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"moveToStart", b"(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#moveToStart(org.xmlpull.v1.XmlPullParser,%20java.lang.String)>
pub fn[T : @OrgXmlpullV1.IsXmlPullParser] UserStyleSettingKt::move_to_start(
  receiver : T,
  expected_node : String,
) -> Unit {
  let args = m_user_style_setting_kt__move_to_start.borrow_args(2)
  let held0 = receiver.as_xml_pull_parser().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, expected_node)
  m_user_style_setting_kt__move_to_start.invoke_static_void(args)
  args.drop_locals()
  m_user_style_setting_kt__move_to_start.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_user_style_setting_kt__require_unique_option_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"requireUniqueOptionIds",
  b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/util/List;)V", true,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting$Id;Ljava/util/List<+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#requireUniqueOptionIds(androidx.wear.watchface.style.UserStyleSetting.Id,%20java.util.List)>
pub fn[T0 : IsUserStyleSetting_Id, T1 : @JavaUtil.IsList] UserStyleSettingKt::require_unique_option_ids(
  setting : T0,
  options : T1,
) -> Unit {
  let args = m_user_style_setting_kt__require_unique_option_ids.borrow_args(2)
  let held0 = setting.as_user_style_setting_id().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_list().as_jobject()
  args.set_obj(1, held1)
  m_user_style_setting_kt__require_unique_option_ids.invoke_static_void(args)
  m_user_style_setting_kt__require_unique_option_ids.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_user_style_setting_kt__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSettingKt", b"write", b"(Landroid/graphics/drawable/Icon;Ljava/io/DataOutputStream;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSettingKt#write(android.graphics.drawable.Icon,%20java.io.DataOutputStream)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : @JavaIo.IsDataOutputStream] UserStyleSettingKt::write(
  receiver : T0,
  dos : T1,
) -> Unit {
  let args = m_user_style_setting_kt__write.borrow_args(2)
  let held0 = receiver.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = dos.as_data_output_stream().as_jobject()
  args.set_obj(1, held1)
  m_user_style_setting_kt__write.invoke_static_void(args)
  m_user_style_setting_kt__write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSettingKt::cast(
  obj : T,
) -> UserStyleSettingKt? {
  @JniRuntime.cast(obj.as_jobject())
}
