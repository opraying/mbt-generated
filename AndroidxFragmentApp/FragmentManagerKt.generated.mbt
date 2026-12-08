///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManagerKt>
/// java: androidx.fragment.app.FragmentManagerKt
pub struct FragmentManagerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentManagerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentManagerKt with fn from_jobject(obj) {
  FragmentManagerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentManagerKt with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentManagerKt")
}

///|
pub impl Eq for FragmentManagerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentManagerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentManagerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentManagerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentManagerKt with Eq::{equal, not_equal}

///|
pub extend FragmentManagerKt with Hash::{hash_combine, hash}

///|
pub extend FragmentManagerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentManagerKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentManagerKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentManagerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentManagerKt {
  fn as_fragment_manager_kt(Self) -> FragmentManagerKt
}

///|
pub impl IsFragmentManagerKt for FragmentManagerKt with fn as_fragment_manager_kt(
  self,
) {
  self
}

///|
pub extend FragmentManagerKt with IsFragmentManagerKt::{as_fragment_manager_kt}

///|
pub impl @JavaLang.IsObject for FragmentManagerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManagerKt with @JavaLang.IsObject::{as_object}

///|
let m_fragment_manager_kt__commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManagerKt", b"commit", b"(Landroidx/fragment/app/FragmentManager;ZLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroidx/fragment/app/FragmentManager;ZLkotlin/jvm/functions/Function1<-Landroidx/fragment/app/FragmentTransaction;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManagerKt#commit(androidx.fragment.app.FragmentManager,%20boolean,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : IsFragmentManager, T2 : @KotlinJvmFunctions.IsFunction1] FragmentManagerKt::commit(
  receiver : T0,
  allow_state_loss : Bool,
  body : T2,
) -> Unit {
  let args = m_fragment_manager_kt__commit.borrow_args(3)
  let held0 = receiver.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, allow_state_loss)
  let held2 = body.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_kt__commit.invoke_static_void(args)
  m_fragment_manager_kt__commit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_manager_kt__commit_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManagerKt", b"commitNow", b"(Landroidx/fragment/app/FragmentManager;ZLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroidx/fragment/app/FragmentManager;ZLkotlin/jvm/functions/Function1<-Landroidx/fragment/app/FragmentTransaction;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManagerKt#commitNow(androidx.fragment.app.FragmentManager,%20boolean,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : IsFragmentManager, T2 : @KotlinJvmFunctions.IsFunction1] FragmentManagerKt::commit_now(
  receiver : T0,
  allow_state_loss : Bool,
  body : T2,
) -> Unit {
  let args = m_fragment_manager_kt__commit_now.borrow_args(3)
  let held0 = receiver.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, allow_state_loss)
  let held2 = body.as_function1().as_jobject()
  args.set_obj(2, held2)
  m_fragment_manager_kt__commit_now.invoke_static_void(args)
  m_fragment_manager_kt__commit_now.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_fragment_manager_kt__transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentManagerKt", b"transaction", b"(Landroidx/fragment/app/FragmentManager;ZZLkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroidx/fragment/app/FragmentManager;ZZLkotlin/jvm/functions/Function1<-Landroidx/fragment/app/FragmentTransaction;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManagerKt#transaction(androidx.fragment.app.FragmentManager,%20boolean,%20boolean,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : IsFragmentManager, T3 : @KotlinJvmFunctions.IsFunction1] FragmentManagerKt::transaction(
  receiver : T0,
  now : Bool,
  allow_state_loss : Bool,
  body : T3,
) -> Unit {
  let args = m_fragment_manager_kt__transaction.borrow_args(4)
  let held0 = receiver.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, now)
  args.set_bool(2, allow_state_loss)
  let held3 = body.as_function1().as_jobject()
  args.set_obj(3, held3)
  m_fragment_manager_kt__transaction.invoke_static_void(args)
  m_fragment_manager_kt__transaction.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentManagerKt::cast(
  obj : T,
) -> FragmentManagerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
