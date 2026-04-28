.class Lcom/bytedance/apm6/cpu/collect/f$a;
.super Ljava/lang/Object;
.source "InitiativeCpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/cpu/collect/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field public appCpuTime:J

.field public startTime:J

.field public totalCpuTime:J


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/cpu/collect/f$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/f$a;-><init>()V

    return-void
.end method
