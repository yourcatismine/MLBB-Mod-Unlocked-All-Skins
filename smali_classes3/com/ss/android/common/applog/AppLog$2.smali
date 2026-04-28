.class Lcom/ss/android/common/applog/AppLog$2;
.super Ljava/lang/Thread;
.source "AppLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/android/common/applog/AppLog;

.field final synthetic val$json:Ljava/lang/String;

.field final synthetic val$noPreviousDid:Z

.field final synthetic val$startTime:J


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;ZJ)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog$2;->this$0:Lcom/ss/android/common/applog/AppLog;

    iput-object p2, p0, Lcom/ss/android/common/applog/AppLog$2;->val$json:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/ss/android/common/applog/AppLog$2;->val$noPreviousDid:Z

    iput-wide p4, p0, Lcom/ss/android/common/applog/AppLog$2;->val$startTime:J

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$2;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$2;->val$json:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/ss/android/common/applog/AppLog$2;->val$noPreviousDid:Z

    iget-wide v3, p0, Lcom/ss/android/common/applog/AppLog$2;->val$startTime:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ss/android/common/applog/AppLog;->updateConfig(Ljava/lang/String;ZJ)Z

    return-void
.end method
