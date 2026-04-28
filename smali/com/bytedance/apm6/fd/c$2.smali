.class Lcom/bytedance/apm6/fd/c$2;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "FdCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/fd/c;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/fd/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/fd/c;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/fd/c$2;->a:Lcom/bytedance/apm6/fd/c;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c$2;->a:Lcom/bytedance/apm6/fd/c;

    invoke-static {v0}, Lcom/bytedance/apm6/fd/c;->c(Lcom/bytedance/apm6/fd/c;)V

    return-void
.end method
