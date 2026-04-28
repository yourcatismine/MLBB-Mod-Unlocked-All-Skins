.class Lcom/bytedance/apm/thread/c$a;
.super Ljava/lang/Object;
.source "LogBypassStoreEventManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/thread/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final a:Lcom/bytedance/apm/thread/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/thread/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/thread/c;-><init>(Lcom/bytedance/apm/thread/c$1;)V

    sput-object v0, Lcom/bytedance/apm/thread/c$a;->a:Lcom/bytedance/apm/thread/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
