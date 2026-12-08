///|
/// Class used to modify metadata in a `RemoteControlClient` object.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor>
/// java: android.media.RemoteControlClient$MetadataEditor
pub struct RemoteControlClient_MetadataEditor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_MetadataEditor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_MetadataEditor with fn from_jobject(
  obj,
) {
  RemoteControlClient_MetadataEditor(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_MetadataEditor with fn static_class_name() {
  Some(b"android/media/RemoteControlClient$MetadataEditor")
}

///|
pub impl Eq for RemoteControlClient_MetadataEditor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteControlClient_MetadataEditor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteControlClient_MetadataEditor with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteControlClient_MetadataEditor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteControlClient_MetadataEditor with Eq::{equal, not_equal}

///|
pub extend RemoteControlClient_MetadataEditor with Hash::{hash_combine, hash}

///|
pub extend RemoteControlClient_MetadataEditor with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteControlClient_MetadataEditor with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteControlClient_MetadataEditor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteControlClient_MetadataEditor with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteControlClient_MetadataEditor {
  fn as_remote_control_client_metadata_editor(Self) -> RemoteControlClient_MetadataEditor
}

///|
pub impl IsRemoteControlClient_MetadataEditor for RemoteControlClient_MetadataEditor with fn as_remote_control_client_metadata_editor(
  self,
) {
  self
}

///|
pub extend RemoteControlClient_MetadataEditor with IsRemoteControlClient_MetadataEditor::{
  as_remote_control_client_metadata_editor,
}

///|
pub impl IsMediaMetadataEditor for RemoteControlClient_MetadataEditor with fn as_media_metadata_editor(
  self,
) {
  MediaMetadataEditor::from_jobject(self.0)
}

///|
pub extend RemoteControlClient_MetadataEditor with IsMediaMetadataEditor::{
  as_media_metadata_editor,
}

///|
pub impl @JavaLang.IsObject for RemoteControlClient_MetadataEditor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteControlClient_MetadataEditor with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#BITMAP_KEY_ARTWORK>
pub const RemoteControlClient_MetadataEditor_BITMAP_KEY_ARTWORK : Int32 = 100

///|
let m_remote_control_client_metadata_editor__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"apply", b"()V", false,
)

///|
/// Associates all the metadata that has been set since the MetadataEditor instance was created with `RemoteControlClient#editMetadata(boolean)`, or since `#clear()` was called, with the
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#apply()>
pub fn RemoteControlClient_MetadataEditor::apply(
  self : RemoteControlClient_MetadataEditor,
) -> Unit {
  m_remote_control_client_metadata_editor__apply.invoke_void_0(self.0)
}

///|
let m_remote_control_client_metadata_editor__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"clear", b"()V", false,
)

///|
/// Clears all the metadata that has been set since the MetadataEditor instance was created (with `RemoteControlClient#editMetadata(boolean)`).
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#clear()>
pub fn RemoteControlClient_MetadataEditor::clear(
  self : RemoteControlClient_MetadataEditor,
) -> Unit {
  m_remote_control_client_metadata_editor__clear.invoke_void_0(self.0)
}

///|
let m_remote_control_client_metadata_editor__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"clone", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#clone()>
pub fn RemoteControlClient_MetadataEditor::clone(
  self : RemoteControlClient_MetadataEditor,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_remote_control_client_metadata_editor__clone.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_remote_control_client_metadata_editor__put_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"putBitmap", b"(ILandroid/graphics/Bitmap;)Landroid/media/RemoteControlClient$MetadataEditor;",
  false,
)

///|
/// Sets the album / artwork picture to be displayed on the remote control.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#putBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteControlClient_MetadataEditor::put_bitmap(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  bitmap : T,
) -> RemoteControlClient_MetadataEditor {
  let value = m_remote_control_client_metadata_editor__put_bitmap.invoke_obj_i32_obj(
    self.0,
    key,
    bitmap.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient_MetadataEditor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteControlClient_MetadataEditor::from_jobject(obj)
  }
}

