///|
/// A class to read the metadata published by a `RemoteControlClient`, or send a `RemoteControlClient` new values for keys that can be edited.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.MetadataEditor>
/// java: android.media.RemoteController$MetadataEditor
pub struct RemoteController_MetadataEditor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteController_MetadataEditor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteController_MetadataEditor with fn from_jobject(
  obj,
) {
  RemoteController_MetadataEditor(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteController_MetadataEditor with fn static_class_name() {
  Some(b"android/media/RemoteController$MetadataEditor")
}

///|
pub impl Eq for RemoteController_MetadataEditor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteController_MetadataEditor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteController_MetadataEditor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteController_MetadataEditor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteController_MetadataEditor with Eq::{equal, not_equal}

///|
pub extend RemoteController_MetadataEditor with Hash::{hash_combine, hash}

///|
pub extend RemoteController_MetadataEditor with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteController_MetadataEditor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteController_MetadataEditor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteController_MetadataEditor with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteController_MetadataEditor {
  fn as_remote_controller_metadata_editor(Self) -> RemoteController_MetadataEditor
}

///|
pub impl IsRemoteController_MetadataEditor for RemoteController_MetadataEditor with fn as_remote_controller_metadata_editor(
  self,
) {
  self
}

///|
pub extend RemoteController_MetadataEditor with IsRemoteController_MetadataEditor::{
  as_remote_controller_metadata_editor,
}

///|
pub impl IsMediaMetadataEditor for RemoteController_MetadataEditor with fn as_media_metadata_editor(
  self,
) {
  MediaMetadataEditor::from_jobject(self.0)
}

///|
pub extend RemoteController_MetadataEditor with IsMediaMetadataEditor::{
  as_media_metadata_editor,
}

///|
pub impl @JavaLang.IsObject for RemoteController_MetadataEditor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteController_MetadataEditor with @JavaLang.IsObject::{as_object}

///|
let m_remote_controller_metadata_editor__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$MetadataEditor", b"apply", b"()V", false,
)

///|
/// Applies all of the metadata changes that have been set since the MediaMetadataEditor instance was created with `RemoteController#editMetadata()` or since `#clear()` was called.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.MetadataEditor#apply()>
pub fn RemoteController_MetadataEditor::apply(
  self : RemoteController_MetadataEditor,
) -> Unit {
  m_remote_controller_metadata_editor__apply.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteController_MetadataEditor::cast(
  obj : T,
) -> RemoteController_MetadataEditor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Clears all the pending metadata changes set since the MediaMetadataEditor instance was created or since this method was last called.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#clear()>
pub fn RemoteController_MetadataEditor::clear(
  self : RemoteController_MetadataEditor,
) -> Unit {
  self.as_media_metadata_editor().clear()
}

///|
/// Flags the given key as being editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#addEditableKey(int)>
pub fn RemoteController_MetadataEditor::add_editable_key(
  self : RemoteController_MetadataEditor,
  key : Int32,
) -> Unit {
  self.as_media_metadata_editor().add_editable_key(key)
}

///|
/// Causes all metadata fields to be read-only.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#removeEditableKeys()>
pub fn RemoteController_MetadataEditor::remove_editable_keys(
  self : RemoteController_MetadataEditor,
) -> Unit {
  self.as_media_metadata_editor().remove_editable_keys()
}

///|
/// Retrieves the keys flagged as editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getEditableKeys()>
pub fn RemoteController_MetadataEditor::editable_keys(
  self : RemoteController_MetadataEditor,
) -> @JniRuntime.JIntArray? {
  self.as_media_metadata_editor().editable_keys()
}

///|
/// Adds textual information.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putString(int,%20java.lang.String)>
pub fn RemoteController_MetadataEditor::put_string(
  self : RemoteController_MetadataEditor,
  key : Int32,
  value : String,
) -> MediaMetadataEditor {
  self.as_media_metadata_editor().put_string(key, value)
}

///|
/// Adds numerical information.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putLong(int,%20long)>
pub fn RemoteController_MetadataEditor::put_long(
  self : RemoteController_MetadataEditor,
  key : Int32,
  value : Int64,
) -> MediaMetadataEditor {
  self.as_media_metadata_editor().put_long(key, value)
}

///|
/// Adds image.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteController_MetadataEditor::put_bitmap(
  self : RemoteController_MetadataEditor,
  key : Int32,
  bitmap : T,
) -> MediaMetadataEditor {
  self.as_media_metadata_editor().put_bitmap(key, bitmap)
}

///|
/// Adds information stored as an instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteController_MetadataEditor::put_object(
  self : RemoteController_MetadataEditor,
  key : Int32,
  value : T,
) -> MediaMetadataEditor {
  self.as_media_metadata_editor().put_object(key, value)
}

///|
/// Returns the long value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getLong(int,%20long)>
pub fn RemoteController_MetadataEditor::get_long(
  self : RemoteController_MetadataEditor,
  key : Int32,
  default_value : Int64,
) -> Int64 {
  self.as_media_metadata_editor().get_long(key, default_value)
}

///|
/// Returns the `String` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getString(int,%20java.lang.String)>
pub fn RemoteController_MetadataEditor::get_string(
  self : RemoteController_MetadataEditor,
  key : Int32,
  default_value : String,
) -> String? {
  self.as_media_metadata_editor().get_string(key, default_value)
}

///|
/// Returns the `Bitmap` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteController_MetadataEditor::get_bitmap(
  self : RemoteController_MetadataEditor,
  key : Int32,
  default_value : T,
) -> @AndroidGraphics.Bitmap? {
  self.as_media_metadata_editor().get_bitmap(key, default_value)
}

///|
/// Returns an object representation of the value for the key
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteController_MetadataEditor::get_object(
  self : RemoteController_MetadataEditor,
  key : Int32,
  default_value : T,
) -> @JavaLang.Object? {
  self.as_media_metadata_editor().get_object(key, default_value)
}
