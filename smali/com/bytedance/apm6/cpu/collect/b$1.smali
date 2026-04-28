.class Lcom/bytedance/apm6/cpu/collect/b$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "CpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/cpu/collect/b;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/cpu/collect/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/cpu/collect/b;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/b$1;->a:Lcom/bytedance/apm6/cpu/collect/b;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b$1;->a:Lcom/bytedance/apm6/cpu/collect/b;

    invoke-static {v0}, Lcom/bytedance/apm6/cpu/collect/b;->a(Lcom/bytedance/apm6/cpu/collect/b;)V

    return-void
.end method
