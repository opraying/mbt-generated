///|
/// Makes the content of a tab when it is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabContentFactory>
/// java: android.widget.TabHost$TabContentFactory
pub struct TabHost_TabContentFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabHost_TabContentFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabHost_TabContentFactory with fn from_jobject(
  obj,
) {
  TabHost_TabContentFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabHost_TabContentFactory with fn static_class_name() {
  Some(b"android/widget/TabHost$TabContentFactory")
}

///|
pub impl Eq for TabHost_TabContentFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabHost_TabContentFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabHost_TabContentFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabHost_TabContentFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabHost_TabContentFactory with Eq::{equal, not_equal}

///|
pub extend TabHost_TabContentFactory with Hash::{hash_combine, hash}

///|
pub extend TabHost_TabContentFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for TabHost_TabContentFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabHost_TabContentFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabHost_TabContentFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabHost_TabContentFactory {
  fn as_tab_host_tab_content_factory(Self) -> TabHost_TabContentFactory
}

///|
pub impl IsTabHost_TabContentFactory for TabHost_TabContentFactory with fn as_tab_host_tab_content_factory(
  self,
) {
  self
}

///|
pub extend TabHost_TabContentFactory with IsTabHost_TabContentFactory::{
  as_tab_host_tab_content_factory,
}

///|
pub impl @JavaLang.IsObject for TabHost_TabContentFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabHost_TabContentFactory with @JavaLang.IsObject::{as_object}

///|
let m_tab_host_tab_content_factory__create_tab_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabContentFactory", b"createTabContent", b"(Ljava/lang/String;)Landroid/view/View;",
  false,
)

///|
/// Callback to make the tab contents
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabContentFactory#createTabContent(java.lang.String)>
pub fn TabHost_TabContentFactory::create_tab_content(
  self : TabHost_TabContentFactory,
  tag : String,
) -> @AndroidView.View? {
  let args = m_tab_host_tab_content_factory__create_tab_content.borrow_args(1)
  args.set_string(0, tag)
  let value = m_tab_host_tab_content_factory__create_tab_content.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tab_host_tab_content_factory__create_tab_content.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TabHost_TabContentFactory::cast(
  obj : T,
) -> TabHost_TabContentFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.TabHost$TabContentFactory.createTabContent`.
pub fn TabHost_TabContentFactory::implement(
  create_tab_content : (String?) -> @AndroidView.View? raise?,
) -> TabHost_TabContentFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/TabHost$TabContentFactory"],
    (__sig, __args) => {
      if __sig == "createTabContent(Ljava/lang/String;)Landroid/view/View;" &&
        __args.length() >= 1 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        match create_tab_content(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  TabHost_TabContentFactory::from_jobject(__proxy)
}
