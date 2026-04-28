.class public interface abstract Lcom/bytedance/crash/runtime/assembly/b$a;
.super Ljava/lang/Object;
.source "BaseAssembly.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/runtime/assembly/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract afterAssembly(ILcom/bytedance/crash/entity/b;Z)Lcom/bytedance/crash/entity/b;
.end method

.method public abstract beforeAssembly(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
.end method

.method public abstract onException(Ljava/lang/Throwable;)V
.end method
