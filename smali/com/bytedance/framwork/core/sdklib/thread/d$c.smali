.class Lcom/bytedance/framwork/core/sdklib/thread/d$c;
.super Ljava/lang/Object;
.source "ThreadWithHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdklib/thread/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field a:Landroid/os/Message;

.field b:J


# direct methods
.method constructor <init>(Landroid/os/Message;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$c;->a:Landroid/os/Message;

    iput-wide p2, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$c;->b:J

    return-void
.end method
