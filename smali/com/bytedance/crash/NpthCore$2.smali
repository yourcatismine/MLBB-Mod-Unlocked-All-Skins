.class final Lcom/bytedance/crash/NpthCore$2;
.super Ljava/lang/Object;
.source "NpthCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthCore;->b(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/NpthCore$2;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/NpthCore$2;->a:Z

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->a(Z)V

    return-void
.end method
