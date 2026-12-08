///|
/// Interface used to control the instantiation of `Fragment` instances.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentFactory>
/// java: androidx.fragment.app.FragmentFactory
pub struct FragmentFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentFactory with fn from_jobject(obj) {
  FragmentFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentFactory with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentFactory")
}

///|
pub impl Eq for FragmentFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentFactory with Eq::{equal, not_equal}

///|
pub extend FragmentFactory with Hash::{hash_combine, hash}

///|
pub extend FragmentFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentFactory {
  fn as_fragment_factory(Self) -> FragmentFactory
}

///|
pub impl IsFragmentFactory for FragmentFactory with fn as_fragment_factory(self) {
  self
}

///|
pub extend FragmentFactory with IsFragmentFactory::{as_fragment_factory}

///|
pub impl @JavaLang.IsObject for FragmentFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentFactory with @JavaLang.IsObject::{as_object}

///|
let m_fragment_factory__instantiate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentFactory", b"instantiate", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Create a new instance of a Fragment with the given class name.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentFactory#instantiate(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] FragmentFactory::instantiate(
  self : FragmentFactory,
  class_loader : T,
  class_name : String,
) -> Fragment? {
  let args = m_fragment_factory__instantiate.borrow_args(2)
  let held0 = class_loader.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_fragment_factory__instantiate.invoke_obj(self.0, args)
  args.drop_locals()
  m_fragment_factory__instantiate.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Fragment::from_jobject(obj))
  }
}

///|
let m_fragment_factory__load_fragment_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentFactory", b"loadFragmentClass", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;",
  true,
)

///|
/// Parse a Fragment Class from the given class name.
/// signature: (Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class<+Landroidx/fragment/app/Fragment;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentFactory#loadFragmentClass(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] FragmentFactory::load_fragment_class(
  class_loader : T,
  class_name : String,
) -> @JavaLang.Class[Fragment]? {
  let args = m_fragment_factory__load_fragment_class.borrow_args(2)
  let held0 = class_loader.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_fragment_factory__load_fragment_class.invoke_static_obj(args)
  args.drop_locals()
  m_fragment_factory__load_fragment_class.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_fragment_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentFactory#FragmentFactory()>
pub fn FragmentFactory::new() -> FragmentFactory {
  let made = m_fragment_factory__new.invoke_new_0()
  match made {
    Some(obj) => FragmentFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentFactory::cast(
  obj : T,
) -> FragmentFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
