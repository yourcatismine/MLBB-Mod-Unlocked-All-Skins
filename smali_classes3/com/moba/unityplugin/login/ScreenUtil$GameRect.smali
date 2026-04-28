.class public Lcom/moba/unityplugin/login/ScreenUtil$GameRect;
.super Ljava/lang/Object;
.source "ScreenUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/login/ScreenUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GameRect"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameRect"

.field private static rootView:Landroid/view/View;


# instance fields
.field private activity:Landroid/app/Activity;

.field private bottom:I

.field private foldScreenOrPad:Z

.field private height:I

.field private left:I

.field private right:I

.field private top:I

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 4

    const-string v0, "GameRect"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->foldScreenOrPad:Z

    :try_start_0
    const-string v1, "com.unity3d.player.UnityPlayer"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivity"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "can not find UnityActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "create GameRect instance success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->rootView:Landroid/view/View;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "android.R.id.content not found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create GameRect Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic constructor <init>(Lcom/moba/unityplugin/login/ScreenUtil$GameRect-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;-><init>()V

    return-void
.end method

.method private isFoldScreenOrPad(II)Z
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    const-string v1, "GameRect"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "isFoldScreenOrPad, activity not found"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v2

    :cond_1
    if-nez p2, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "isFoldScreenOrPad, Screen Height is 0"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v2

    :cond_3
    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    int-to-float p2, p2

    div-float/2addr p1, p2

    const p2, 0x3fc3d70a    # 1.53f

    cmpg-float p2, p1, p2

    if-gez p2, :cond_4

    const/4 v2, 0x1

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "isFoldScreenOrPad, sw/sh="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " ret:"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return v2
.end method


# virtual methods
.method public getGameRectHeight()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    return v0
.end method

.method public getGameRectWidth()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->width:I

    return v0
.end method

.method public getScreenHeight()I
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    const-string v1, "GameRect"

    const/16 v2, 0x438

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "getScreenHeight, activity not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v2

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->rootView:Landroid/view/View;

    if-nez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "getScreenHeight, android.R.id.content  not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v2

    :cond_3
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getScreenHeight, Exception:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "getScreenHeight "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return v2
.end method

.method public getScreenWidth()I
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    const-string v1, "GameRect"

    const/16 v2, 0x960

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "getScreenWidth, activity not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v2

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->rootView:Landroid/view/View;

    if-nez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "getScreenWidth, android.R.id.content  not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v2

    :cond_3
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getScreenWidth, Exception:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "getScreenWidth "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return v2
.end method

.method public isFoldScreenOrPad()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->foldScreenOrPad:Z

    return v0
.end method

.method public onLayoutChange()V
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->activity:Landroid/app/Activity;

    const-string v1, "GameRect"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "onLayoutChange, activity not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getScreenWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->getScreenHeight()I

    move-result v2

    iput v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->width:I

    iput v2, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    invoke-direct {p0, v0, v2}, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->isFoldScreenOrPad(II)Z

    move-result v0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->foldScreenOrPad:Z

    if-eqz v0, :cond_2

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->width:I

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v3, v3, v4

    const/high16 v4, 0x44200000    # 640.0f

    mul-float v3, v3, v4

    const/high16 v4, 0x44a00000    # 1280.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    :cond_2
    const/4 v3, 0x0

    iput v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->left:I

    iput v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->right:I

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    sub-int v5, v2, v0

    shr-int/2addr v5, v4

    iput v5, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->top:I

    add-int/2addr v2, v0

    shr-int/lit8 v0, v2, 0x1

    iput v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->bottom:I

    goto :goto_0

    :cond_3
    iput v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->top:I

    iget v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    iput v0, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->bottom:I

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "onLayoutChange, \u663e\u793a\u533a\u57df:%dx%d l:%d t:%d, r:%d, b:%d"

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/Object;

    iget v5, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->width:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v3

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->height:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->left:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->top:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v2, v4

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->right:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    iget v3, p0, Lcom/moba/unityplugin/login/ScreenUtil$GameRect;->bottom:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onLayoutChange, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return-void
.end method
