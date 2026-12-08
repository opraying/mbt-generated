///|
/// A tab has a tab indicator, content, and a tag that is used to keep track of it.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec>
/// java: android.widget.TabHost$TabSpec
pub struct TabHost_TabSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabHost_TabSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabHost_TabSpec with fn from_jobject(obj) {
  TabHost_TabSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabHost_TabSpec with fn static_class_name() {
  Some(b"android/widget/TabHost$TabSpec")
}

///|
pub impl Eq for TabHost_TabSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabHost_TabSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabHost_TabSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabHost_TabSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabHost_TabSpec with Eq::{equal, not_equal}

///|
pub extend TabHost_TabSpec with Hash::{hash_combine, hash}

///|
pub extend TabHost_TabSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for TabHost_TabSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabHost_TabSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabHost_TabSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabHost_TabSpec {
  fn as_tab_host_tab_spec(Self) -> TabHost_TabSpec
}

///|
pub impl IsTabHost_TabSpec for TabHost_TabSpec with fn as_tab_host_tab_spec(
  self,
) {
  self
}

///|
pub extend TabHost_TabSpec with IsTabHost_TabSpec::{as_tab_host_tab_spec}

///|
pub impl @JavaLang.IsObject for TabHost_TabSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabHost_TabSpec with @JavaLang.IsObject::{as_object}

///|
let m_tab_host_tab_spec__set_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setContent", b"(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify an intent to use to launch an activity as the tab content.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setContent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TabHost_TabSpec::set_content(
  self : TabHost_TabSpec,
  intent : T,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_content.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__set_content_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setContent", b"(I)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify the id of the view that should be used as the content of the tab.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setContent(int)>
pub fn TabHost_TabSpec::set_content_int(
  self : TabHost_TabSpec,
  view_id : Int32,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_content_int.invoke_obj_i32(
    self.0,
    view_id,
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__set_content_tab_content_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setContent", b"(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify a `android.widget.TabHost.TabContentFactory` to use to create the content of the tab.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setContent(android.widget.TabHost.TabContentFactory)>
pub fn[T : IsTabHost_TabContentFactory] TabHost_TabSpec::set_content_tab_content_factory(
  self : TabHost_TabSpec,
  content_factory : T,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_content_tab_content_factory.invoke_obj_obj(
    self.0,
    content_factory.as_tab_host_tab_content_factory().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__set_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setIndicator", b"(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify a label as the tab indicator.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setIndicator(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TabHost_TabSpec::set_indicator(
  self : TabHost_TabSpec,
  label : T,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_indicator.invoke_obj_obj(
    self.0,
    label.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__set_indicator_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setIndicator", b"(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify a label and icon as the tab indicator.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setIndicator(java.lang.CharSequence,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidGraphicsDrawable.IsDrawable] TabHost_TabSpec::set_indicator_drawable(
  self : TabHost_TabSpec,
  label : T0,
  icon : T1,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_indicator_drawable.invoke_obj_obj_obj(
    self.0,
    label.to_char_sequence(),
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__set_indicator_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"setIndicator", b"(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;",
  false,
)

///|
/// Specify a view as the tab indicator.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#setIndicator(android.view.View)>
pub fn[T : @AndroidView.IsView] TabHost_TabSpec::set_indicator_view(
  self : TabHost_TabSpec,
  view : T,
) -> TabHost_TabSpec? {
  let value = m_tab_host_tab_spec__set_indicator_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TabHost_TabSpec::from_jobject(obj))
  }
}

///|
let m_tab_host_tab_spec__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TabHost$TabSpec", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Returns the tag for this tab specification.
/// Docs: <https://developer.android.com/reference/android/widget/TabHost.TabSpec#getTag()>
pub fn TabHost_TabSpec::tag(self : TabHost_TabSpec) -> String {
  let value = m_tab_host_tab_spec__tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TabHost_TabSpec::cast(
  obj : T,
) -> TabHost_TabSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
