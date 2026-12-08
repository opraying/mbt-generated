///|
/// A PageTransformer is invoked whenever a visible/attached page is scrolled.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.PageTransformer>
/// java: androidx.viewpager2.widget.ViewPager2$PageTransformer
pub struct ViewPager2_PageTransformer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager2_PageTransformer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_PageTransformer with fn from_jobject(
  obj,
) {
  ViewPager2_PageTransformer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_PageTransformer with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/ViewPager2$PageTransformer")
}

///|
pub impl Eq for ViewPager2_PageTransformer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager2_PageTransformer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager2_PageTransformer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager2_PageTransformer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager2_PageTransformer with Eq::{equal, not_equal}

///|
pub extend ViewPager2_PageTransformer with Hash::{hash_combine, hash}

///|
pub extend ViewPager2_PageTransformer with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager2_PageTransformer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager2_PageTransformer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager2_PageTransformer with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager2_PageTransformer {
  fn as_view_pager2_page_transformer(Self) -> ViewPager2_PageTransformer
}

///|
pub impl IsViewPager2_PageTransformer for ViewPager2_PageTransformer with fn as_view_pager2_page_transformer(
  self,
) {
  self
}

///|
pub extend ViewPager2_PageTransformer with IsViewPager2_PageTransformer::{
  as_view_pager2_page_transformer,
}

///|
pub impl @JavaLang.IsObject for ViewPager2_PageTransformer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPager2_PageTransformer with @JavaLang.IsObject::{as_object}

///|
let m_view_pager2_page_transformer__transform_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/ViewPager2$PageTransformer", b"transformPage", b"(Landroid/view/View;F)V",
  false,
)

///|
/// Apply a property transformation to the given page.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.PageTransformer#transformPage(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ViewPager2_PageTransformer::transform_page(
  self : ViewPager2_PageTransformer,
  page : T,
  position : Float,
) -> Unit {
  let args = m_view_pager2_page_transformer__transform_page.borrow_args(2)
  let held0 = page.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, position)
  m_view_pager2_page_transformer__transform_page.invoke_void(self.0, args)
  m_view_pager2_page_transformer__transform_page.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPager2_PageTransformer::cast(
  obj : T,
) -> ViewPager2_PageTransformer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.widget.ViewPager2$PageTransformer.transformPage`.
pub fn ViewPager2_PageTransformer::implement(
  transform_page : (@AndroidView.View, Float) -> Unit raise?,
) -> ViewPager2_PageTransformer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/viewpager2/widget/ViewPager2$PageTransformer"],
    (__sig, __args) => {
      if __sig == "transformPage(Landroid/view/View;F)V" && __args.length() >= 2 {
        let __a0 : @AndroidView.View = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.View::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_float(__args[1])
        transform_page(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  ViewPager2_PageTransformer::from_jobject(__proxy)
}
