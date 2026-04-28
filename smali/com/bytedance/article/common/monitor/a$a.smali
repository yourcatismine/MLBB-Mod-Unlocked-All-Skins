.class Lcom/bytedance/article/common/monitor/a$a;
.super Ljava/lang/Object;
.source "ImageMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/article/common/monitor/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/article/common/monitor/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/article/common/monitor/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/article/common/monitor/a;-><init>(Lcom/bytedance/article/common/monitor/a$1;)V

    sput-object v0, Lcom/bytedance/article/common/monitor/a$a;->a:Lcom/bytedance/article/common/monitor/a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/article/common/monitor/a;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/a$a;->a:Lcom/bytedance/article/common/monitor/a;

    return-object v0
.end method
