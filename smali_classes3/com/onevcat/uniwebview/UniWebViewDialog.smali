.class public Lcom/onevcat/uniwebview/UniWebViewDialog;
.super Landroid/app/Dialog;
.source "UniWebViewDialog.java"

# interfaces
.implements Lcom/onevcat/uniwebview/OnKeyboardVisibilityListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;
    }
.end annotation


# static fields
.field static final ANIMATION_EDGE_BOTTOM:I = 0x3

.field static final ANIMATION_EDGE_LEFT:I = 0x2

.field static final ANIMATION_EDGE_NONE:I = 0x0

.field static final ANIMATION_EDGE_RIGHT:I = 0x4

.field static final ANIMATION_EDGE_TOP:I = 0x1

.field static defaultUserAgent:Ljava/lang/String; = ""

.field static presetUserAgent:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private _blockNetworkImageWhenPageStarted:Z

.field private _loadsImagesAutomatically:Z

.field private activity:Landroid/app/Activity;

.field private animating:Z

.field private backButtonEnabled:Z

.field btn_close:Landroid/widget/ImageButton;

.field btn_goahead:Landroid/widget/ImageButton;

.field btn_goback:Landroid/widget/ImageButton;

.field btn_refresh:Landroid/widget/ImageButton;

.field public canjump:Z

.field private chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

.field private currentProcessName:Ljava/lang/String;

.field public fadeInAnimator:Landroid/animation/ObjectAnimator;

.field public fadeOutAnimator:Landroid/animation/ObjectAnimator;

.field public fadeOutRunnable:Ljava/lang/Runnable;

.field private headers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private height:I

.field private immersiveMode:Z

.field isFadeIn:Z

.field private isLoading:Z

.field isToolbarShow:Z

.field listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

.field private loadingInterrupted:Z

.field mToolBarHandler:Landroid/os/Handler;

.field private mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

.field private openLinksInExternalBrowser:Z

.field private permissionTrustDomains:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private schemes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private showHTTPAuthPopUpWindow:Z

.field private showSpinnerWhileLoading:Z

.field private spinner:Landroid/app/ProgressDialog;

.field private spinnerText:Ljava/lang/String;

.field private sslExceptionDomains:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private toolbarContainer:Landroid/widget/FrameLayout;

.field private toolbarView:Landroid/view/View;

.field touchFromAnotherDialog:Z

.field private uniWebView:Lcom/onevcat/uniwebview/UniWebView;

.field private userAgent:Ljava/lang/String;

.field videoContainer:Landroid/widget/FrameLayout;

.field private webViewAlpha:F

.field webViewContainer:Landroid/widget/FrameLayout;

.field private webViewShowing:Z

.field private webViewVisible:Z

.field webviewLayout:Landroid/widget/LinearLayout;

.field private width:I

.field private x:I

