///|
/// Interface used for modifying values in a `SharedPreferences` object.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor>
/// java: android.content.SharedPreferences$Editor
pub struct SharedPreferences_Editor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_Editor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_Editor with fn from_jobject(
  obj,
) {
  SharedPreferences_Editor(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_Editor with fn static_class_name() {
  Some(b"android/content/SharedPreferences$Editor")
}

///|
pub impl Eq for SharedPreferences_Editor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferences_Editor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferences_Editor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferences_Editor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferences_Editor with Eq::{equal, not_equal}

///|
pub extend SharedPreferences_Editor with Hash::{hash_combine, hash}

///|
pub extend SharedPreferences_Editor with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedPreferences_Editor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SharedPreferences_Editor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferences_Editor with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedPreferences_Editor {
  fn as_shared_preferences_editor(Self) -> SharedPreferences_Editor
}

///|
pub impl IsSharedPreferences_Editor for SharedPreferences_Editor with fn as_shared_preferences_editor(
  self,
) {
  self
}

///|
pub extend SharedPreferences_Editor with IsSharedPreferences_Editor::{
  as_shared_preferences_editor,
}

///|
pub impl @JavaLang.IsObject for SharedPreferences_Editor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferences_Editor with @JavaLang.IsObject::{as_object}

///|
let m_shared_preferences_editor__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"apply", b"()V", false,
)

///|
/// Commit your preferences changes back from this Editor to the `SharedPreferences` object it is editing.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#apply()>
pub fn SharedPreferences_Editor::apply(self : SharedPreferences_Editor) -> Unit {
  m_shared_preferences_editor__apply.invoke_void_0(self.0)
}

///|
let m_shared_preferences_editor__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"clear", b"()Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Mark in the editor to remove all values from the preferences.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#clear()>
pub fn SharedPreferences_Editor::clear(
  self : SharedPreferences_Editor,
) -> SharedPreferences_Editor {
  let value = m_shared_preferences_editor__clear.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"commit", b"()Z", false,
)

///|
/// Commit your preferences changes back from this Editor to the `SharedPreferences` object it is editing.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#commit()>
pub fn SharedPreferences_Editor::commit(
  self : SharedPreferences_Editor,
) -> Bool {
  let value = m_shared_preferences_editor__commit.invoke_bool_0(self.0)
  value
}

///|
let m_shared_preferences_editor__put_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putBoolean", b"(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set a boolean value in the preferences editor, to be written back once `#commit` or `#apply` are called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putBoolean(java.lang.String,%20boolean)>
pub fn SharedPreferences_Editor::put_boolean(
  self : SharedPreferences_Editor,
  key : String,
  value : Bool,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, value)
  let value = m_shared_preferences_editor__put_boolean.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__put_boolean.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putFloat", b"(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set a float value in the preferences editor, to be written back once `#commit` or `#apply` are called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putFloat(java.lang.String,%20float)>
pub fn SharedPreferences_Editor::put_float(
  self : SharedPreferences_Editor,
  key : String,
  value : Float,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, value)
  let value = m_shared_preferences_editor__put_float.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__put_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putInt", b"(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set an int value in the preferences editor, to be written back once `#commit` or `#apply` are called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putInt(java.lang.String,%20int)>
pub fn SharedPreferences_Editor::put_int(
  self : SharedPreferences_Editor,
  key : String,
  value : Int32,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, value)
  let value = m_shared_preferences_editor__put_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__put_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putLong", b"(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set a long value in the preferences editor, to be written back once `#commit` or `#apply` are called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putLong(java.lang.String,%20long)>
pub fn SharedPreferences_Editor::put_long(
  self : SharedPreferences_Editor,
  key : String,
  value : Int64,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, value)
  let value = m_shared_preferences_editor__put_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__put_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putString", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set a String value in the preferences editor, to be written back once `#commit` or `#apply` are called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putString(java.lang.String,%20java.lang.String)>
pub fn SharedPreferences_Editor::put_string(
  self : SharedPreferences_Editor,
  key : String,
  value : String?,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, value)
  let value = m_shared_preferences_editor__put_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__put_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__put_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"putStringSet", b"(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Set a set of String values in the preferences editor, to be written back once `#commit` or `#apply` is called.
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)Landroid/content/SharedPreferences$Editor;
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#putStringSet(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SharedPreferences_Editor::put_string_set(
  self : SharedPreferences_Editor,
  key : String,
  values : T?,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__put_string_set.borrow_args(2)
  args.set_string(0, key)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_shared_preferences_editor__put_string_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_shared_preferences_editor__put_string_set.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
let m_shared_preferences_editor__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$Editor", b"remove", b"(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;",
  false,
)

///|
/// Mark in the editor that a preference value should be removed, which will be done in the actual preferences once `#commit` is called.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.Editor#remove(java.lang.String)>
pub fn SharedPreferences_Editor::remove(
  self : SharedPreferences_Editor,
  key : String,
) -> SharedPreferences_Editor {
  let args = m_shared_preferences_editor__remove.borrow_args(1)
  args.set_string(0, key)
  let value = m_shared_preferences_editor__remove.invoke_obj(self.0, args)
  args.drop_locals()
  m_shared_preferences_editor__remove.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences_Editor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences_Editor::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferences_Editor::cast(
  obj : T,
) -> SharedPreferences_Editor? {
  @JniRuntime.cast(obj.as_jobject())
}
