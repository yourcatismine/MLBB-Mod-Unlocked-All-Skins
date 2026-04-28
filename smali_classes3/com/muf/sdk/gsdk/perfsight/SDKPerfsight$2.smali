.class final Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$2;
.super Ljava/lang/Object;
.source "SDKPerfsight.java"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/IThermalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->createThermalPlugin()Lcom/bytedance/ttgame/perfsight/ThermalPlugin;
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
.method public onEvent(I)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$300()I

    move-result v0

    if-eq p1, v0, :cond_0

    invoke-static {p1}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$302(I)I

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnThermalEvent"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
