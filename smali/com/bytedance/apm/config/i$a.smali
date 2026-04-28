.class Lcom/bytedance/apm/config/i$a;
.super Ljava/lang/Object;
.source "SlardarConfigFetcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/config/i$a;->a:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/config/i$a;->b:Ljava/util/Map;

    return-void
.end method

.method private a()V
    .locals 0

    return-void
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/config/i$a;->b:Ljava/util/Map;

    const-string v1, "Content-Type"

    const-string v2, "application/json; charset=utf-8"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private b(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "minor_version"

    const-string v1, "1"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/apm/config/i$a;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/bytedance/apm/util/am;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/config/i$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a(Ljava/util/Map;)Lcom/bytedance/apm/impl/a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/impl/a;"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/i$a;->b(Ljava/util/Map;)V

    invoke-direct {p0}, Lcom/bytedance/apm/config/i$a;->a()V

    invoke-direct {p0}, Lcom/bytedance/apm/config/i$a;->b()V

    new-instance p1, Lcom/bytedance/apm/impl/a;

    iget-object v0, p0, Lcom/bytedance/apm/config/i$a;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/config/i$a;->b:Ljava/util/Map;

    invoke-direct {p1, v0, v1}, Lcom/bytedance/apm/impl/a;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p1
.end method
