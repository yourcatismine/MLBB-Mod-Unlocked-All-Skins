.class public Lcom/bytedance/apm/maps/b;
.super Ljava/lang/Object;
.source "InfoNpth.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addInfo(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm6/memory/c;->addMapInfo(Ljava/util/Map;)V

    return-void
.end method
