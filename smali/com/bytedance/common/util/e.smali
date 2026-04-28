.class public Lcom/bytedance/common/util/e;
.super Ljava/lang/Object;
.source "JellyBeanMR1V16Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/e$b;,
        Lcom/bytedance/common/util/e$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/common/util/e$a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setBackgroundForView(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/common/util/e;->a:Lcom/bytedance/common/util/e$a;

    if-nez v0, :cond_1

    new-instance v0, Lcom/bytedance/common/util/e$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/e$b;-><init>(Lcom/bytedance/common/util/e$1;)V

    sput-object v0, Lcom/bytedance/common/util/e;->a:Lcom/bytedance/common/util/e$a;

    :cond_1
    sget-object v0, Lcom/bytedance/common/util/e;->a:Lcom/bytedance/common/util/e$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/e$a;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
