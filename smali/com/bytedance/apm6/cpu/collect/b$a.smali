.class final Lcom/bytedance/apm6/cpu/collect/b$a;
.super Ljava/lang/Object;
.source "CpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/cpu/collect/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/cpu/collect/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm6/cpu/collect/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/collect/b;-><init>(Lcom/bytedance/apm6/cpu/collect/b$1;)V

    sput-object v0, Lcom/bytedance/apm6/cpu/collect/b$a;->a:Lcom/bytedance/apm6/cpu/collect/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/cpu/collect/b;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/b$a;->a:Lcom/bytedance/apm6/cpu/collect/b;

    return-object v0
.end method
