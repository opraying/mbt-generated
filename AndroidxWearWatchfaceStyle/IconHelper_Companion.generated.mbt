///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper.Companion>
/// java: androidx.wear.watchface.style.IconHelper$Companion
pub struct IconHelper_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IconHelper_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IconHelper_Companion with fn from_jobject(
  obj,
) {
  IconHelper_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for IconHelper_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/IconHelper$Companion")
}

///|
pub impl Eq for IconHelper_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IconHelper_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IconHelper_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IconHelper_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IconHelper_Companion with Eq::{equal, not_equal}

///|
pub extend IconHelper_Companion with Hash::{hash_combine, hash}

///|
pub extend IconHelper_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for IconHelper_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IconHelper_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IconHelper_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsIconHelper_Companion {
  fn as_icon_helper_companion(Self) -> IconHelper_Companion
}

///|
pub impl IsIconHelper_Companion for IconHelper_Companion with fn as_icon_helper_companion(
  self,
) {
  self
}

///|
pub extend IconHelper_Companion with IsIconHelper_Companion::{
  as_icon_helper_companion,
}

///|
pub impl @JavaLang.IsObject for IconHelper_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IconHelper_Companion with @JavaLang.IsObject::{as_object}

///|
let m_icon_helper_companion__get_wire_size_and_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/IconHelper$Companion", b"getWireSizeAndDimensions",
  b"(Landroid/graphics/drawable/Icon;Landroid/content/Context;)Landroidx/wear/watchface/style/WireSizeAndDimensions;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper.Companion#getWireSizeAndDimensions(android.graphics.drawable.Icon,%20android.content.Context)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : @AndroidContent.IsContext] IconHelper_Companion::get_wire_size_and_dimensions(
  self : IconHelper_Companion,
  icon : T0,
  context : T1,
) -> WireSizeAndDimensions? {
  let value = m_icon_helper_companion__get_wire_size_and_dimensions.invoke_obj_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WireSizeAndDimensions::from_jobject(obj))
  }
}

///|
let m_icon_helper_companion__write_to_data_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/IconHelper$Companion", b"writeToDataOutputStream",
  b"(Landroid/graphics/drawable/Icon;Ljava/io/DataOutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/IconHelper.Companion#writeToDataOutputStream(android.graphics.drawable.Icon,%20java.io.DataOutputStream)>
pub fn[T0 : @AndroidGraphicsDrawable.IsIcon, T1 : @JavaIo.IsDataOutputStream] IconHelper_Companion::write_to_data_output_stream(
  self : IconHelper_Companion,
  icon : T0,
  dos : T1,
) -> Unit {
  m_icon_helper_companion__write_to_data_output_stream.invoke_void_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
    dos.as_data_output_stream().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] IconHelper_Companion::cast(
  obj : T,
) -> IconHelper_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
