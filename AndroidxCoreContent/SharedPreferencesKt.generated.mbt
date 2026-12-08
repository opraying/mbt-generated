///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesKt>
/// java: androidx.core.content.SharedPreferencesKt
pub struct SharedPreferencesKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesKt with fn from_jobject(
  obj,
) {
  SharedPreferencesKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesKt with fn static_class_name() {
  Some(b"androidx/core/content/SharedPreferencesKt")
}

///|
pub impl Eq for SharedPreferencesKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferencesKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferencesKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferencesKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferencesKt with Eq::{equal, not_equal}

///|
pub extend SharedPreferencesKt with Hash::{hash_combine, hash}

///|
pub extend SharedPreferencesKt with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedPreferencesKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SharedPreferencesKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferencesKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedPreferencesKt {
  fn as_shared_preferences_kt(Self) -> SharedPreferencesKt
}

///|
pub impl IsSharedPreferencesKt for SharedPreferencesKt with fn as_shared_preferences_kt(
  self,
) {
  self
}

///|
pub extend SharedPreferencesKt with IsSharedPreferencesKt::{
  as_shared_preferences_kt,
}

///|
pub impl @JavaLang.IsObject for SharedPreferencesKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferencesKt with @JavaLang.IsObject::{as_object}

///|
let m_shared_preferences_kt__edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/SharedPreferencesKt", b"edit", b"(Landroid/content/SharedPreferences;ZLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/content/SharedPreferences;ZLkotlin/jvm/functions/Function1<-Landroid/content/SharedPreferences$Editor;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesKt#edit(android.content.SharedPreferences,%20boolean,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidContent.IsSharedPreferences,
  T2 : @KotlinJvmFunctions.IsFunction1,
] SharedPreferencesKt::edit(
  receiver : T0,
  commit : Bool,
  action : T2,
) -> Unit {
  let args = m_shared_preferences_kt__edit.borrow_args(3)
  let held0 = receiver.as_shared_preferences().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, commit)
  let held2 = action.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_shared_preferences_kt__edit.invoke_static_void(args)
  m_shared_preferences_kt__edit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferencesKt::cast(
  obj : T,
) -> SharedPreferencesKt? {
  @JniRuntime.cast(obj.as_jobject())
}
