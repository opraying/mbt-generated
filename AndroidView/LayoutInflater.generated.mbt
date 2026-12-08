///|
/// Instantiates a layout XML file into its corresponding `android.view.View` objects.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater>
/// java: android.view.LayoutInflater
pub struct LayoutInflater(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutInflater with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater with fn from_jobject(obj) {
  LayoutInflater(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutInflater with fn static_class_name() {
  Some(b"android/view/LayoutInflater")
}

///|
pub impl Eq for LayoutInflater with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutInflater with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutInflater with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutInflater with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutInflater with Eq::{equal, not_equal}

///|
pub extend LayoutInflater with Hash::{hash_combine, hash}

///|
pub extend LayoutInflater with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutInflater with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutInflater",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutInflater with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutInflater {
  fn as_layout_inflater(Self) -> LayoutInflater
}

///|
pub impl IsLayoutInflater for LayoutInflater with fn as_layout_inflater(self) {
  self
}

///|
pub extend LayoutInflater with IsLayoutInflater::{as_layout_inflater}

///|
pub impl @JavaLang.IsObject for LayoutInflater with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutInflater with @JavaLang.IsObject::{as_object}

///|
let m_layout_inflater__clone_in_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"cloneInContext", b"(Landroid/content/Context;)Landroid/view/LayoutInflater;",
  false,
)

///|
/// Create a copy of the existing LayoutInflater object, with the copy pointing to a different Context than the original.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#cloneInContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LayoutInflater::clone_in_context(
  self : LayoutInflater,
  new_context : T,
) -> LayoutInflater? {
  let value = m_layout_inflater__clone_in_context.invoke_obj_obj(
    self.0,
    new_context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LayoutInflater::from_jobject(obj))
  }
}

///|
let m_layout_inflater__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return the context we are running in, for access to resources, class loader, etc.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#getContext()>
pub fn LayoutInflater::context(
  self : LayoutInflater,
) -> @AndroidContent.Context? {
  let value = m_layout_inflater__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_layout_inflater__create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"createView", b"(Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Low-level function for instantiating a view by name.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#createView(java.lang.String,%20java.lang.String,%20android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] LayoutInflater::create_view(
  self : LayoutInflater,
  name : String,
  prefix : String,
  attrs : T,
) -> View? raise @JniRuntime.JniError {
  let args = m_layout_inflater__create_view.borrow_args(3)
  args.set_string(0, name)
  args.set_string(1, prefix)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_layout_inflater__create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_layout_inflater__create_view.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__create_view_context_string_string_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"createView", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Low-level function for instantiating a view by name.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#createView(android.content.Context,%20java.lang.String,%20java.lang.String,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T3 : @AndroidUtil.IsAttributeSet] LayoutInflater::create_view_context_string_string_attribute_set(
  self : LayoutInflater,
  view_context : T0,
  name : String,
  prefix : String?,
  attrs : T3?,
) -> View? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_layout_inflater__create_view_context_string_string_attribute_set.borrow_args(
    4,
  )
  let held0 = view_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_string_opt(2, prefix)
  let held3 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_layout_inflater__create_view_context_string_string_attribute_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_inflater__create_view_context_string_string_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn LayoutInflater::create_view_context_string_string_attribute_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_layout_inflater__factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"getFactory", b"()Landroid/view/LayoutInflater$Factory;",
  false,
)

///|
/// Return the current `Factory` (or null).
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#getFactory()>
pub fn LayoutInflater::factory(
  self : LayoutInflater,
) -> LayoutInflater_Factory? {
  let value = m_layout_inflater__factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutInflater_Factory::from_jobject(obj))
  }
}

///|
let m_layout_inflater__factory2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"getFactory2", b"()Landroid/view/LayoutInflater$Factory2;",
  false,
)

///|
/// Return the current `Factory2`.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#getFactory2()>
pub fn LayoutInflater::factory2(
  self : LayoutInflater,
) -> LayoutInflater_Factory2? {
  let value = m_layout_inflater__factory2.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutInflater_Factory2::from_jobject(obj))
  }
}

///|
let m_layout_inflater__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"getFilter", b"()Landroid/view/LayoutInflater$Filter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#getFilter()>
pub fn LayoutInflater::filter(self : LayoutInflater) -> LayoutInflater_Filter? {
  let value = m_layout_inflater__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutInflater_Filter::from_jobject(obj))
  }
}

