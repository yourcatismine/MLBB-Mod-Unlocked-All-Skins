.class public Lcom/bytedance/common/util/b;
.super Ljava/lang/Object;
.source "HoneyCombMR2V13Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/b$b;,
        Lcom/bytedance/common/util/b$a;
    }
.end annotation


# static fields
.field static final a:Lcom/bytedance/common/util/b$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/util/b$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/b$b;-><init>(Lcom/bytedance/common/util/b$1;)V

    sput-object v0, Lcom/bytedance/common/util/b;->a:Lcom/bytedance/common/util/b$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDisplaySize(Landroid/content/Context;Landroid/graphics/Point;)V
    .locals 1

    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/bytedance/common/util/b;->getDisplaySize(Landroid/view/Display;Landroid/graphics/Point;)V

    return-void
.end method

.method public static getDisplaySize(Landroid/view/Display;Landroid/graphics/Point;)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/b;->a:Lcom/bytedance/common/util/b$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/b$a;->getDisplaySize(Landroid/view/Display;Landroid/graphics/Point;)V

    return-void
.end method

.method public static getDisplayWidth(Landroid/view/Display;)I
    .locals 1

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-static {p0, v0}, Lcom/bytedance/common/util/b;->getDisplaySize(Landroid/view/Display;Landroid/graphics/Point;)V

    iget p0, v0, Landroid/graphics/Point;->x:I

    return p0
.end method
