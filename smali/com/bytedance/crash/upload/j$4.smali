.class final Lcom/bytedance/crash/upload/j$4;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Lcom/bytedance/crash/entity/d;


# direct methods
.method constructor <init>(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/j$4;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/bytedance/crash/upload/j$4;->b:Lcom/bytedance/crash/entity/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/j$4;->a:Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/crash/upload/j$4;->b:Lcom/bytedance/crash/entity/d;

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    return-void
.end method
