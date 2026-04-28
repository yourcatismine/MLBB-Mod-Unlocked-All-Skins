.class Lcom/bytedance/common/util/b$b;
.super Lcom/bytedance/common/util/b$a;
.source "HoneyCombMR2V13Compat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/util/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/common/util/b$a;-><init>(Lcom/bytedance/common/util/b$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/common/util/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/util/b$b;-><init>()V

    return-void
.end method


# virtual methods
.method public getDisplaySize(Landroid/view/Display;Landroid/graphics/Point;)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    return-void
.end method
