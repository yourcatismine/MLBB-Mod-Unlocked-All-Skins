.class Lcom/bytedance/apm6/memory/e$a;
.super Ljava/lang/Object;
.source "MemoryStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/memory/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/memory/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/memory/e;

    invoke-direct {v0}, Lcom/bytedance/apm6/memory/e;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/memory/e$a;->a:Lcom/bytedance/apm6/memory/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/memory/e;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/memory/e$a;->a:Lcom/bytedance/apm6/memory/e;

    return-object v0
.end method
