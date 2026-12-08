///|
/// Helper for accessing features in `Context`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat>
/// java: androidx.core.content.ContextCompat
pub struct ContextCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextCompat with fn from_jobject(obj) {
  ContextCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextCompat with fn static_class_name() {
  Some(b"androidx/core/content/ContextCompat")
}

///|
pub impl Eq for ContextCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextCompat with Eq::{equal, not_equal}

///|
pub extend ContextCompat with Hash::{hash_combine, hash}

///|
pub extend ContextCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContextCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextCompat {
  fn as_context_compat(Self) -> ContextCompat
}

///|
pub impl IsContextCompat for ContextCompat with fn as_context_compat(self) {
  self
}

///|
pub extend ContextCompat with IsContextCompat::{as_context_compat}

///|
pub impl @JavaLang.IsObject for ContextCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#RECEIVER_EXPORTED>
pub const ContextCompat_RECEIVER_EXPORTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#RECEIVER_NOT_EXPORTED>
pub const ContextCompat_RECEIVER_NOT_EXPORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#RECEIVER_VISIBLE_TO_INSTANT_APPS>
pub const ContextCompat_RECEIVER_VISIBLE_TO_INSTANT_APPS : Int32 = 1

///|
let m_context_compat__check_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"checkSelfPermission", b"(Landroid/content/Context;Ljava/lang/String;)I",
  true,
)

///|
/// Determine whether you have been granted a particular permission.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#checkSelfPermission(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::check_self_permission(
  context : T,
  permission : String,
) -> Int32 {
  let args = m_context_compat__check_self_permission.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  let value = m_context_compat__check_self_permission.invoke_static_i32(args)
  args.drop_locals()
  m_context_compat__check_self_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_compat__create_attribution_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"createAttributionContext", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;",
  true,
)

///|
/// Return a new Context object for the current Context but attribute to a different tag.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#createAttributionContext(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::create_attribution_context(
  context : T,
  attribution_tag : String?,
) -> @AndroidContent.Context {
  let args = m_context_compat__create_attribution_context.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, attribution_tag)
  let value = m_context_compat__create_attribution_context.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_context_compat__create_attribution_context.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_context_compat__create_device_protected_storage_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"createDeviceProtectedStorageContext",
  b"(Landroid/content/Context;)Landroid/content/Context;", true,
)

///|
/// Return a new Context object for the current Context but whose storage APIs are backed by device-protected storage.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#createDeviceProtectedStorageContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::create_device_protected_storage_context(
  context : T,
) -> @AndroidContent.Context? {
  let value = m_context_compat__create_device_protected_storage_context.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_context_compat__get_attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getAttributionTag", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Attribution can be used in complex apps to logically separate parts of the app.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getAttributionTag(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_attribution_tag(
  context : T,
) -> String? {
  let value = m_context_compat__get_attribution_tag.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_context_compat__get_code_cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getCodeCacheDir", b"(Landroid/content/Context;)Ljava/io/File;",
  true,
)

///|
/// Returns the absolute path to the application specific cache directory on the filesystem designed for storing cached code.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getCodeCacheDir(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_code_cache_dir(
  context : T,
) -> @JavaIo.File {
  let value = m_context_compat__get_code_cache_dir.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_context_compat__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getColor", b"(Landroid/content/Context;I)I",
  true,
)

///|
/// Returns a color associated with a particular resource ID
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getColor(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_color(
  context : T,
  id : Int32,
) -> Int32 {
  let args = m_context_compat__get_color.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_context_compat__get_color.invoke_static_i32(args)
  m_context_compat__get_color.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_compat__get_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getColorStateList", b"(Landroid/content/Context;I)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Returns a color state list associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getColorStateList(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_color_state_list(
  context : T,
  id : Int32,
) -> @AndroidContentRes.ColorStateList? {
  let args = m_context_compat__get_color_state_list.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_context_compat__get_color_state_list.invoke_static_obj(args)
  m_context_compat__get_color_state_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_context_compat__get_context_for_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getContextForLanguage", b"(Landroid/content/Context;)Landroid/content/Context;",
  true,
)

///|
/// Gets the context which respects the per-app locales locale.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getContextForLanguage(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_context_for_language(
  context : T,
) -> @AndroidContent.Context {
  let value = m_context_compat__get_context_for_language.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_context_compat__get_data_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getDataDir", b"(Landroid/content/Context;)Ljava/io/File;",
  true,
)

///|
/// Returns the absolute path to the directory on the filesystem where all private files belonging to this app are stored.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getDataDir(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_data_dir(
  context : T,
) -> @JavaIo.File? {
  let value = m_context_compat__get_data_dir.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_compat__get_display_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getDisplayOrDefault", b"(Landroid/content/Context;)Landroid/view/Display;",
  true,
)

///|
/// Get the display this context is associated with or the `Display#DEFAULT_DISPLAY default display` as the fallback if the context is not associated with any `Display`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getDisplayOrDefault(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_display_or_default(
  context : T,
) -> @AndroidView.Display {
  let value = m_context_compat__get_display_or_default.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Display::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Display::from_jobject(obj)
  }
}