///|
let m_layout_inflater__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"from", b"(Landroid/content/Context;)Landroid/view/LayoutInflater;",
  true,
)

///|
/// Obtains the LayoutInflater from the given context.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#from(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LayoutInflater::from(
  context : T,
) -> LayoutInflater {
  let value = m_layout_inflater__from.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutInflater::from_jobject(obj)
  }
}

///|
let m_layout_inflater__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"inflate", b"(ILandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Inflate a new view hierarchy from the specified xml resource.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#inflate(int,%20android.view.ViewGroup)>
pub fn[T : IsViewGroup] LayoutInflater::inflate(
  self : LayoutInflater,
  resource : Int32,
  root : T?,
) -> View? {
  let held1 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  let value = m_layout_inflater__inflate.invoke_obj_i32_obj(
    self.0,
    resource,
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__inflate_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"inflate", b"(ILandroid/view/ViewGroup;Z)Landroid/view/View;",
  false,
)

///|
/// Inflate a new view hierarchy from the specified xml resource.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#inflate(int,%20android.view.ViewGroup,%20boolean)>
pub fn[T : IsViewGroup] LayoutInflater::inflate_bool(
  self : LayoutInflater,
  resource : Int32,
  root : T?,
  attach_to_root : Bool,
) -> View? {
  let args = m_layout_inflater__inflate_bool.borrow_args(3)
  args.set_i32(0, resource)
  let held1 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, attach_to_root)
  let value = m_layout_inflater__inflate_bool.invoke_obj(self.0, args)
  m_layout_inflater__inflate_bool.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__inflate_xml_pull_parser_view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"inflate", b"(Lorg/xmlpull/v1/XmlPullParser;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Inflate a new view hierarchy from the specified xml node.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#inflate(org.xmlpull.v1.XmlPullParser,%20android.view.ViewGroup)>
pub fn[T0 : @OrgXmlpullV1.IsXmlPullParser, T1 : IsViewGroup] LayoutInflater::inflate_xml_pull_parser_view_group(
  self : LayoutInflater,
  parser : T0,
  root : T1?,
) -> View? {
  let held1 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  let value = m_layout_inflater__inflate_xml_pull_parser_view_group.invoke_obj_obj_obj(
    self.0,
    parser.as_xml_pull_parser().as_jobject(),
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__inflate_xml_pull_parser_view_group_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"inflate", b"(Lorg/xmlpull/v1/XmlPullParser;Landroid/view/ViewGroup;Z)Landroid/view/View;",
  false,
)

///|
/// Inflate a new view hierarchy from the specified XML node.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#inflate(org.xmlpull.v1.XmlPullParser,%20android.view.ViewGroup,%20boolean)>
pub fn[T0 : @OrgXmlpullV1.IsXmlPullParser, T1 : IsViewGroup] LayoutInflater::inflate_xml_pull_parser_view_group_bool(
  self : LayoutInflater,
  parser : T0,
  root : T1?,
  attach_to_root : Bool,
) -> View? {
  let args = m_layout_inflater__inflate_xml_pull_parser_view_group_bool.borrow_args(
    3,
  )
  let held0 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(0, held0)
  let held1 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, attach_to_root)
  let value = m_layout_inflater__inflate_xml_pull_parser_view_group_bool.invoke_obj(
    self.0,
    args,
  )
  m_layout_inflater__inflate_xml_pull_parser_view_group_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Create a new LayoutInflater instance associated with a particular Context.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#LayoutInflater(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LayoutInflater::new(
  context : T,
) -> LayoutInflater {
  let made = m_layout_inflater__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => LayoutInflater::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_inflater__new_layout_inflater_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"<init>", b"(Landroid/view/LayoutInflater;Landroid/content/Context;)V",
  false,
)

///|
/// Create a new LayoutInflater instance that is a copy of an existing LayoutInflater, optionally with its Context changed.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#LayoutInflater(android.view.LayoutInflater,%20android.content.Context)>
pub fn[T0 : IsLayoutInflater, T1 : @AndroidContent.IsContext] LayoutInflater::new_layout_inflater_context(
  original : T0,
  new_context : T1,
) -> LayoutInflater {
  let args = m_layout_inflater__new_layout_inflater_context.borrow_args(2)
  let held0 = original.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = new_context.as_context().as_jobject()
  args.set_obj(1, held1)
  let made = m_layout_inflater__new_layout_inflater_context.invoke_new(args)
  m_layout_inflater__new_layout_inflater_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LayoutInflater::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_inflater__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"onCreateView", b"(Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// This routine is responsible for creating the correct subclass of View given the xml element name.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#onCreateView(java.lang.String,%20android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] LayoutInflater::on_create_view(
  self : LayoutInflater,
  name : String,
  attrs : T,
) -> View? raise @JniRuntime.JniError {
  let args = m_layout_inflater__on_create_view.borrow_args(2)
  args.set_string(0, name)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_layout_inflater__on_create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_layout_inflater__on_create_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__on_create_view_context_view_string_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"onCreateView", b"(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Version of `#onCreateView(View, String, AttributeSet)` that also takes the inflation context.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#onCreateView(android.content.Context,%20android.view.View,%20java.lang.String,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsView,
  T3 : @AndroidUtil.IsAttributeSet,
] LayoutInflater::on_create_view_context_view_string_attribute_set(
  self : LayoutInflater,
  view_context : T0,
  parent : T1?,
  name : String,
  attrs : T3?,
) -> View? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_layout_inflater__on_create_view_context_view_string_attribute_set.borrow_args(
    4,
  )
  let held0 = view_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, name)
  let held3 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_layout_inflater__on_create_view_context_view_string_attribute_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_inflater__on_create_view_context_view_string_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn LayoutInflater::on_create_view_context_view_string_attribute_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_layout_inflater__on_create_view_view_string_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Version of `#onCreateView(String, AttributeSet)` that also takes the future parent of the view being constructed.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#onCreateView(android.view.View,%20java.lang.String,%20android.util.AttributeSet)>
