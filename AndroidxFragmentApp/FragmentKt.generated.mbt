///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentKt>
/// java: androidx.fragment.app.FragmentKt
pub struct FragmentKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentKt with fn from_jobject(obj) {
  FragmentKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentKt with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentKt")
}

///|
pub impl Eq for FragmentKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentKt with Eq::{equal, not_equal}

///|
pub extend FragmentKt with Hash::{hash_combine, hash}

///|
pub extend FragmentKt with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentKt with fn to_repr(self) {
  @debug.Repr::opaque_("FragmentKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FragmentKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentKt {
  fn as_fragment_kt(Self) -> FragmentKt
}

///|
pub impl IsFragmentKt for FragmentKt with fn as_fragment_kt(self) {
  self
}

///|
pub extend FragmentKt with IsFragmentKt::{as_fragment_kt}

///|
pub impl @JavaLang.IsObject for FragmentKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentKt with @JavaLang.IsObject::{as_object}

///|
let m_fragment_kt__clear_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentKt", b"clearFragmentResult", b"(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentKt#clearFragmentResult(androidx.fragment.app.Fragment,%20java.lang.String)>
pub fn[T : IsFragment] FragmentKt::clear_fragment_result(
  receiver : T,
  request_key : String,
) -> Unit {
  let args = m_fragment_kt__clear_fragment_result.borrow_args(2)
  let held0 = receiver.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, request_key)
  m_fragment_kt__clear_fragment_result.invoke_static_void(args)
  args.drop_locals()
  m_fragment_kt__clear_fragment_result.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_kt__clear_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentKt", b"clearFragmentResultListener", b"(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentKt#clearFragmentResultListener(androidx.fragment.app.Fragment,%20java.lang.String)>
pub fn[T : IsFragment] FragmentKt::clear_fragment_result_listener(
  receiver : T,
  request_key : String,
) -> Unit {
  let args = m_fragment_kt__clear_fragment_result_listener.borrow_args(2)
  let held0 = receiver.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, request_key)
  m_fragment_kt__clear_fragment_result_listener.invoke_static_void(args)
  args.drop_locals()
  m_fragment_kt__clear_fragment_result_listener.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_fragment_kt__set_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentKt", b"setFragmentResult", b"(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/os/Bundle;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentKt#setFragmentResult(androidx.fragment.app.Fragment,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsFragment, T2 : @AndroidOs.IsBundle] FragmentKt::set_fragment_result(
  receiver : T0,
  request_key : String,
  result : T2,
) -> Unit {
  let args = m_fragment_kt__set_fragment_result.borrow_args(3)
  let held0 = receiver.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, request_key)
  let held2 = result.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_fragment_kt__set_fragment_result.invoke_static_void(args)
  args.drop_locals()
  m_fragment_kt__set_fragment_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_kt__set_fragment_result_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentKt", b"setFragmentResultListener", b"(Landroidx/fragment/app/Fragment;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)V",
  true,
)

///|
/// signature: (Landroidx/fragment/app/Fragment;Ljava/lang/String;Lkotlin/jvm/functions/Function2<-Ljava/lang/String;-Landroid/os/Bundle;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentKt#setFragmentResultListener(androidx.fragment.app.Fragment,%20java.lang.String,%20kotlin.jvm.functions.Function2)>
pub fn[T0 : IsFragment, T2 : @KotlinJvmFunctions.IsFunction2] FragmentKt::set_fragment_result_listener(
  receiver : T0,
  request_key : String,
  listener : T2,
) -> Unit {
  let args = m_fragment_kt__set_fragment_result_listener.borrow_args(3)
  let held0 = receiver.as_fragment().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, request_key)
  let held2 = listener.as_function2().as_jobject()
  args.set_obj(2, held2)
  m_fragment_kt__set_fragment_result_listener.invoke_static_void(args)
  args.drop_locals()
  m_fragment_kt__set_fragment_result_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentKt::cast(obj : T) -> FragmentKt? {
  @JniRuntime.cast(obj.as_jobject())
}
