.class public Lcom/moba/unityplugin/login/ScreenUtil;
.super Ljava/lang/Object;
.source "ScreenUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/login/ScreenUtil$GameRect;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenUtil"

.field private static gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;-><init>(Lcom/moba/unityplugin/login/ScreenUtil$GameRect-IA;)V

    sput-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHorizontalSize(I)I
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth()I

    move-result v0

    if-nez v0, :cond_0

    return p0

    :cond_0
    int-to-float v1, p0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x44a00000    # 1280.0f

    div-float/2addr v1, v2

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, p0

    const/4 p0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, p0

    const-string p0, "designSize: %d  to HorizontalSize: %d  sw:%d"

    invoke-static {p0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ScreenUtil"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v1
.end method

.method public static getRealScreenHeight()I
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getScreenHeight()I

    move-result v0

    return v0
.end method

.method public static getRealScreenWidth()I
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getScreenWidth()I

    move-result v0

    return v0
.end method

.method public static getScreenHeight()I
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getGameRectHeight()I

    move-result v0

    return v0
.end method

.method public static getScreenHeight(Landroid/app/Activity;)I
    .locals 0

    sget-object p0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getGameRectHeight()I

    move-result p0

    return p0
.end method

.method public static getScreenWidth()I
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getGameRectWidth()I

    move-result v0

    return v0
.end method

.method public static getScreenWidth(Landroid/app/Activity;)I
    .locals 0

    sget-object p0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getGameRectWidth()I

    move-result p0

    return p0
.end method

.method public static getVerticalSize(I)I
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight()I

    move-result v0

    if-nez v0, :cond_0

    return p0

    :cond_0
    int-to-float v1, p0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x44200000    # 640.0f

    div-float/2addr v1, v2

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, p0

    const/4 p0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, p0

    const-string p0, "designSize: %d to VerticalSize: %d sh:%d"

    invoke-static {p0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ScreenUtil"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v1
.end method

.method public static isFoldScreenOrPad(Landroid/app/Activity;)Z
    .locals 0

    sget-object p0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->isFoldScreenOrPad()Z

    move-result p0

    return p0
.end method

.method public static onLayoutChange()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil;->gameRect:Lcom/moba/unityplugin/login/ScreenUtil$GameRect;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->onLayoutChange()V

    return-void
.end method

.method public static setViewMargin(Landroid/view/View;IIII)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_0
    instance-of v0, p0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    const-string p0, "ScreenUtil"

    const-string p1, "UnSupport LayoutParams type"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static setViewSize(Landroid/view/View;II)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_0
    if-eq p2, v0, :cond_1

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    return-void
.end method
