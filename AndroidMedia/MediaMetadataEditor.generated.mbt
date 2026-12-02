/// An abstract class for editing and storing metadata that can be published by `RemoteControlClient`.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor>
/// java: android.media.MediaMetadataEditor
pub struct MediaMetadataEditor(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaMetadataEditor with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaMetadataEditor with from_jobject(obj) {
  MediaMetadataEditor(obj)
}

pub impl @JniRuntime.JavaObject for MediaMetadataEditor with static_class_name() {
  Some(b"android/media/MediaMetadataEditor")
}

pub impl Eq for MediaMetadataEditor with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaMetadataEditor with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaMetadataEditor with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaMetadataEditor with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaMetadataEditor with Eq::{equal, not_equal}

pub extend MediaMetadataEditor with Hash::{hash_combine, hash}

pub extend MediaMetadataEditor with Show::{output, to_string}

pub impl @debug.Debug for MediaMetadataEditor with to_repr(self) {
  @debug.Repr::opaque_("MediaMetadataEditor", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaMetadataEditor with @debug.Debug::{to_repr}

pub(open) trait IsMediaMetadataEditor {
  as_media_metadata_editor(Self) -> MediaMetadataEditor
}

pub impl IsMediaMetadataEditor for MediaMetadataEditor with as_media_metadata_editor(self) {
  self
}

pub extend MediaMetadataEditor with IsMediaMetadataEditor::{as_media_metadata_editor}

pub impl @JavaLang.IsObject for MediaMetadataEditor with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaMetadataEditor with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#BITMAP_KEY_ARTWORK>
pub const MediaMetadataEditor_BITMAP_KEY_ARTWORK : Int = 100

/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#RATING_KEY_BY_OTHERS>
pub const MediaMetadataEditor_RATING_KEY_BY_OTHERS : Int = 101

/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#RATING_KEY_BY_USER>
pub const MediaMetadataEditor_RATING_KEY_BY_USER : Int = 268435457

let m_media_metadata_editor__add_editable_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"addEditableKey", b"(I)V", false)
/// Flags the given key as being editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#addEditableKey(int)>
pub fn MediaMetadataEditor::add_editable_key(self : MediaMetadataEditor, key : Int) -> Unit {
  m_media_metadata_editor__add_editable_key.invoke_void_i32(self.0, key)
}

let m_media_metadata_editor__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"apply", b"()V", false)
/// Applies all of the metadata changes that have been set since the MediaMetadataEditor instance was created or since `#clear()` was called.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#apply()>
pub fn MediaMetadataEditor::apply(self : MediaMetadataEditor) -> Unit {
  m_media_metadata_editor__apply.invoke_void_0(self.0)
}

let m_media_metadata_editor__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"clear", b"()V", false)
/// Clears all the pending metadata changes set since the MediaMetadataEditor instance was created or since this method was last called.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#clear()>
pub fn MediaMetadataEditor::clear(self : MediaMetadataEditor) -> Unit {
  m_media_metadata_editor__clear.invoke_void_0(self.0)
}

let m_media_metadata_editor__editable_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"getEditableKeys", b"()[I", false)
/// Retrieves the keys flagged as editable.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getEditableKeys()>
pub fn MediaMetadataEditor::editable_keys(self : MediaMetadataEditor) -> @JniRuntime.JIntArray? {
  let value = m_media_metadata_editor__editable_keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

let m_media_metadata_editor__get_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"getBitmap", b"(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;", false)
/// Returns the `Bitmap` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] MediaMetadataEditor::get_bitmap(self : MediaMetadataEditor, key : Int, default_value : T) -> @AndroidGraphics.Bitmap? {
  let args = m_media_metadata_editor__get_bitmap.borrow_args(2)
  args.set_i32(0, key)
  let held1 = default_value.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_editor__get_bitmap.invoke_obj(self.0, args)
  m_media_metadata_editor__get_bitmap.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

let m_media_metadata_editor__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"getLong", b"(IJ)J", false)
/// Returns the long value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getLong(int,%20long)>
pub fn MediaMetadataEditor::get_long(self : MediaMetadataEditor, key : Int, default_value : Int64) -> Int64 {
  let args = m_media_metadata_editor__get_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, default_value)
  let value = m_media_metadata_editor__get_long.invoke_i64(self.0, args)
  m_media_metadata_editor__get_long.release_args()
  value
}

