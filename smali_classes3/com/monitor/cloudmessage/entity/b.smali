.class public Lcom/monitor/cloudmessage/entity/b;
.super Ljava/lang/Object;
.source "ConsumerResult.java"


# direct methods
.method private constructor <init>(ZLjava/lang/String;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(ZLjava/lang/String;Ljava/util/HashMap;)Lcom/monitor/cloudmessage/entity/b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/monitor/cloudmessage/entity/b;"
        }
    .end annotation

    new-instance v0, Lcom/monitor/cloudmessage/entity/b;

    invoke-direct {v0, p0, p1, p2}, Lcom/monitor/cloudmessage/entity/b;-><init>(ZLjava/lang/String;Ljava/util/HashMap;)V

    return-object v0
.end method


# virtual methods
.method public getErrMsg()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public getSpecificParams()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public isSuccess()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