pub fn[T0 : IsView, T2 : @AndroidUtil.IsAttributeSet] LayoutInflater::on_create_view_view_string_attribute_set(
  self : LayoutInflater,
  parent : T0,
  name : String,
  attrs : T2,
) -> View? raise @JniRuntime.JniError {
  let args = m_layout_inflater__on_create_view_view_string_attribute_set.borrow_args(
    3,
  )
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_layout_inflater__on_create_view_view_string_attribute_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_inflater__on_create_view_view_string_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_layout_inflater__set_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"setFactory", b"(Landroid/view/LayoutInflater$Factory;)V",
  false,
)

///|
/// Attach a custom Factory interface for creating views while using this LayoutInflater.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#setFactory(android.view.LayoutInflater.Factory)>
pub fn[T : IsLayoutInflater_Factory] LayoutInflater::set_factory(
  self : LayoutInflater,
  factory : T,
) -> Unit {
  m_layout_inflater__set_factory.invoke_void_obj(
    self.0,
    factory.as_layout_inflater_factory().as_jobject(),
  )
}

///|
let m_layout_inflater__set_factory2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"setFactory2", b"(Landroid/view/LayoutInflater$Factory2;)V",
  false,
)

///|
/// Like `#setFactory`, but allows you to set a `Factory2` interface.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#setFactory2(android.view.LayoutInflater.Factory2)>
pub fn[T : IsLayoutInflater_Factory2] LayoutInflater::set_factory2(
  self : LayoutInflater,
  factory : T,
) -> Unit {
  m_layout_inflater__set_factory2.invoke_void_obj(
    self.0,
    factory.as_layout_inflater_factory2().as_jobject(),
  )
}

///|
let m_layout_inflater__set_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/LayoutInflater", b"setFilter", b"(Landroid/view/LayoutInflater$Filter;)V",
  false,
)

///|
/// Sets the `Filter` to by this LayoutInflater.
/// Docs: <https://developer.android.com/reference/android/view/LayoutInflater#setFilter(android.view.LayoutInflater.Filter)>
pub fn[T : IsLayoutInflater_Filter] LayoutInflater::set_filter(
  self : LayoutInflater,
  filter : T,
) -> Unit {
  m_layout_inflater__set_filter.invoke_void_obj(
    self.0,
    filter.as_layout_inflater_filter().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutInflater::cast(
  obj : T,
) -> LayoutInflater? {
  @JniRuntime.cast(obj.as_jobject())
}