let m_media_metadata_editor__get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"getObject", b"(ILjava/lang/Object;)Ljava/lang/Object;", false)
/// Returns an object representation of the value for the key
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaMetadataEditor::get_object(self : MediaMetadataEditor, key : Int, default_value : T) -> @JavaLang.Object? {
  let args = m_media_metadata_editor__get_object.borrow_args(2)
  args.set_i32(0, key)
  let held1 = default_value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_editor__get_object.invoke_obj(self.0, args)
  m_media_metadata_editor__get_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_media_metadata_editor__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"getString", b"(ILjava/lang/String;)Ljava/lang/String;", false)
/// Returns the `String` value for the key.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#getString(int,%20java.lang.String)>
pub fn MediaMetadataEditor::get_string(self : MediaMetadataEditor, key : Int, default_value : String) -> String? {
  let args = m_media_metadata_editor__get_string.borrow_args(2)
  args.set_i32(0, key)
  args.set_string(1, default_value)
  let value = m_media_metadata_editor__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_media_metadata_editor__get_string.release_args()
  value
}

let m_media_metadata_editor__put_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"putBitmap", b"(ILandroid/graphics/Bitmap;)Landroid/media/MediaMetadataEditor;", false)
/// Adds image.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] MediaMetadataEditor::put_bitmap(self : MediaMetadataEditor, key : Int, bitmap : T) -> MediaMetadataEditor {
  let args = m_media_metadata_editor__put_bitmap.borrow_args(2)
  args.set_i32(0, key)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_editor__put_bitmap.invoke_obj(self.0, args)
  m_media_metadata_editor__put_bitmap.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadataEditor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadataEditor::from_jobject(obj)
  }
}

let m_media_metadata_editor__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"putLong", b"(IJ)Landroid/media/MediaMetadataEditor;", false)
/// Adds numerical information.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putLong(int,%20long)>
pub fn MediaMetadataEditor::put_long(self : MediaMetadataEditor, key : Int, value : Int64) -> MediaMetadataEditor {
  let args = m_media_metadata_editor__put_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  let value = m_media_metadata_editor__put_long.invoke_obj(self.0, args)
  m_media_metadata_editor__put_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadataEditor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadataEditor::from_jobject(obj)
  }
}

let m_media_metadata_editor__put_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"putObject", b"(ILjava/lang/Object;)Landroid/media/MediaMetadataEditor;", false)
/// Adds information stored as an instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putObject(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaMetadataEditor::put_object(self : MediaMetadataEditor, key : Int, value : T) -> MediaMetadataEditor {
  let args = m_media_metadata_editor__put_object.borrow_args(2)
  args.set_i32(0, key)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_metadata_editor__put_object.invoke_obj(self.0, args)
  m_media_metadata_editor__put_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadataEditor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadataEditor::from_jobject(obj)
  }
}

let m_media_metadata_editor__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"putString", b"(ILjava/lang/String;)Landroid/media/MediaMetadataEditor;", false)
/// Adds textual information.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#putString(int,%20java.lang.String)>
pub fn MediaMetadataEditor::put_string(self : MediaMetadataEditor, key : Int, value : String) -> MediaMetadataEditor {
  let args = m_media_metadata_editor__put_string.borrow_args(2)
  args.set_i32(0, key)
  args.set_string(1, value)
  let value = m_media_metadata_editor__put_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_metadata_editor__put_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaMetadataEditor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaMetadataEditor::from_jobject(obj)
  }
}

let m_media_metadata_editor__remove_editable_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaMetadataEditor", b"removeEditableKeys", b"()V", false)
/// Causes all metadata fields to be read-only.
/// Docs: <https://developer.android.com/reference/android/media/MediaMetadataEditor#removeEditableKeys()>
pub fn MediaMetadataEditor::remove_editable_keys(self : MediaMetadataEditor) -> Unit {
  m_media_metadata_editor__remove_editable_keys.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] MediaMetadataEditor::cast(obj : T) -> MediaMetadataEditor? {
  @JniRuntime.cast(obj.as_jobject())
}