///|
let m_context_compat__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getDrawable", b"(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Returns a drawable object associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getDrawable(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_drawable(
  context : T,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_context_compat__get_drawable.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_context_compat__get_drawable.invoke_static_obj(args)
  m_context_compat__get_drawable.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context_compat__get_external_cache_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getExternalCacheDirs", b"(Landroid/content/Context;)[Ljava/io/File;",
  true,
)

///|
/// Returns absolute paths to application-specific directories on all external storage devices where the application can place cache files it owns.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getExternalCacheDirs(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_external_cache_dirs(
  context : T,
) -> @JniRuntime.JObjectArray[@JavaIo.File] {
  let value = m_context_compat__get_external_cache_dirs.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_context_compat__get_external_files_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getExternalFilesDirs", b"(Landroid/content/Context;Ljava/lang/String;)[Ljava/io/File;",
  true,
)

///|
/// Returns absolute paths to application-specific directories on all external storage devices where the application can place persistent files it owns.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getExternalFilesDirs(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_external_files_dirs(
  context : T,
  type_ : String?,
) -> @JniRuntime.JObjectArray[@JavaIo.File] {
  let args = m_context_compat__get_external_files_dirs.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, type_)
  let value = m_context_compat__get_external_files_dirs.invoke_static_obj(args)
  args.drop_locals()
  m_context_compat__get_external_files_dirs.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_context_compat__get_main_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getMainExecutor", b"(Landroid/content/Context;)Ljava/util/concurrent/Executor;",
  true,
)

///|
/// Return an `Executor` that will run enqueued tasks on the main thread associated with this context.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getMainExecutor(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_main_executor(
  context : T,
) -> @JavaUtilConcurrent.Executor {
  let value = m_context_compat__get_main_executor.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_context_compat__get_no_backup_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getNoBackupFilesDir", b"(Landroid/content/Context;)Ljava/io/File;",
  true,
)

///|
/// Returns the absolute path to the directory on the filesystem similar to `Context#getFilesDir()`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getNoBackupFilesDir(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_no_backup_files_dir(
  context : T,
) -> @JavaIo.File? {
  let value = m_context_compat__get_no_backup_files_dir.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_compat__get_obb_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getObbDirs", b"(Landroid/content/Context;)[Ljava/io/File;",
  true,
)

///|
/// Returns absolute paths to application-specific directories on all external storage devices where the application's OBB files (if there are any) can be found.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getObbDirs(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_obb_dirs(
  context : T,
) -> @JniRuntime.JObjectArray[@JavaIo.File] {
  let value = m_context_compat__get_obb_dirs.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_context_compat__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getString", b"(Landroid/content/Context;I)Ljava/lang/String;",
  true,
)

///|
/// Gets the resource string that also respects the per-app locales.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getString(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::get_string(
  context : T,
  res_id : Int32,
) -> String {
  let args = m_context_compat__get_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_context_compat__get_string.invoke_static_string(args)
  m_context_compat__get_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_context_compat__get_system_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getSystemService", b"(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;",
  true,
)

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Landroid/content/Context;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getSystemService(android.content.Context,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidContent.IsContext] ContextCompat::get_system_service(
  context : W,
  service_class : @JavaLang.Class[T],
) -> T? {
  let args = m_context_compat__get_system_service.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service_class.as_jobject()
  args.set_obj(1, held1)
  let value = m_context_compat__get_system_service.invoke_static_obj(args)
  m_context_compat__get_system_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_context_compat__get_system_service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"getSystemServiceName", b"(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/String;",
  true,
)

///|
/// Gets the name of the system-level service that is represented by the specified class.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#getSystemServiceName(android.content.Context,%20java.lang.Class)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsClass] ContextCompat::get_system_service_name(
  context : T0,
  service_class : T1,
) -> String? {
  let args = m_context_compat__get_system_service_name.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service_class.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_context_compat__get_system_service_name.invoke_static_string(
    args,
  )
  m_context_compat__get_system_service_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_context_compat__is_device_protected_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"isDeviceProtectedStorage", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Indicates if the storage APIs of this Context are backed by device-encrypted storage.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#isDeviceProtectedStorage(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ContextCompat::is_device_protected_storage(
  context : T,
) -> Bool {
  let value = m_context_compat__is_device_protected_storage.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_context_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"<init>", b"()V", false,
)

