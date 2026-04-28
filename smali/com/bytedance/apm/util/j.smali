.class public Lcom/bytedance/apm/util/j;
.super Ljava/lang/Object;
.source "FpsUtil.java"


# static fields
.field private static final a:I = 0x3c

.field private static final b:I = 0x5a

.field private static final c:I = 0x78

.field private static final d:I = 0x3c

.field private static final e:F = 1000.0f

.field private static final f:F = 5.1f

.field private static g:F

.field private static h:I

.field private static i:I

.field private static j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/util/j;->a()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(F)I
    .locals 2

    const/high16 v0, 0x42700000    # 60.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x40a33333    # 5.1f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/16 p0, 0x3c

    return p0

    :cond_0
    const/high16 v0, 0x42b40000    # 90.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    const/16 p0, 0x5a

    return p0

    :cond_1
    const/high16 v0, 0x42f00000    # 120.0f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    const/16 p0, 0x78

    return p0

    :cond_2
    float-to-int p0, p0

    return p0
.end method

.method private static a()V
    .locals 10

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/c;->supportMultiFrameRate()Z

    move-result v1

    const/high16 v2, 0x447a0000    # 1000.0f

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v1, v4, :cond_4

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_2

    aget-object v8, v0, v7

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    cmpl-float v9, v8, v6

    if-lez v9, :cond_1

    move v6, v8

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lcom/bytedance/apm/util/j;->a(F)I

    move-result v0

    sput v0, Lcom/bytedance/apm/util/j;->h:I

    invoke-static {v6}, Lcom/bytedance/apm/util/j;->a(F)I

    move-result v0

    sput v0, Lcom/bytedance/apm/util/j;->i:I

    sget v1, Lcom/bytedance/apm/util/j;->h:I

    if-ne v1, v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    sput-boolean v3, Lcom/bytedance/apm/util/j;->j:Z

    int-to-float v0, v1

    div-float/2addr v2, v0

    sput v2, Lcom/bytedance/apm/util/j;->g:F

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/util/j$1;

    invoke-direct {v1}, Lcom/bytedance/apm/util/j$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    return-void

    :cond_4
    :goto_2
    const/16 v0, 0x3c

    sput v0, Lcom/bytedance/apm/util/j;->i:I

    sput v0, Lcom/bytedance/apm/util/j;->h:I

    sput-boolean v3, Lcom/bytedance/apm/util/j;->j:Z

    int-to-float v0, v0

    div-float/2addr v2, v0

    sput v2, Lcom/bytedance/apm/util/j;->g:F

    return-void
.end method

.method static synthetic a(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/apm/util/j;->b(Landroid/app/Activity;)V

    return-void
.end method

.method private static b(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    invoke-static {p0}, Lcom/bytedance/apm/util/j;->a(F)I

    move-result p0

    sput p0, Lcom/bytedance/apm/util/j;->h:I

    sget v0, Lcom/bytedance/apm/util/j;->i:I

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/bytedance/apm/util/j;->j:Z

    const/high16 v0, 0x447a0000    # 1000.0f

    int-to-float p0, p0

    div-float/2addr v0, p0

    sput v0, Lcom/bytedance/apm/util/j;->g:F

    return-void
.end method

.method public static getDeviceMaxRefreshRate()I
    .locals 1

    sget v0, Lcom/bytedance/apm/util/j;->i:I

    return v0
.end method

.method public static getFrameIntervalMillis()F
    .locals 1

    sget v0, Lcom/bytedance/apm/util/j;->g:F

    return v0
.end method

.method public static getRefreshRate()I
    .locals 1

    sget v0, Lcom/bytedance/apm/util/j;->h:I

    return v0
.end method

.method public static isUsingMaxRefreshRate()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/util/j;->j:Z

    return v0
.end method
