.class public Lcom/bytedance/apm/logging/f;
.super Ljava/lang/Object;
.source "MethodLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/logging/f$a;
    }
.end annotation


# static fields
.field public static sLog:Lcom/bytedance/apm/logging/f$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/logging/f$1;

    invoke-direct {v0}, Lcom/bytedance/apm/logging/f$1;-><init>()V

    sput-object v0, Lcom/bytedance/apm/logging/f;->sLog:Lcom/bytedance/apm/logging/f$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
