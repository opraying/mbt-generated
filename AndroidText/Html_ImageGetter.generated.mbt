///|
/// Retrieves images for HTML &lt;img&gt; tags.
/// Docs: <https://developer.android.com/reference/android/text/Html.ImageGetter>
/// java: android.text.Html$ImageGetter
pub struct Html_ImageGetter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Html_ImageGetter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Html_ImageGetter with fn from_jobject(obj) {
  Html_ImageGetter(obj)
}

///|
pub impl @JniRuntime.JavaObject for Html_ImageGetter with fn static_class_name() {
  Some(b"android/text/Html$ImageGetter")
}

///|
pub impl Eq for Html_ImageGetter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Html_ImageGetter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Html_ImageGetter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Html_ImageGetter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Html_ImageGetter with Eq::{equal, not_equal}

///|
pub extend Html_ImageGetter with Hash::{hash_combine, hash}

///|
pub extend Html_ImageGetter with Show::{output, to_string}

///|
pub impl @debug.Debug for Html_ImageGetter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Html_ImageGetter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Html_ImageGetter with @debug.Debug::{to_repr}

///|
pub(open) trait IsHtml_ImageGetter {
  fn as_html_image_getter(Self) -> Html_ImageGetter
}

///|
pub impl IsHtml_ImageGetter for Html_ImageGetter with fn as_html_image_getter(
  self,
) {
  self
}

///|
pub extend Html_ImageGetter with IsHtml_ImageGetter::{as_html_image_getter}

///|
pub impl @JavaLang.IsObject for Html_ImageGetter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Html_ImageGetter with @JavaLang.IsObject::{as_object}

///|
let m_html_image_getter__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html$ImageGetter", b"getDrawable", b"(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// This method is called when the HTML parser encounters an &lt;img&gt; tag.
/// Docs: <https://developer.android.com/reference/android/text/Html.ImageGetter#getDrawable(java.lang.String)>
pub fn Html_ImageGetter::get_drawable(
  self : Html_ImageGetter,
  source : String,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_html_image_getter__get_drawable.borrow_args(1)
  args.set_string(0, source)
  let value = m_html_image_getter__get_drawable.invoke_obj(self.0, args)
  args.drop_locals()
  m_html_image_getter__get_drawable.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Html_ImageGetter::cast(
  obj : T,
) -> Html_ImageGetter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.Html$ImageGetter.getDrawable`.
pub fn Html_ImageGetter::implement(
  get_drawable : (String?) -> @AndroidGraphicsDrawable.Drawable? raise?,
) -> Html_ImageGetter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/Html$ImageGetter"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "getDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;" &&
      __args.length() >= 1 {
      let __a0 : String? = match __args[0] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      match get_drawable(__a0) {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  Html_ImageGetter::from_jobject(__proxy)
}
