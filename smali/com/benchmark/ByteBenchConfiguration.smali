.class public Lcom/benchmark/ByteBenchConfiguration;
.super Ljava/lang/Object;
.source "ByteBenchConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/benchmark/ByteBenchConfiguration$DataType;,
        Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;,
        Lcom/benchmark/ByteBenchConfiguration$SCENE;,
        Lcom/benchmark/ByteBenchConfiguration$SCENE_STR;,
        Lcom/benchmark/ByteBenchConfiguration$Builder;
    }
.end annotation


# static fields
.field public static final LOG_LEVEL_D:B = 0xft

.field public static final LOG_LEVEL_E:B = 0x1t

.field public static final LOG_LEVEL_I:B = 0x7t

.field public static final LOG_LEVEL_N:B = 0x0t

.field public static final LOG_LEVEL_V:B = 0x1ft

.field public static final LOG_LEVEL_W:B = 0x3t


# instance fields
.field private accessKey:Ljava/lang/String;

.field private aid:I

.field private appName:Ljava/lang/String;

.field private appVersion:Ljava/lang/String;

.field private baseUrl:Ljava/lang/String;

.field private bid:I

.field private context:Landroid/content/Context;

.field private deviceModel:Ljava/lang/String;

.field private did:Ljava/lang/String;

.field private isOpenRuntimeDecision:Z

.field private libraInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private logLevel:B

.field private openDebugTools:Z

.field private secretKey:Ljava/lang/String;

.field private status:I

.field private uid:Ljava/lang/String;

.field private updateVersionCode:J

.field private workspace:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/benchmark/ByteBenchConfiguration$Builder;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/benchmark/ByteBenchConfiguration;->bid:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration;->isOpenRuntimeDecision:Z

    iput-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration;->openDebugTools:Z

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$000(Lcom/benchmark/ByteBenchConfiguration$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$100(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->deviceModel:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$200(Lcom/benchmark/ByteBenchConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/benchmark/ByteBenchConfiguration;->status:I

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$300(Lcom/benchmark/ByteBenchConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/benchmark/ByteBenchConfiguration;->aid:I

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$400(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->appName:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$500(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->appVersion:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$600(Lcom/benchmark/ByteBenchConfiguration$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/benchmark/ByteBenchConfiguration;->updateVersionCode:J

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$700(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->did:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$800(Lcom/benchmark/ByteBenchConfiguration$Builder;)B

    move-result v0

    iput-byte v0, p0, Lcom/benchmark/ByteBenchConfiguration;->logLevel:B

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$900(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->uid:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$1000(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->workspace:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$1100(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->baseUrl:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$1200(Lcom/benchmark/ByteBenchConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration;->isOpenRuntimeDecision:Z

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$1300(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->libraInfo:Ljava/util/Map;

    invoke-static {p1}, Lcom/benchmark/ByteBenchConfiguration$Builder;->access$1400(Lcom/benchmark/ByteBenchConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/benchmark/ByteBenchConfiguration;->openDebugTools:Z

    return-void
.end method

.method public static matchSceneStr(Lcom/benchmark/ByteBenchConfiguration$SCENE;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/benchmark/ByteBenchConfiguration$1;->$SwitchMap$com$benchmark$ByteBenchConfiguration$SCENE:[I

    invoke-virtual {p0}, Lcom/benchmark/ByteBenchConfiguration$SCENE;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    const-string/jumbo p0, "video_score"

    return-object p0

    :pswitch_1
    const-string p0, "io_score"

    return-object p0

    :pswitch_2
    const-string/jumbo p0, "video_play_score"

    return-object p0

    :pswitch_3
    const-string p0, "overall_score"

    return-object p0

    :pswitch_4
    const-string/jumbo p0, "video_record_score"

    return-object p0

    :pswitch_5
    const-string p0, "memory_score"

    return-object p0

    :pswitch_6
    const-string p0, "app_launch_score"

    return-object p0

    :pswitch_7
    const-string p0, "gpu_score"

    return-object p0

    :pswitch_8
    const-string p0, "cpu_score"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getAccessKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->accessKey:Ljava/lang/String;

    return-object v0
.end method

.method public getAid()I
    .locals 1

    iget v0, p0, Lcom/benchmark/ByteBenchConfiguration;->aid:I

    return v0
.end method

.method public getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->appVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getBaseUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->baseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getDeviceModel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->deviceModel:Ljava/lang/String;

    return-object v0
.end method

.method public getDid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->did:Ljava/lang/String;

    return-object v0
.end method

.method public getLibraInfo()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->libraInfo:Ljava/util/Map;

    return-object v0
.end method

.method public getLogLevel()B
    .locals 1

    iget-byte v0, p0, Lcom/benchmark/ByteBenchConfiguration;->logLevel:B

    return v0
.end method

.method public getSecretKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->secretKey:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/benchmark/ByteBenchConfiguration;->status:I

    return v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->uid:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateVersionCode()J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/ByteBenchConfiguration;->updateVersionCode:J

    return-wide v0
.end method

.method public getWorkspace()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/ByteBenchConfiguration;->workspace:Ljava/lang/String;

    return-object v0
.end method

.method public isOpenDebugTools()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration;->openDebugTools:Z

    return v0
.end method

.method public isOpenRuntimeDecision()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration;->isOpenRuntimeDecision:Z

    return v0
.end method

.method public isRefactor()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setAid(I)V
    .locals 0

    iput p1, p0, Lcom/benchmark/ByteBenchConfiguration;->aid:I

    return-void
.end method
