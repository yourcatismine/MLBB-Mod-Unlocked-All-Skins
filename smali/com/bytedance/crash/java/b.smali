.class public abstract Lcom/bytedance/crash/java/b;
.super Ljava/lang/Object;
.source "CrashIgnoreHandler.java"


# static fields
.field public static final DEFAULT:I = 0x0

.field public static final IGNORE:I = 0x1

.field public static final NO_UPLOAD:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract afterIgnore(Ljava/lang/Throwable;Ljava/lang/Thread;)V
.end method

.method public abstract shouldIgnore(Ljava/lang/Throwable;Ljava/lang/Thread;)I
.end method
