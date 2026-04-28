.class final Lcom/bytedance/apm6/cpu/exception/c$a;
.super Ljava/lang/Object;
.source "CpuExceptionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/cpu/exception/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/cpu/exception/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/c;-><init>(Lcom/bytedance/apm6/cpu/exception/c$1;)V

    sput-object v0, Lcom/bytedance/apm6/cpu/exception/c$a;->a:Lcom/bytedance/apm6/cpu/exception/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/cpu/exception/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/c$a;->a:Lcom/bytedance/apm6/cpu/exception/c;

    return-object v0
.end method
