///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors.Companion>
/// java: androidx.wear.watchface.style.UserStyleFlavors$Companion
pub struct UserStyleFlavors_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors_Companion with fn from_jobject(
  obj,
) {
  UserStyleFlavors_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleFlavors$Companion")
}

///|
pub impl Eq for UserStyleFlavors_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleFlavors_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleFlavors_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleFlavors_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleFlavors_Companion with Eq::{equal, not_equal}

///|
pub extend UserStyleFlavors_Companion with Hash::{hash_combine, hash}

///|
pub extend UserStyleFlavors_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleFlavors_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleFlavors_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleFlavors_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleFlavors_Companion {
  fn as_user_style_flavors_companion(Self) -> UserStyleFlavors_Companion
}

///|
pub impl IsUserStyleFlavors_Companion for UserStyleFlavors_Companion with fn as_user_style_flavors_companion(
  self,
) {
  self
}

///|
pub extend UserStyleFlavors_Companion with IsUserStyleFlavors_Companion::{
  as_user_style_flavors_companion,
}

///|
pub impl @JavaLang.IsObject for UserStyleFlavors_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleFlavors_Companion with @JavaLang.IsObject::{as_object}

///|
let m_user_style_flavors_companion__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors$Companion", b"inflate", b"(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroidx/wear/watchface/style/UserStyleSchema;)Landroidx/wear/watchface/style/UserStyleFlavors;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors.Companion#inflate(android.content.res.Resources,%20android.content.res.XmlResourceParser,%20androidx.wear.watchface.style.UserStyleSchema)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsXmlResourceParser,
  T2 : IsUserStyleSchema,
] UserStyleFlavors_Companion::inflate(
  self : UserStyleFlavors_Companion,
  resources : T0,
  parser : T1,
  schema : T2,
) -> UserStyleFlavors raise @JniRuntime.JniError {
  let args = m_user_style_flavors_companion__inflate.borrow_args(3)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_resource_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = schema.as_user_style_schema().as_jobject()
  args.set_obj(2, held2)
  let value = m_user_style_flavors_companion__inflate.invoke_obj(self.0, args)
  m_user_style_flavors_companion__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavors::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleFlavors::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleFlavors_Companion::cast(
  obj : T,
) -> UserStyleFlavors_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
