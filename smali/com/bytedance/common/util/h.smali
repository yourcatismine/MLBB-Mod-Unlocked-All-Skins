.class public Lcom/bytedance/common/util/h;
.super Ljava/lang/Object;
.source "KitKatV19Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/h$b;,
        Lcom/bytedance/common/util/h$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/common/util/h$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/util/h$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/h$b;-><init>(Lcom/bytedance/common/util/h$1;)V

    sput-object v0, Lcom/bytedance/common/util/h;->a:Lcom/bytedance/common/util/h$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setWebContentsDebuggingEnabled(Z)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/h;->a:Lcom/bytedance/common/util/h$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/util/h$a;->setWebContentsDebuggingEnabled(Z)V

    return-void
.end method
