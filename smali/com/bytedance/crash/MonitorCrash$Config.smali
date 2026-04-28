.class public Lcom/bytedance/crash/MonitorCrash$Config;
.super Ljava/lang/Object;
.source "MonitorCrash.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/MonitorCrash;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Config"
.end annotation


# instance fields
.field public mAid:Ljava/lang/String;

.field mChannel:Ljava/lang/String;

.field mDeviceId:Ljava/lang/String;

.field mPackageName:Ljava/lang/String;

.field mSoList:[Ljava/lang/String;

.field mUID:J

.field mVersionInt:J

.field mVersionStr:Ljava/lang/String;

.field test:Z

.field final synthetic this$0:Lcom/bytedance/crash/MonitorCrash;


# direct methods
.method public constructor <init>(Lcom/bytedance/crash/MonitorCrash;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->this$0:Lcom/bytedance/crash/MonitorCrash;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    return-void
.end method


# virtual methods
.method public setChannel(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mChannel:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-object p0
.end method

.method public setDeviceId(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mDeviceId:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-object p0
.end method

.method public setPackageName(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-object p0
.end method

.method public setSoList([Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mSoList:[Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-object p0
.end method

.method public setUID(J)Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/MonitorCrash$Config;->mUID:J

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-object p0
.end method
