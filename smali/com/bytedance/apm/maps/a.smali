.class public Lcom/bytedance/apm/maps/a;
.super Ljava/lang/Object;
.source "ApmMapsInfoApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/maps/a$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/apm/maps/a$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static SetCallback(Lcom/bytedance/apm/maps/a$a;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/bytedance/apm/maps/a;->a:Lcom/bytedance/apm/maps/a$a;

    :cond_0
    return-void
.end method

.method public static addMapInfo(Ljava/util/Map;)V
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

    sget-object v0, Lcom/bytedance/apm/maps/a;->a:Lcom/bytedance/apm/maps/a$a;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p0}, Lcom/bytedance/apm/maps/a$a;->addInfo(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
