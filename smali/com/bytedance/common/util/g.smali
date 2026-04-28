.class public Lcom/bytedance/common/util/g;
.super Ljava/lang/Object;
.source "JellyBeanV16Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/g$b;,
        Lcom/bytedance/common/util/g$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/common/util/g$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/util/g$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/g$b;-><init>(Lcom/bytedance/common/util/g$1;)V

    sput-object v0, Lcom/bytedance/common/util/g;->a:Lcom/bytedance/common/util/g$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTotalMem(Landroid/app/ActivityManager$MemoryInfo;)J
    .locals 2

    sget-object v0, Lcom/bytedance/common/util/g;->a:Lcom/bytedance/common/util/g$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/util/g$a;->getTotalMem(Landroid/app/ActivityManager$MemoryInfo;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static setViewBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/g;->a:Lcom/bytedance/common/util/g$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/g$a;->setViewBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
