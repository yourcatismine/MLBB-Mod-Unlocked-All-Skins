.class public Lcom/qiniu/pili/droid/crash/b;
.super Ljava/lang/Object;
.source "Configuration.java"


# static fields
.field static final a:[Ljava/lang/String;

.field static final b:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljava/util/HashSet;

    const-string v1, "libpldroid_encoder.so"

    const-string v2, "libpldroid_shortvideo_core.so"

    const-string v3, "libpldroid_amix.so"

    const-string v4, "libpldroid_beauty.so"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/qiniu/pili/droid/crash/b;->b:Ljava/util/Set;

    return-void
.end method
