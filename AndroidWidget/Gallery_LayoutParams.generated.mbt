///|
/// Gallery extends LayoutParams to provide a place to hold current Transformation information along with previous position/transformation info.
/// Docs: <https://developer.android.com/reference/android/widget/Gallery.LayoutParams>
/// java: android.widget.Gallery$LayoutParams
pub struct Gallery_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gallery_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gallery_LayoutParams with fn from_jobject(
  obj,
) {
  Gallery_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gallery_LayoutParams with fn static_class_name() {
  Some(b"android/widget/Gallery$LayoutParams")
}

///|
pub impl Eq for Gallery_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Gallery_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gallery_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gallery_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gallery_LayoutParams with Eq::{equal, not_equal}

///|
pub extend Gallery_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend Gallery_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for Gallery_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Gallery_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Gallery_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsGallery_LayoutParams {
  fn as_gallery_layout_params(Self) -> Gallery_LayoutParams
}

///|
pub impl IsGallery_LayoutParams for Gallery_LayoutParams with fn as_gallery_layout_params(
  self,
) {
  self
}

///|
pub extend Gallery_LayoutParams with IsGallery_LayoutParams::{
  as_gallery_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for Gallery_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend Gallery_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @JavaLang.IsObject for Gallery_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gallery_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let m_gallery_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Gallery$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Gallery.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] Gallery_LayoutParams::new(
  source : T,
) -> Gallery_LayoutParams {
  let made = m_gallery_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => Gallery_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gallery_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gallery_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Gallery$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Gallery.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Gallery_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> Gallery_LayoutParams {
  let args = m_gallery_layout_params__new_context_attribute_set.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_gallery_layout_params__new_context_attribute_set.invoke_new(args)
  m_gallery_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Gallery_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gallery_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gallery_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Gallery$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Gallery.LayoutParams#LayoutParams(int,%20int)>
pub fn Gallery_LayoutParams::new_int_int(
  w : Int32,
  h : Int32,
) -> Gallery_LayoutParams {
  let args = m_gallery_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, w)
  args.set_i32(1, h)
  let made = m_gallery_layout_params__new_int_int.invoke_new(args)
  m_gallery_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => Gallery_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gallery_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Gallery_LayoutParams::cast(
  obj : T,
) -> Gallery_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] Gallery_LayoutParams::set_base_attributes(
  self : Gallery_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}

///|
/// Resolve layout parameters depending on the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#resolveLayoutDirection(int)>
pub fn Gallery_LayoutParams::resolve_layout_direction(
  self : Gallery_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self.as_view_group_layout_params().resolve_layout_direction(layout_direction)
}