///|
let m_remote_control_client_metadata_editor__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"putLong", b"(IJ)Landroid/media/RemoteControlClient$MetadataEditor;",
  false,
)

///|
/// Adds numerical information to be displayed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#putLong(int,%20long)>
pub fn RemoteControlClient_MetadataEditor::put_long(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  value : Int64,
) -> RemoteControlClient_MetadataEditor {
  let args = m_remote_control_client_metadata_editor__put_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  let value = m_remote_control_client_metadata_editor__put_long.invoke_obj(
    self.0,
    args,
  )
  m_remote_control_client_metadata_editor__put_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient_MetadataEditor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteControlClient_MetadataEditor::from_jobject(obj)
  }
}

///|
let m_remote_control_client_metadata_editor__put_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"putObject", b"(ILjava/lang/Object;)Landroid/media/RemoteControlClient$MetadataEditor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#putObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteControlClient_MetadataEditor::put_object(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  object : T,
) -> RemoteControlClient_MetadataEditor {
  let value = m_remote_control_client_metadata_editor__put_object.invoke_obj_i32_obj(
    self.0,
    key,
    object.as_object().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient_MetadataEditor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteControlClient_MetadataEditor::from_jobject(obj)
  }
}

///|
let m_remote_control_client_metadata_editor__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$MetadataEditor", b"putString", b"(ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;",
  false,
)

///|
/// Adds textual information to be displayed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.MetadataEditor#putString(int,%20java.lang.String)>
pub fn RemoteControlClient_MetadataEditor::put_string(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  value : String,
) -> RemoteControlClient_MetadataEditor {
  let args = m_remote_control_client_metadata_editor__put_string.borrow_args(2)
  args.set_i32(0, key)
  args.set_string(1, value)
  let value = m_remote_control_client_metadata_editor__put_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_remote_control_client_metadata_editor__put_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient_MetadataEditor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RemoteControlClient_MetadataEditor::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteControlClient_MetadataEditor::cast(
  obj : T,
) -> RemoteControlClient_MetadataEditor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Flags the given key as being editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#addEditableKey(int)>
pub fn RemoteControlClient_MetadataEditor::add_editable_key(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
) -> Unit {
  self.as_media_metadata_editor().add_editable_key(key)
}

///|
/// Causes all metadata fields to be read-only.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#removeEditableKeys()>
pub fn RemoteControlClient_MetadataEditor::remove_editable_keys(
  self : RemoteControlClient_MetadataEditor,
) -> Unit {
  self.as_media_metadata_editor().remove_editable_keys()
}

///|
/// Retrieves the keys flagged as editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getEditableKeys()>
pub fn RemoteControlClient_MetadataEditor::editable_keys(
  self : RemoteControlClient_MetadataEditor,
) -> @JniRuntime.JIntArray? {
  self.as_media_metadata_editor().editable_keys()
}

///|
/// Returns the long value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getLong(int,%20long)>
pub fn RemoteControlClient_MetadataEditor::get_long(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  default_value : Int64,
) -> Int64 {
  self.as_media_metadata_editor().get_long(key, default_value)
}

///|
/// Returns the `String` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getString(int,%20java.lang.String)>
pub fn RemoteControlClient_MetadataEditor::get_string(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  default_value : String,
) -> String? {
  self.as_media_metadata_editor().get_string(key, default_value)
}

///|
/// Returns the `Bitmap` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteControlClient_MetadataEditor::get_bitmap(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  default_value : T,
) -> @AndroidGraphics.Bitmap? {
  self.as_media_metadata_editor().get_bitmap(key, default_value)
}

///|
/// Returns an object representation of the value for the key
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteControlClient_MetadataEditor::get_object(
  self : RemoteControlClient_MetadataEditor,
  key : Int32,
  default_value : T,
) -> @JavaLang.Object? {
  self.as_media_metadata_editor().get_object(key, default_value)
}
