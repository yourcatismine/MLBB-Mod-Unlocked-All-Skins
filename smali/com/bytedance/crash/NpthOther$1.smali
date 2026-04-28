.class final Lcom/bytedance/crash/NpthOther$1;
.super Ljava/lang/Object;
.source "NpthOther.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IFdCheck;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthOther;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFdList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/util/l;->collect()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
