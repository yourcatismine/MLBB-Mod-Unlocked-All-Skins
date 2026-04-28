.class public Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;
.super Ljava/lang/Object;
.source "NativeTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/util/NativeTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NativeHeapSize"
.end annotation


# instance fields
.field public allocate:J

.field public free:J

.field final synthetic this$0:Lcom/bytedance/crash/util/NativeTools;

.field public total:J


# direct methods
.method public constructor <init>(Lcom/bytedance/crash/util/NativeTools;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;->this$0:Lcom/bytedance/crash/util/NativeTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public print()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NativeHeapSize.total = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;->total:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NativeHeapSize.allocate = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;->allocate:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NativeHeapSize.free = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;->free:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void
.end method
