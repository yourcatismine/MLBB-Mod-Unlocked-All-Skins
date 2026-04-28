.class Lcom/ss/android/common/applog/AppLog$1;
.super Lcom/bytedance/common/utility/concurrent/e;
.source "AppLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/AppLog;->handleEventTimely(Lcom/ss/android/common/applog/LogEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/android/common/applog/AppLog;

.field final synthetic val$event:Lcom/ss/android/common/applog/LogEvent;

.field final synthetic val$logStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;Lcom/ss/android/common/applog/LogEvent;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog$1;->this$0:Lcom/ss/android/common/applog/AppLog;

    iput-object p2, p0, Lcom/ss/android/common/applog/AppLog$1;->val$logStr:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    invoke-direct {p0}, Lcom/bytedance/common/utility/concurrent/e;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-super {p0}, Lcom/bytedance/common/utility/concurrent/e;->run()V

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$1;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$logStr:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLog;->access$000(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/ss/android/common/applog/LogEvent;

    invoke-direct {v0}, Lcom/ss/android/common/applog/LogEvent;-><init>()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-object v1, v1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-object v1, v1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-object v1, v1, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-wide v1, v1, Lcom/ss/android/common/applog/LogEvent;->value:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/LogEvent;->value:J

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-wide v1, v1, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ss/android/common/applog/LogEvent;->mHasTimelySend:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-wide v1, v1, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget v1, v1, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    iput v1, v0, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget v1, v1, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    iput v1, v0, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget v1, v1, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    iput v1, v0, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-object v1, v1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-boolean v1, v1, Lcom/ss/android/common/applog/LogEvent;->instant_only:Z

    iput-boolean v1, v0, Lcom/ss/android/common/applog/LogEvent;->instant_only:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$1;->val$event:Lcom/ss/android/common/applog/LogEvent;

    iget-wide v1, v1, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v0, v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$1;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->real_event:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->real_event:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->event_v3:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