///|
/// This class should not be instantiated, but the constructor must be visible for the class to be extended (ex.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#ContextCompat()>
pub fn ContextCompat::new() -> ContextCompat {
  let made = m_context_compat__new.invoke_new_0()
  match made {
    Some(obj) => ContextCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContextCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_context_compat__register_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"registerReceiver", b"(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;",
  true,
)

///|
/// Register a broadcast receiver.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#registerReceiver(android.content.Context,%20android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidContent.IsIntentFilter,
] ContextCompat::register_receiver(
  context : T0,
  receiver : T1?,
  filter : T2,
  flags : Int32,
) -> @AndroidContent.Intent? {
  let args = m_context_compat__register_receiver.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = filter.as_intent_filter().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_context_compat__register_receiver.invoke_static_obj(args)
  m_context_compat__register_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_context_compat__register_receiver_string_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"registerReceiver", b"(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;",
  true,
)

///|
/// Register a broadcast receiver.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#registerReceiver(android.content.Context,%20android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidContent.IsIntentFilter,
  T4 : @AndroidOs.IsHandler,
] ContextCompat::register_receiver_string_handler_int(
  context : T0,
  receiver : T1?,
  filter : T2,
  broadcast_permission : String?,
  scheduler : T4?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  let args = m_context_compat__register_receiver_string_handler_int.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = filter.as_intent_filter().as_jobject()
  args.set_obj(2, held2)
  args.set_string_opt(3, broadcast_permission)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, flags)
  let value = m_context_compat__register_receiver_string_handler_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_context_compat__register_receiver_string_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_context_compat__start_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"startActivities", b"(Landroid/content/Context;[Landroid/content/Intent;)Z",
  true,
)

///|
/// Start a set of activities as a synthesized task stack, if able.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#startActivities(android.content.Context,%20android.content.Intent[])>
pub fn[T : @AndroidContent.IsContext] ContextCompat::start_activities(
  context : T,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Bool {
  let args = m_context_compat__start_activities.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intents.as_jobject()
  args.set_obj(1, held1)
  let value = m_context_compat__start_activities.invoke_static_bool(args)
  m_context_compat__start_activities.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_context_compat__start_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"startActivities", b"(Landroid/content/Context;[Landroid/content/Intent;Landroid/os/Bundle;)Z",
  true,
)

///|
/// Start a set of activities as a synthesized task stack, if able.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#startActivities(android.content.Context,%20android.content.Intent[],%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsBundle] ContextCompat::start_activities_bundle(
  context : T0,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T2?,
) -> Bool {
  let args = m_context_compat__start_activities_bundle.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intents.as_jobject()
  args.set_obj(1, held1)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_context_compat__start_activities_bundle.invoke_static_bool(args)
  m_context_compat__start_activities_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_context_compat__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"startActivity", b"(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V",
  true,
)

///|
/// Start an activity with additional launch information, if able.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#startActivity(android.content.Context,%20android.content.Intent,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
] ContextCompat::start_activity(
  context : T0,
  intent : T1,
  options : T2?,
) -> Unit {
  let args = m_context_compat__start_activity.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_context_compat__start_activity.invoke_static_void(args)
  m_context_compat__start_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_context_compat__start_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextCompat", b"startForegroundService", b"(Landroid/content/Context;Landroid/content/Intent;)V",
  true,
)

///|
/// startForegroundService() was introduced in O, just call startService for before O.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextCompat#startForegroundService(android.content.Context,%20android.content.Intent)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsIntent] ContextCompat::start_foreground_service(
  context : T0,
  intent : T1,
) -> Unit {
  let args = m_context_compat__start_foreground_service.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  m_context_compat__start_foreground_service.invoke_static_void(args)
  m_context_compat__start_foreground_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextCompat::cast(
  obj : T,
) -> ContextCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