.field private y:I


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lcom/onevcat/uniwebview/UniWebViewDialog;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputanimating(Lcom/onevcat/uniwebview/UniWebViewDialog;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishShowDialog(Lcom/onevcat/uniwebview/UniWebViewDialog;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->finishShowDialog(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUTFCharacters(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)Ljava/lang/StringBuffer;
    .locals 0

    invoke-direct {p0, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->removeUTFCharacters(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;)V
    .locals 3

    const v0, 0x103006c

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showHTTPAuthPopUpWindow:Z

    const-string v1, "Loading..."

    iput-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinnerText:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->canjump:Z

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->backButtonEnabled:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewAlpha:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    iput-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewVisible:Z

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_blockNetworkImageWhenPageStarted:Z

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_loadsImagesAutomatically:Z

    sget-object v2, Lcom/onevcat/uniwebview/UniWebViewDialog;->defaultUserAgent:Ljava/lang/String;

    iput-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->userAgent:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->touchFromAnotherDialog:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    iput-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isToolbarShow:Z

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isFadeIn:Z

    iput-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->currentProcessName:Ljava/lang/String;

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->schemes:Ljava/util/HashSet;

    const-string/jumbo p2, "uniwebview"

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->permissionTrustDomains:Ljava/util/HashSet;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->sslExceptionDomains:Ljava/util/HashSet;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->prepareWindow()V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addWebViewContent()V

    invoke-virtual {p0, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setBouncesEnabled(Z)V

    invoke-direct {p0, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setKeyboardVisibilityListener(Lcom/onevcat/uniwebview/OnKeyboardVisibilityListener;)V

    return-void
.end method

.method private addWebViewContent()V
    .locals 10

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewDialog$6;

    iget-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-direct {v0, p0, v2}, Lcom/onevcat/uniwebview/UniWebViewDialog$6;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewClient;

    invoke-direct {v2, p0}, Lcom/onevcat/uniwebview/UniWebViewClient;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v2}, Lcom/onevcat/uniwebview/UniWebView;->setClient(Lcom/onevcat/uniwebview/UniWebViewClient;)V

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    iget-object v4, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    move-object v3, v0

    move-object v9, p0

    invoke-direct/range {v3 .. v9}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;Lcom/onevcat/uniwebview/UniWebView;Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewDialog$7;

    invoke-direct {v2, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$7;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v2}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->setOnToggledFullscreen(Lcom/onevcat/uniwebview/VideoEnabledWebChromeClient$ToggledFullscreenCallback;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewDialog$8;

    invoke-direct {v2, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$8;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v2}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->setOnProgressChanged(Lcom/onevcat/uniwebview/VideoEnabledWebChromeClient$ProgressChangedCallback;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    iget-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v0, v2}, Lcom/onevcat/uniwebview/UniWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewDialog$9;

    invoke-direct {v2, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$9;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v2}, Lcom/onevcat/uniwebview/UniWebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0, v1}, Lcom/onevcat/uniwebview/UniWebView;->setVisibility(I)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/onevcat/uniwebview/UniWebView;->setBackgroundColor(I)V

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinnerText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    iget v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->x:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setX(F)V

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->y:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setY(F)V

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setBackgroundColor(FFFF)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$10;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$10;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private animatedShow(ZZIFLjava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float p4, p4, v0

    float-to-int p4, p4

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-direct {p0, p1, p2, p4}, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeAnimation(ZZI)Landroid/view/animation/Animation;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {v0, p2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    invoke-direct {p0, p1, p3, p4}, Lcom/onevcat/uniwebview/UniWebViewDialog;->moveAnimation(ZII)Landroid/view/animation/Animation;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {v0, p2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    new-instance p3, Lcom/onevcat/uniwebview/UniWebViewDialog$2;

    invoke-direct {p3, p0, p1, p5}, Lcom/onevcat/uniwebview/UniWebViewDialog$2;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;ZLjava/lang/String;)V

    int-to-long p4, p4

    invoke-virtual {p2, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private displaySize()Landroid/graphics/Point;
    .locals 2

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iget-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    if-eqz v1, :cond_0

    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    return-object v1

    :cond_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    return-object v1
.end method

.method private fadeAnimation(ZZI)Landroid/view/animation/Animation;
    .locals 1

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 p2, 0x0

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebViewAlpha()F

    move-result v0

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebViewAlpha()F

    move-result p2

    :cond_2
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, v0, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    int-to-long p2, p3

    invoke-virtual {p1, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    return-object p1
.end method

.method private finishShowDialog(ZLjava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->show()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_4

    invoke-interface {p1, p0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onShowTransitionFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onHideTransitionFinished(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_3
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hide()V

    :cond_4
    :goto_0
    return-void
.end method

.method private getUserAgent()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method static getUserAgent(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getUserAgent()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->defaultUserAgent:Ljava/lang/String;

    :goto_1
    return-object p0
.end method

.method private immersiveShow(Landroid/app/Dialog;Landroid/view/Window;)V
    .locals 3

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowSystemUiVisibility()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWindowSystemUiVisibility()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private isEventInside(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {p0, v0, v1, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->isViewContains(Landroid/view/View;II)Z

    move-result p1

    return p1
.end method

.method private isUnityActivity()Z
    .locals 2

    const-string v0, "UnityPlayerActivity"

    :try_start_0
    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isViewContains(Landroid/view/View;II)Z
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lt p2, v2, :cond_1

    add-int/2addr v2, v4

    if-gt p2, v2, :cond_1

    if-lt p3, v0, :cond_1

    add-int/2addr v0, p1

    if-le p3, v0, :cond_0

    goto :goto_0

    :cond_0
    return v3

    :cond_1
    :goto_0
    return v1
.end method

.method private moveAnimation(ZII)Landroid/view/animation/Animation;
    .locals 6

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->displaySize()Landroid/graphics/Point;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p2, v2, :cond_1

    iget p2, v1, Landroid/graphics/Point;->y:I

    neg-int p2, p2

    goto :goto_1

    :cond_1
    const/4 v4, 0x2

    if-ne p2, v4, :cond_2

    iget p2, v1, Landroid/graphics/Point;->x:I

    neg-int p2, p2

    :goto_0
    move v3, p2

    const/4 p2, 0x0

    goto :goto_1

    :cond_2
    const/4 v4, 0x3

    if-ne p2, v4, :cond_3

    iget p2, v1, Landroid/graphics/Point;->y:I

    goto :goto_1

    :cond_3
    const/4 v4, 0x4

    if-ne p2, v4, :cond_8

    iget p2, v1, Landroid/graphics/Point;->x:I

    goto :goto_0

    :goto_1
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    int-to-float v4, v3

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-eqz p1, :cond_5

    const/4 v3, 0x0

    goto :goto_3

    :cond_5
    int-to-float v3, v3

    :goto_3
    if-eqz p1, :cond_6

    int-to-float v5, p2

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz p1, :cond_7

    goto :goto_5

    :cond_7
    int-to-float v1, p2

    :goto_5
    invoke-direct {v0, v4, v3, v5, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    invoke-virtual {v0, v2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    int-to-long p1, p3

    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    :cond_8
    return-object v0
.end method

.method private moveToAnimation(IIII)Landroid/view/animation/Animation;
    .locals 2

    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->x:I

    sub-int/2addr p1, v1

    int-to-float p1, p1

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->y:I

    sub-int/2addr p2, v1

    int-to-float p2, p2

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, v1, p2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    int-to-long p1, p3

    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    int-to-long p1, p4

    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setStartOffset(J)V

    return-object v0
.end method

.method private prepareWindow()V
    .locals 3

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_0
    return-void
.end method

.method private removeUTFCharacters(Ljava/lang/String;)Ljava/lang/StringBuffer;
    .locals 3

    const-string v0, "\\\\u(\\p{XDigit}{4})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(I)V

    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x10

    invoke-static {p1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    return-object v1
.end method

.method private setKeyboardVisibilityListener(Lcom/onevcat/uniwebview/OnKeyboardVisibilityListener;)V
    .locals 3

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/onevcat/uniwebview/UniWebViewDialog$12;

    invoke-direct {v2, p0, v0, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog$12;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;Landroid/view/View;Lcom/onevcat/uniwebview/OnKeyboardVisibilityListener;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static setUserAgent(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-direct {p0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setUserAgent(Ljava/lang/String;)V

    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->size()I

    move-result p0

    if-gtz p0, :cond_2

    const/4 p0, 0x0

    sput-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    if-nez p0, :cond_1

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    :cond_1
    sget-object p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->presetUserAgent:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method

.method private setUserAgent(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebView()Lcom/onevcat/uniwebview/UniWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    :cond_0
    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->userAgent:Ljava/lang/String;

    return-void
.end method

.method private showDialog()V
    .locals 2

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->show()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p0, p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveShow(Landroid/app/Dialog;Landroid/view/Window;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->show()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private sizeToAnimation(IIII)Landroid/view/animation/Animation;
    .locals 7

    new-instance v6, Lcom/onevcat/uniwebview/ResizeAnimation;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    iget v4, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    move-object v0, v6

    move v3, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/onevcat/uniwebview/ResizeAnimation;-><init>(Landroid/view/View;IIII)V

    const/4 p1, 0x1

    invoke-virtual {v6, p1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    int-to-long p1, p3

    invoke-virtual {v6, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    int-to-long p1, p4

    invoke-virtual {v6, p1, p2}, Landroid/view/animation/Animation;->setStartOffset(J)V

    return-object v6
.end method


# virtual methods
.method addJavaScript(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p1

    const-string p2, "Trying to add null as js string. Aborting..."

    invoke-virtual {p1, p2}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$4;

    invoke-direct {v1, p0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$4;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/onevcat/uniwebview/UniWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UniWebViewDialog, addJavaScript, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public addJavascriptInterface(Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    if-nez v0, :cond_0

    new-instance v0, Lcom/onevcat/uniwebview/UniJavascriptInterface;

    invoke-direct {v0, p1}, Lcom/onevcat/uniwebview/UniJavascriptInterface;-><init>(Lcom/onevcat/uniwebview/UniJavascriptInterface$JavascriptListener;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const-string v1, "UniWebViewNative"

    invoke-virtual {p1, v0, v1}, Lcom/onevcat/uniwebview/UniWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public addToolBarView()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    sget v1, Lcom/moba/unityplugin/R$layout;->moba_webview:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x50

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarContainer:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget v0, Lcom/moba/unityplugin/R$id;->webview_toolbar:I

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webviewLayout:Landroid/widget/LinearLayout;

    sget v0, Lcom/moba/unityplugin/R$id;->webview_back:I

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_goback:Landroid/widget/ImageButton;

    sget v0, Lcom/moba/unityplugin/R$id;->webview_goahead:I

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_goahead:Landroid/widget/ImageButton;

    sget v0, Lcom/moba/unityplugin/R$id;->webview_refresh:I

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_refresh:Landroid/widget/ImageButton;

    sget v0, Lcom/moba/unityplugin/R$id;->webview_close:I

    invoke-virtual {p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_close:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_goback:Landroid/widget/ImageButton;

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$14;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$14;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_goahead:Landroid/widget/ImageButton;

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$15;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$15;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_refresh:Landroid/widget/ImageButton;

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$16;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$16;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->btn_close:Landroid/widget/ImageButton;

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$17;

    invoke-direct {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$17;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mToolBarHandler:Landroid/os/Handler;

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewDialog$18;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$18;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeOutRunnable:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mToolBarHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addToolBarView, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method animateTo(IIIIFFLjava/lang/String;)Z
    .locals 13

    move-object v7, p0

    iget-boolean v0, v7, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v8, 0x1

    iput-boolean v8, v7, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float v2, p5, v0

    float-to-int v9, v2

    mul-float v0, v0, p6

    float-to-int v10, v0

    iget-object v0, v7, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    new-instance v0, Landroid/view/animation/AnimationSet;

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    move v2, p1

    move v3, p2

    invoke-direct {p0, p1, p2, v9, v10}, Lcom/onevcat/uniwebview/UniWebViewDialog;->moveToAnimation(IIII)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct {p0, v4, v5, v9, v10}, Lcom/onevcat/uniwebview/UniWebViewDialog;->sizeToAnimation(IIII)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    iget-object v1, v7, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    :cond_1
    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    :goto_0
    new-instance v11, Landroid/os/Handler;

    invoke-direct {v11}, Landroid/os/Handler;-><init>()V

    new-instance v12, Lcom/onevcat/uniwebview/UniWebViewDialog$3;

    move-object v0, v12

    move-object v1, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/onevcat/uniwebview/UniWebViewDialog$3;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;IIIILjava/lang/String;)V

    add-int/2addr v9, v10

    int-to-long v0, v9

    invoke-virtual {v11, v12, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v8
.end method

.method clearHttpAuthUsernamePassword(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWebView()Lcom/onevcat/uniwebview/UniWebView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, v1}, Lcom/onevcat/uniwebview/UniWebView;->setHttpAuthUsernamePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method destroy()V
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Lcom/onevcat/uniwebview/UniWebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->removeShowingDialog(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->dismiss()V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onDialogKeyDown(Lcom/onevcat/uniwebview/UniWebViewDialog;I)V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method evaluateJavaScript(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p1

    const-string p2, "Trying to evaluate null as js string. Aborting..."

    invoke-virtual {p1, p2}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$5;

    invoke-direct {v1, p0, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog$5;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/onevcat/uniwebview/UniWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UniWebViewDialog, evaluateJavaScript, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method getAnimating()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    return v0
.end method

.method getBlockNetworkImageWhenPageStarted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_blockNetworkImageWhenPageStarted:Z

    return v0
.end method

.method getHeaders()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    return-object v0
.end method

.method getImmersiveMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    return v0
.end method

.method getLoadsImagesAutomatically()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_loadsImagesAutomatically:Z

    return v0
.end method

.method getPermissionTrustDomains()Ljava/util/HashSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->permissionTrustDomains:Ljava/util/HashSet;

    return-object v0
.end method

.method getSchemes()Ljava/util/HashSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->schemes:Ljava/util/HashSet;

    return-object v0
.end method

.method public getShowHTTPAuthPopUpWindow()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showHTTPAuthPopUpWindow:Z

    return v0
.end method

.method getSslExceptionDomains()Ljava/util/HashSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->sslExceptionDomains:Ljava/util/HashSet;

    return-object v0
.end method

.method getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method getWebView()Lcom/onevcat/uniwebview/UniWebView;
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    return-object v0
.end method

.method getWebViewAlpha()F
    .locals 1

    iget v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewAlpha:F

    return v0
.end method

.method goBack()Z
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->goBack()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method goBackground()V
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isLoading:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->loadingInterrupted:Z

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->stopLoading()V

    :cond_0
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->getAlertDialog()Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->hide()V

    :cond_1
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hide()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->onPause()V

    :cond_2
    return-void
.end method

.method public goForeground()V
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->loadingInterrupted:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->reload()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->loadingInterrupted:Z

    :cond_1
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->show()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->chromeClient:Lcom/onevcat/uniwebview/UniWebViewChromeClient;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebViewChromeClient;->getAlertDialog()Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :cond_2
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->onResume()V

    :cond_3
    return-void
.end method

.method goForward()Z
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->canGoForward()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->goForward()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method hideSpinner()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hideSpinner, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public hideSystemUI()V
    .locals 3

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    const/16 v1, 0xf06

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    iget-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    if-eqz v1, :cond_1

    const/16 v2, 0x1706

    :cond_1
    new-instance v1, Lcom/onevcat/uniwebview/UniWebViewDialog$11;

    invoke-direct {v1, p0, v0, v2}, Lcom/onevcat/uniwebview/UniWebViewDialog$11;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    return-void
.end method

.method isCanGoBack()Z
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->canGoBack()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method isCanGoForward()Z
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->canGoForward()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method isShowSpinnerWhileLoading()Z
    .locals 1

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showSpinnerWhileLoading:Z

    return v0
.end method

.method public load(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->shouldOverride(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getLoadsImagesAutomatically()Z

    move-result v0

    iput-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_loadsImagesAutomatically:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v1}, Lcom/onevcat/uniwebview/UniWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method loadHTMLString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    const-string/jumbo v3, "text/html"

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    move-object v1, p2

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/onevcat/uniwebview/UniWebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onClose()V
    .locals 3

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->isUnityActivity()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->getUniWebViewDialogName(Lcom/onevcat/uniwebview/UniWebViewDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@OnJavascript@UniWebViewNative://OnClose"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "OnJavaMessage"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UniWebViewAndroidStaticListener"

    invoke-static {v2, v1, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->onBackPressed()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    iget-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->backButtonEnabled:Z

    const/4 p2, 0x1

    if-nez p1, :cond_1

    return p2

    :cond_1
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->goBack()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onDialogClosedByBackButton(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    :cond_2
    return p2
.end method

.method protected onStop()V
    .locals 2

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onDialogClose(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->stopLoading()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->removeJavascriptInterface()V

    :try_start_1
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->clearHistory()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->clearView()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->removeAllViews()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :try_start_3
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->freeMemory()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :try_start_4
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    :try_start_5
    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_1
    :try_start_6
    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catchall_6
    :cond_2
    :try_start_7
    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_3
    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->schemes:Ljava/util/HashSet;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->permissionTrustDomains:Ljava/util/HashSet;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->sslExceptionDomains:Ljava/util/HashSet;

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->touchFromAnotherDialog:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v0

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p0, v1, p1}, Lcom/onevcat/uniwebview/UniWebViewManager;->handleTouchEvent(Lcom/onevcat/uniwebview/UniWebViewDialog;Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->isEventInside(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public onVisibilityChanged(Z)V
    .locals 1

    if-nez p1, :cond_0

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/onevcat/uniwebview/UniWebViewDialog$13;

    invoke-direct {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewDialog$13;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method openUrlExternal(Ljava/lang/String;)Z
    .locals 4

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getHitTestResult()Landroid/webkit/WebView$HitTestResult;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->openLinksInExternalBrowser:Z

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getHitTestResult()Landroid/webkit/WebView$HitTestResult;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView$HitTestResult;->getType()I

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "openUrlExternal, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to open url due to dialog or webview being null. Url: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    return v1
.end method

.method print()V
    .locals 0

    return-void
.end method

.method public reload()V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->reload()V

    :cond_0
    return-void
.end method

.method public removeJavascriptInterface()V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniJavascriptInterface;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mUniJavascriptInterface:Lcom/onevcat/uniwebview/UniJavascriptInterface;

    :cond_0
    return-void
.end method

.method setBackButtonEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->backButtonEnabled:Z

    return-void
.end method

.method setBackgroundColor(FFFF)V
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    mul-float p2, p2, v0

    float-to-int p2, p2

    mul-float p3, p3, v0

    float-to-int p3, p3

    mul-float p4, p4, v0

    float-to-int p4, p4

    invoke-static {p4, p1, p2, p3}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    new-instance p3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p3, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    new-instance p3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p3, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBlockNetworkImageWhenPageStarted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->_blockNetworkImageWhenPageStarted:Z

    return-void
.end method

.method setBouncesEnabled(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/onevcat/uniwebview/UniWebView;->setOverScrollMode(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/onevcat/uniwebview/UniWebView;->setOverScrollMode(I)V

    :goto_0
    return-void
.end method

.method setCalloutEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    iput-boolean p1, v0, Lcom/onevcat/uniwebview/UniWebView;->calloutEnabled:Z

    return-void
.end method

.method setDefaultVideoPosterColor(FFFF)V
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    mul-float p2, p2, v0

    float-to-int p2, p2

    mul-float p3, p3, v0

    float-to-int p3, p3

    mul-float p4, p4, v0

    float-to-int p4, p4

    invoke-static {p4, p1, p2, p3}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {p2, p1}, Lcom/onevcat/uniwebview/UniWebView;->setDefaultVideoPosterColor(I)V

    return-void
.end method

.method public setFrame(IIII)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setPosition(II)V

    invoke-virtual {p0, p3, p4}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setSize(II)V

    return-void
.end method

.method setHeaderField(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    :try_start_0
    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->headers:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setHeaderField, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object p1

    const-string p2, "Trying to set null or empty key for header field. Please check you have set correct key."

    invoke-virtual {p1, p2}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    return-void
.end method

.method setImmersiveMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSystemUI()V

    return-void
.end method

.method setLoading(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isLoading:Z

    return-void
.end method

.method setOpenLinksInExternalBrowser(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->openLinksInExternalBrowser:Z

    return-void
.end method

.method public setPosition(II)V
    .locals 4

    iput p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->x:I

    iput p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->y:I

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutDirection(I)V

    :cond_0
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const v2, 0x800033

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    int-to-float p1, p1

    invoke-virtual {v2, p1}, Landroid/widget/FrameLayout;->setX(F)V

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setY(F)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setShow(ZZIFLjava/lang/String;)Z
    .locals 4

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewVisible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    return v1

    :cond_0
    if-nez v0, :cond_1

    if-nez p1, :cond_1

    return v1

    :cond_1
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->animating:Z

    if-eqz v0, :cond_2

    return v1

    :cond_2
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewShowing:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-ne p1, v0, :cond_4

    return v1

    :cond_4
    if-eqz p1, :cond_5

    iput-boolean v2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewVisible:Z

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->showDialog()V

    invoke-static {}, Lcom/onevcat/uniwebview/UniWebViewManager;->getInstance()Lcom/onevcat/uniwebview/UniWebViewManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/onevcat/uniwebview/UniWebViewManager;->addShowingDialog(Lcom/onevcat/uniwebview/UniWebViewDialog;)V

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showSpinnerWhileLoading:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isLoading:Z

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->showSpinner()V

    goto :goto_1

    :cond_5
    iput-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewVisible:Z

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    const-string v3, "input_method"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v3, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v3}, Lcom/onevcat/uniwebview/UniWebView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->hideSpinner()V

    :cond_6
    :goto_1
    if-nez p2, :cond_7

    if-nez p3, :cond_7

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    new-instance p3, Lcom/onevcat/uniwebview/UniWebViewDialog$1;

    invoke-direct {p3, p0, p1, p5}, Lcom/onevcat/uniwebview/UniWebViewDialog$1;-><init>(Lcom/onevcat/uniwebview/UniWebViewDialog;ZLjava/lang/String;)V

    const-wide/16 p4, 0x1

    invoke-virtual {p2, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    :cond_7
    invoke-direct/range {p0 .. p5}, Lcom/onevcat/uniwebview/UniWebViewDialog;->animatedShow(ZZIFLjava/lang/String;)V

    :goto_2
    return v2
.end method

.method public setShowHTTPAuthPopUpWindow(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showHTTPAuthPopUpWindow:Z

    return-void
.end method

.method setShowSpinnerWhileLoading(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->showSpinnerWhileLoading:Z

    return-void
.end method

.method setSize(II)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->displaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v1}, Landroid/view/Window;->setLayout(II)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    const-string v1, "_Fix_WEBVIEW_SIZE_"

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->videoContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setToolbarViewSize(II)V

    return-void
.end method

.method setSpinnerText(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinnerText:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "Loading..."

    iput-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinnerText:Ljava/lang/String;

    :goto_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method setToolbarViewSize(II)V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-le p2, p1, :cond_1

    div-int/lit8 p2, p2, 0xf

    const/16 p1, 0x7d

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0

    :cond_1
    div-int/lit8 p2, p2, 0xa

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_0
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method setWebViewAlpha(FZ)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    const/4 p1, 0x0

    :cond_1
    :goto_0
    iput p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewAlpha:F

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->webViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    :cond_2
    return-void
.end method

.method setZoomEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    return-void
.end method

.method shouldOverride(Ljava/lang/String;Z)Z
    .locals 3

    new-instance v0, Lcom/onevcat/uniwebview/URLLoadingResponser;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1, p0, p1}, Lcom/onevcat/uniwebview/URLLoadingResponser;-><init>(Landroid/content/Context;Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->canjump:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0}, Lcom/onevcat/uniwebview/URLLoadingResponser;->canResponseBuiltinScheme()Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {v0}, Lcom/onevcat/uniwebview/URLLoadingResponser;->handleWithIntent()Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-virtual {v0}, Lcom/onevcat/uniwebview/URLLoadingResponser;->canResponseDefinedScheme()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object p2, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->listener:Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;

    if-eqz p2, :cond_3

    invoke-interface {p2, p0, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog$DialogListener;->onSendMessageReceived(Lcom/onevcat/uniwebview/UniWebViewDialog;Ljava/lang/String;)V

    :cond_3
    return v2

    :cond_4
    if-eqz p2, :cond_5

    invoke-virtual {p0, p1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->openUrlExternal(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    return v2

    :cond_5
    invoke-virtual {v0}, Lcom/onevcat/uniwebview/URLLoadingResponser;->handleWithThirdPartyApp()Z

    move-result p1

    if-eqz p1, :cond_6

    return v2

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method showSpinner()V
    .locals 4

    :try_start_0
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/onevcat/uniwebview/UniWebViewDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->immersiveShow(Landroid/app/Dialog;Landroid/view/Window;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->spinner:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/onevcat/uniwebview/Logger;->getInstance()Lcom/onevcat/uniwebview/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "showSpinner, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/onevcat/uniwebview/Logger;->critical(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method showToolsBarAnimator(Z)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mToolBarHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeOutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->mToolBarHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeOutRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    iget-boolean v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isToolbarShow:Z

    if-ne v0, p1, :cond_2

    return-void

    :cond_2
    iput-boolean p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->isToolbarShow:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string/jumbo v4, "translationY"

    if-eqz p1, :cond_3

    :try_start_1
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    new-array v3, v3, [F

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    aput v5, v3, v2

    aput v1, v3, v0

    invoke-static {p1, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeInAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeInAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->toolbarView:Landroid/view/View;

    new-array v3, v3, [F

    aput v1, v3, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    aput v1, v3, v0

    invoke-static {p1, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeOutAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-object p1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->fadeOutAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :catchall_0
    :cond_4
    :goto_0
    return-void
.end method

.method stop()V
    .locals 2

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->stopLoading()V

    iget-object v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->uniWebView:Lcom/onevcat/uniwebview/UniWebView;

    invoke-virtual {v0}, Lcom/onevcat/uniwebview/UniWebView;->getClient()Lcom/onevcat/uniwebview/UniWebViewClient;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/onevcat/uniwebview/UniWebViewClient;->setUserStopped(Z)V

    :cond_0
    return-void
.end method

.method updateFrame()V
    .locals 2

    iget v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->x:I

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setPosition(II)V

    iget v0, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->width:I

    iget v1, p0, Lcom/onevcat/uniwebview/UniWebViewDialog;->height:I

    invoke-virtual {p0, v0, v1}, Lcom/onevcat/uniwebview/UniWebViewDialog;->setSize(II)V

    return-void
.end method
