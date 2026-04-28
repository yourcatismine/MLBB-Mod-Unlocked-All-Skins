.class Lcom/bytedance/apm/internal/ApmDelegate$10;
.super Ljava/lang/Object;
.source "ApmDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/internal/ApmDelegate;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/bytedance/apm/alog/e;

.field final synthetic f:Lcom/bytedance/apm/alog/d;

.field final synthetic g:Lcom/bytedance/apm/internal/ApmDelegate;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/internal/ApmDelegate;Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->g:Lcom/bytedance/apm/internal/ApmDelegate;

    iput-object p2, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->b:J

    iput-wide p5, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->c:J

    iput-object p7, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->d:Ljava/lang/String;

    iput-object p8, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->e:Lcom/bytedance/apm/alog/e;

    iput-object p9, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->f:Lcom/bytedance/apm/alog/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->a:Ljava/lang/String;

    iget-wide v1, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->b:J

    iget-wide v3, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->c:J

    iget-object v5, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->d:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->e:Lcom/bytedance/apm/alog/e;

    iget-object v7, p0, Lcom/bytedance/apm/internal/ApmDelegate$10;->f:Lcom/bytedance/apm/alog/d;

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/alog/a;->tryUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V

    return-void
.end method
