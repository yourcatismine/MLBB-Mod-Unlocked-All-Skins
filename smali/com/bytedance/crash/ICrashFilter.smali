.class public interface abstract Lcom/bytedance/crash/ICrashFilter;
.super Ljava/lang/Object;
.source "ICrashFilter.java"


# virtual methods
.method public abstract onJavaCrashFilter(Ljava/lang/Throwable;Ljava/lang/Thread;)Z
.end method

.method public abstract onNativeCrashFilter(Ljava/lang/String;Ljava/lang/String;)Z
.end method
