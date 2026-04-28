.class public final Lcom/vk/api/sdk/ui/VKCaptchaActivity;
.super Landroid/app/Activity;
.source "VKCaptchaActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\t\u001a\u00020\nH\u0002J\u0008\u0010\u000b\u001a\u00020\nH\u0002J\u0010\u0010\u000c\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0008\u0010\u000f\u001a\u00020\nH\u0016J\u0008\u0010\u0010\u001a\u00020\nH\u0002J\u0012\u0010\u0011\u001a\u00020\n2\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0014J\u0008\u0010\u0014\u001a\u00020\nH\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/vk/api/sdk/ui/VKCaptchaActivity;",
        "Landroid/app/Activity;",
        "()V",
        "image",
        "Landroid/widget/ImageView;",
        "input",
        "Landroid/widget/EditText;",
        "progress",
        "Landroid/widget/ProgressBar;",
        "captchaCancelled",
        "",
        "captchaDone",
        "displayImage",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "finish",
        "loadImage",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "Companion",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;

.field private static final KEY_URL:Ljava/lang/String; = "key_url"

.field private static lastKey:Ljava/lang/String;


# instance fields
.field private image:Landroid/widget/ImageView;

.field private input:Landroid/widget/EditText;

.field private progress:Landroid/widget/ProgressBar;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->Companion:Lcom/vk/api/sdk/ui/VKCaptchaActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static final synthetic access$captchaCancelled(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->captchaCancelled()V

    return-void
.end method

.method public static final synthetic access$captchaDone(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->captchaDone()V

    return-void
.end method

.method public static final synthetic access$displayImage(Lcom/vk/api/sdk/ui/VKCaptchaActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->displayImage(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static final synthetic access$getImage$p(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)Landroid/widget/ImageView;
    .locals 1

    iget-object p0, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->image:Landroid/widget/ImageView;

    if-nez p0, :cond_0

    const-string v0, "image"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic access$getLastKey$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->lastKey:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getProgress$p(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)Landroid/widget/ProgressBar;
    .locals 1

    iget-object p0, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->progress:Landroid/widget/ProgressBar;

    if-nez p0, :cond_0

    const-string v0, "progress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic access$setImage$p(Lcom/vk/api/sdk/ui/VKCaptchaActivity;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->image:Landroid/widget/ImageView;

    return-void
.end method

.method public static final synthetic access$setLastKey$cp(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->lastKey:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setProgress$p(Lcom/vk/api/sdk/ui/VKCaptchaActivity;Landroid/widget/ProgressBar;)V
    .locals 0

    iput-object p1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->progress:Landroid/widget/ProgressBar;

    return-void
.end method

.method private final captchaCancelled()V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    sput-object v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->lastKey:Ljava/lang/String;

    sget-object v0, Lcom/vk/api/sdk/utils/VKValidationLocker;->INSTANCE:Lcom/vk/api/sdk/utils/VKValidationLocker;

    invoke-virtual {v0}, Lcom/vk/api/sdk/utils/VKValidationLocker;->signal()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->setResult(I)V

    invoke-virtual {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->finish()V

    return-void
.end method

.method private final captchaDone()V
    .locals 2

    iget-object v0, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    if-nez v0, :cond_0

    const-string v1, "input"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->lastKey:Ljava/lang/String;

    sget-object v0, Lcom/vk/api/sdk/utils/VKValidationLocker;->INSTANCE:Lcom/vk/api/sdk/utils/VKValidationLocker;

    invoke-virtual {v0}, Lcom/vk/api/sdk/utils/VKValidationLocker;->signal()V

    invoke-virtual {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->finish()V

    return-void
.end method

.method private final displayImage(Landroid/graphics/Bitmap;)V
    .locals 4

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$displayImage$1;

    invoke-direct {v0, p0, p1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$displayImage$1;-><init>(Lcom/vk/api/sdk/ui/VKCaptchaActivity;Landroid/graphics/Bitmap;)V

    check-cast v0, Ljava/lang/Runnable;

    const/4 p1, 0x2

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3, p1, v1}, Lcom/vk/api/sdk/VKScheduler;->runOnMainThread$default(Ljava/lang/Runnable;JILjava/lang/Object;)V

    return-void
.end method

.method private final loadImage()V
    .locals 3

    invoke-virtual {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "key_url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/vk/api/sdk/VKScheduler;->INSTANCE:Lcom/vk/api/sdk/VKScheduler;

    invoke-virtual {v1}, Lcom/vk/api/sdk/VKScheduler;->getNetworkExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/vk/api/sdk/ui/VKCaptchaActivity$loadImage$1;

    invoke-direct {v2, p0, v0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$loadImage$1;-><init>(Lcom/vk/api/sdk/ui/VKCaptchaActivity;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Runnable;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->finish()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->overridePendingTransition(II)V

    new-instance p1, Landroid/widget/FrameLayout;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->setContentView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/vk/api/sdk/utils/VKUtils;->INSTANCE:Lcom/vk/api/sdk/utils/VKUtils;

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/utils/VKUtils;->dp(I)I

    move-result v1

    sget-object v2, Lcom/vk/api/sdk/utils/VKUtils;->INSTANCE:Lcom/vk/api/sdk/utils/VKUtils;

    invoke-virtual {v2}, Lcom/vk/api/sdk/utils/VKUtils;->density()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v4, 0x43020000    # 130.0f

    mul-float v2, v2, v4

    float-to-int v2, v2

    sget-object v4, Lcom/vk/api/sdk/utils/VKUtils;->INSTANCE:Lcom/vk/api/sdk/utils/VKUtils;

    invoke-virtual {v4}, Lcom/vk/api/sdk/utils/VKUtils;->density()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x42480000    # 50.0f

    mul-float v3, v3, v4

    float-to-int v3, v3

    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v4, 0x1

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->progress:Landroid/widget/ProgressBar;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x11

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v7, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->progress:Landroid/widget/ProgressBar;

    const-string v8, "progress"

    if-nez v7, :cond_0

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->progress:Landroid/widget/ProgressBar;

    if-nez v1, :cond_1

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1
    check-cast v1, Landroid/view/View;

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->image:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v6, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->image:Landroid/widget/ImageView;

    const-string v7, "image"

    if-nez v6, :cond_2

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_2
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->image:Landroid/widget/ImageView;

    if-nez v1, :cond_3

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3
    check-cast v1, Landroid/view/View;

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    check-cast v5, Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    const/16 v5, 0xb0

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    const-string v5, "input"

    if-nez v1, :cond_4

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    if-nez v2, :cond_5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_5
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    if-nez v1, :cond_6

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_6
    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x5

    invoke-direct {v1, v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    check-cast p1, Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/vk/api/sdk/R$string;->vk_captcha_hint:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$1;

    invoke-direct {v0, p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$1;-><init>(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)V

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$2;

    invoke-direct {v0, p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$2;-><init>(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)V

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    const/high16 v1, 0x1040000

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$3;

    invoke-direct {v0, p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity$onCreate$3;-><init>(Lcom/vk/api/sdk/ui/VKCaptchaActivity;)V

    check-cast v0, Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->input:Landroid/widget/EditText;

    if-nez p1, :cond_7

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_7
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    invoke-direct {p0}, Lcom/vk/api/sdk/ui/VKCaptchaActivity;->loadImage()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    sget-object v0, Lcom/vk/api/sdk/utils/VKValidationLocker;->INSTANCE:Lcom/vk/api/sdk/utils/VKValidationLocker;

    invoke-virtual {v0}, Lcom/vk/api/sdk/utils/VKValidationLocker;->signal()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
