.class public Lcom/moonton/Accountkit/KitWebDialog;
.super Landroid/app/Dialog;
.source "KitWebDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;,
        Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;,
        Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;
    }
.end annotation


# instance fields
.field private globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private m_bIsEnumlator:Z

.field private m_bIsKeybarodHide:Z

.field private m_bIsLoadURL:Z

.field private m_iBottom:I

.field private m_iCurrentKeybaordIndex:I

.field private m_iCurrentKeyboardHeight:I

.field private m_iLeft:I

.field private m_iRight:I

.field private m_iTop:I

.field private m_kContent:Landroid/widget/FrameLayout;

.field private m_kFrameLayout:Landroid/widget/FrameLayout;

.field private m_kKitUnityJavaScriptNative:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

.field private m_kWebView:Landroid/webkit/WebView;

.field private m_sGameObjectName:Ljava/lang/String;

.field private m_sHideKeyboardCommand:Ljava/lang/String;

.field private m_sLang:Ljava/lang/String;

.field private m_sParams:Ljava/lang/String;

.field private m_sPlayerDeviceID:Ljava/lang/String;

.field private m_sPlayerID:Ljava/lang/String;

.field private m_sURL:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const v0, 0x103006c

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iTop:I

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iLeft:I

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iBottom:I

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iRight:I

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeyboardHeight:I

    iput-boolean v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsLoadURL:Z

    iput-boolean v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsEnumlator:Z

    const-string v1, "javascript:KeyboardNotify(false,0)"

    iput-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sHideKeyboardCommand:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsKeybarodHide:Z

    iput v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeybaordIndex:I

    iput-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sGameObjectName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sURL:Ljava/lang/String;

    iput-object p4, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sParams:Ljava/lang/String;

    iput-object p5, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sLang:Ljava/lang/String;

    iput-object p6, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sPlayerID:Ljava/lang/String;

    iput-object p7, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sPlayerDeviceID:Ljava/lang/String;

    invoke-static {}, Lcom/moonton/Accountkit/KitWebDialog;->CheckQEmuDriverFile()Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsEnumlator:Z

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->InitWebDialog()V

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->createWebview()V

    :try_start_0
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "com.moba.unityplugin.Utile"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    const-string p4, "GetSharedPreferences"

    const/4 p5, 0x2

    new-array p6, p5, [Ljava/lang/Class;

    const-class p7, Landroid/content/Context;

    aput-object p7, p6, v0

    const-class p7, Ljava/lang/String;

    aput-object p7, p6, v1

    invoke-virtual {p3, p4, p6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    new-array p4, p5, [Ljava/lang/Object;

    aput-object p2, p4, v0

    const-string p2, "_Fix_WEBVIEW_SIZE_"

    aput-object p2, p4, v1

    invoke-virtual {p3, p1, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string p2, "1"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_0

    sget-object p1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_1
    iget-object p2, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    if-eqz p2, :cond_1

    if-lez v0, :cond_1

    if-lez p1, :cond_1

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public static CheckQEmuDriverFile()Ljava/lang/Boolean;
    .locals 8

    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "droid4x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    sget-object v4, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string/jumbo v7, "unknown"

    invoke-virtual {v0, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "generic"

    invoke-virtual {v2, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v3, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, "sdk"

    invoke-virtual {v5, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v6, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "goldfish"

    invoke-virtual {v4, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_0
    return-object v1
.end method

.method static synthetic access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1(Lcom/moonton/Accountkit/KitWebDialog;)I
    .locals 0

    iget p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeybaordIndex:I

    return p0
.end method

.method static synthetic access$10(Lcom/moonton/Accountkit/KitWebDialog;I)V
    .locals 0

    iput p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeyboardHeight:I

    return-void
.end method

.method static synthetic access$11(Lcom/moonton/Accountkit/KitWebDialog;)Lcom/moonton/Accountkit/KitUnityJavaScriptNative;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kKitUnityJavaScriptNative:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    return-object p0
.end method

.method static synthetic access$12(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sParams:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$13(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sLang:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$14(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sPlayerID:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$15(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sPlayerDeviceID:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$16(Lcom/moonton/Accountkit/KitWebDialog;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsLoadURL:Z

    return-void
.end method

.method static synthetic access$2(Lcom/moonton/Accountkit/KitWebDialog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsKeybarodHide:Z

    return p0
.end method

.method static synthetic access$3(Lcom/moonton/Accountkit/KitWebDialog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsEnumlator:Z

    return p0
.end method

.method static synthetic access$4(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sHideKeyboardCommand:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$6(Lcom/moonton/Accountkit/KitWebDialog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsLoadURL:Z

    return p0
.end method

.method static synthetic access$7(Lcom/moonton/Accountkit/KitWebDialog;)I
    .locals 0

    iget p0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeyboardHeight:I

    return p0
.end method

.method static synthetic access$8(Lcom/moonton/Accountkit/KitWebDialog;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_bIsKeybarodHide:Z

    return-void
.end method

.method static synthetic access$9(Lcom/moonton/Accountkit/KitWebDialog;I)V
    .locals 0

    iput p1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iCurrentKeybaordIndex:I

    return-void
.end method

.method private showDialog()V
    .locals 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/high16 v2, 0x8000000

    const/16 v3, 0x606

    const/16 v4, 0x400

    const/16 v5, 0x8

    const-string/jumbo v6, "showDialog, Throwable: "

    if-lt v0, v1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getWindow()Landroid/view/Window;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v7, 0x1

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    sget-object v7, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :goto_0
    :try_start_3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    sget-object v7, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :goto_1
    :try_start_5
    invoke-virtual {v0, v4, v4}, Landroid/view/Window;->setFlags(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_6
    sget-object v7, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :goto_2
    :try_start_7
    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_8
    sget-object v7, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->show()V

    invoke-virtual {v0, v5}, Landroid/view/Window;->clearFlags(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    return-void

    :catchall_4
    move-exception v0

    sget-object v1, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    :try_start_9
    invoke-virtual {v0, v5, v5}, Landroid/view/Window;->setFlags(II)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v1

    sget-object v7, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    :try_start_a
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception v1

    sget-object v3, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    :try_start_b
    invoke-virtual {v0, v4, v4}, Landroid/view/Window;->setFlags(II)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v1

    sget-object v3, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    :try_start_c
    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_7

    :catchall_8
    move-exception v1

    sget-object v2, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->show()V

    invoke-virtual {v0, v5}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method


# virtual methods
.method public GetGameObjectName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method public GetNativeLanguage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sLang:Ljava/lang/String;

    return-object v0
.end method

.method public HideSystemUI()V
    .locals 0

    return-void
.end method

.method protected InitWebDialog()V
    .locals 4

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-static {v2, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->HideSystemUI()V

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/moonton/Accountkit/KitWebDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;

    invoke-direct {v1, p0}, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;-><init>(Lcom/moonton/Accountkit/KitWebDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setWindowInsetsAnimationCallback(Landroid/view/WindowInsetsAnimation$Callback;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;-><init>(Lcom/moonton/Accountkit/KitWebDialog;Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;)V

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->updateContentSize()V

    invoke-direct {p0}, Lcom/moonton/Accountkit/KitWebDialog;->showDialog()V

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->HideSystemUI()V

    return-void
.end method

.method public ReleaseResources()V
    .locals 1

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    :cond_0
    return-void
.end method

.method createWebview()V
    .locals 6

    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v0, v3, :cond_0

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    iget-object v3, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v3, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    :cond_0
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    new-instance v3, Landroid/webkit/WebChromeClient;

    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    new-instance v3, Lcom/moonton/Accountkit/KitWebDialog$1;

    invoke-direct {v3, p0}, Lcom/moonton/Accountkit/KitWebDialog$1;-><init>(Lcom/moonton/Accountkit/KitWebDialog;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    :try_start_0
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    const/4 v3, -0x1

    if-nez v0, :cond_1

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v4}, Lcom/moonton/Accountkit/KitWebDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    :cond_1
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kFrameLayout:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setClickable(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Webview, loadUrl: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sURL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->clearCache(Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_sURL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    new-instance v0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-direct {v0, p0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;-><init>(Lcom/moonton/Accountkit/KitWebDialog;)V

    iput-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kKitUnityJavaScriptNative:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kWebView:Landroid/webkit/WebView;

    const-string v2, "UnityNative"

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kKitUnityJavaScriptNative:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->SendErrorMessageToUnity(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kKitUnityJavaScriptNative:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    :cond_2
    :goto_0
    return-void
.end method

.method displaySize()Landroid/graphics/Point;
    .locals 2

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    return-object v1
.end method

.method protected onStop()V
    .locals 2

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_kContent:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method

.method public updateContentSize()V
    .locals 5

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moonton/Accountkit/KitWebDialog;->displaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v3, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iLeft:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iRight:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v4, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iTop:I

    sub-int/2addr v1, v4

    iget v4, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iBottom:I

    sub-int/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz v2, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2, v1}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x33

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v2, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iLeft:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p0, Lcom/moonton/Accountkit/KitWebDialog;->m_iTop:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void

    :cond_1
    :goto_0
    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    const-string v1, "The inset is lager then screen size. Webview will not show. Please check your insets setting."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
