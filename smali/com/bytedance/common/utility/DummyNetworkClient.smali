.class Lcom/bytedance/common/utility/DummyNetworkClient;
.super Lcom/bytedance/common/utility/k;
.source "NetworkClient.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/utility/k;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance p1, Ljava/io/IOException;

    const-string p2, "not implemented"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public post(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance p1, Lcom/bytedance/common/utility/d;

    const/4 p2, 0x0

    const-string p3, "not implemented"

    invoke-direct {p1, p2, p3}, Lcom/bytedance/common/utility/d;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance p1, Lcom/bytedance/common/utility/d;

    const/4 p2, 0x0

    const-string p3, "not implemented"

    invoke-direct {p1, p2, p3}, Lcom/bytedance/common/utility/d;-><init>(ILjava/lang/String;)V

    throw p1
.end method
