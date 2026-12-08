///|
/// Describe a CAS plugin with its CA_system_ID and string name.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.PluginDescriptor>
/// java: android.media.MediaCas$PluginDescriptor
pub struct MediaCas_PluginDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCas_PluginDescriptor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_PluginDescriptor with fn from_jobject(
  obj,
) {
  MediaCas_PluginDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_PluginDescriptor with fn static_class_name() {
  Some(b"android/media/MediaCas$PluginDescriptor")
}

///|
pub impl Eq for MediaCas_PluginDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCas_PluginDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCas_PluginDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCas_PluginDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCas_PluginDescriptor with Eq::{equal, not_equal}

///|
pub extend MediaCas_PluginDescriptor with Hash::{hash_combine, hash}

///|
pub extend MediaCas_PluginDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCas_PluginDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCas_PluginDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCas_PluginDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCas_PluginDescriptor {
  fn as_media_cas_plugin_descriptor(Self) -> MediaCas_PluginDescriptor
}

///|
pub impl IsMediaCas_PluginDescriptor for MediaCas_PluginDescriptor with fn as_media_cas_plugin_descriptor(
  self,
) {
  self
}

///|
pub extend MediaCas_PluginDescriptor with IsMediaCas_PluginDescriptor::{
  as_media_cas_plugin_descriptor,
}

///|
pub impl @JavaLang.IsObject for MediaCas_PluginDescriptor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCas_PluginDescriptor with @JavaLang.IsObject::{as_object}

///|
let m_media_cas_plugin_descriptor__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$PluginDescriptor", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.PluginDescriptor#getName()>
pub fn MediaCas_PluginDescriptor::name(
  self : MediaCas_PluginDescriptor,
) -> String {
  let value = m_media_cas_plugin_descriptor__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_media_cas_plugin_descriptor__system_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$PluginDescriptor", b"getSystemId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.PluginDescriptor#getSystemId()>
pub fn MediaCas_PluginDescriptor::system_id(
  self : MediaCas_PluginDescriptor,
) -> Int32 {
  let value = m_media_cas_plugin_descriptor__system_id.invoke_i32_0(self.0)
  value
}

///|
let m_media_cas_plugin_descriptor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$PluginDescriptor", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.PluginDescriptor#toString()>
pub fn MediaCas_PluginDescriptor::to_string_(
  self : MediaCas_PluginDescriptor,
) -> String? {
  let value = m_media_cas_plugin_descriptor__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCas_PluginDescriptor::cast(
  obj : T,
) -> MediaCas_PluginDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
