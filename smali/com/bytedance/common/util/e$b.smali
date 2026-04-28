.class Lcom/bytedance/common/util/e$b;
.super Lcom/bytedance/common/util/e$a;
.source "JellyBeanMR1V16Compat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/util/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/common/util/e$a;-><init>(Lcom/bytedance/common/util/e$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/common/util/e$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/util/e$b;-><init>()V

    return-void
.end method


# virtual methods
.method public setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
