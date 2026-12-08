///|
/// Helper class to manage storage of locales in app's persistent files.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLocalesStorageHelper>
/// java: androidx.core.app.AppLocalesStorageHelper
pub struct AppLocalesStorageHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppLocalesStorageHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppLocalesStorageHelper with fn from_jobject(
  obj,
) {
  AppLocalesStorageHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppLocalesStorageHelper with fn static_class_name() {
  Some(b"androidx/core/app/AppLocalesStorageHelper")
}

///|
pub impl Eq for AppLocalesStorageHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppLocalesStorageHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppLocalesStorageHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppLocalesStorageHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppLocalesStorageHelper with Eq::{equal, not_equal}

///|
pub extend AppLocalesStorageHelper with Hash::{hash_combine, hash}

///|
pub extend AppLocalesStorageHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for AppLocalesStorageHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppLocalesStorageHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppLocalesStorageHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppLocalesStorageHelper {
  fn as_app_locales_storage_helper(Self) -> AppLocalesStorageHelper
}

///|
pub impl IsAppLocalesStorageHelper for AppLocalesStorageHelper with fn as_app_locales_storage_helper(
  self,
) {
  self
}

///|
pub extend AppLocalesStorageHelper with IsAppLocalesStorageHelper::{
  as_app_locales_storage_helper,
}

///|
pub impl @JavaLang.IsObject for AppLocalesStorageHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppLocalesStorageHelper with @JavaLang.IsObject::{as_object}

///|
let m_app_locales_storage_helper__persist_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppLocalesStorageHelper", b"persistLocales", b"(Landroid/content/Context;Ljava/lang/String;)V",
  true,
)

///|
/// Stores the provided locales in internal app file, using the application context.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLocalesStorageHelper#persistLocales(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppLocalesStorageHelper::persist_locales(
  context : T,
  locales : String,
) -> Unit {
  let args = m_app_locales_storage_helper__persist_locales.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, locales)
  m_app_locales_storage_helper__persist_locales.invoke_static_void(args)
  args.drop_locals()
  m_app_locales_storage_helper__persist_locales.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_app_locales_storage_helper__read_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppLocalesStorageHelper", b"readLocales", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Returns app locales after reading from storage, fetched using the application context.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLocalesStorageHelper#readLocales(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppLocalesStorageHelper::read_locales(
  context : T,
) -> String {
  let value = m_app_locales_storage_helper__read_locales.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AppLocalesStorageHelper::cast(
  obj : T,
) -> AppLocalesStorageHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
