.class final Lcom/bytedance/crash/NpthApm$1;
.super Ljava/lang/Object;
.source "NpthApm.java"

# interfaces
.implements Lcom/bytedance/apm/npth/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthApm;->a()V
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
.method public addAttachUserData(Lcom/bytedance/apm/npth/a$a;)V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/NpthApm$1$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/crash/NpthApm$1$1;-><init>(Lcom/bytedance/crash/NpthApm$1;Lcom/bytedance/apm/npth/a$a;)V

    invoke-static {v0}, Lcom/bytedance/crash/NpthApi;->addCustomData(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V

    return-void
.end method

.method public addTags(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/crash/NpthApi;->addTags(Ljava/util/Map;)V

    return-void
.end method
