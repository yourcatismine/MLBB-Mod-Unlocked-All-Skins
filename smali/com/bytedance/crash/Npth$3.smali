.class final Lcom/bytedance/crash/Npth$3;
.super Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;
.source "Npth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/Npth;->init(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/heaptracker/b;->uploadAll()V

    return-void
.end method

.method a(Lorg/json/JSONArray;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/crash/Npth;->startNativeHeapTracker(Lorg/json/JSONArray;)V

    return-void
.end method
