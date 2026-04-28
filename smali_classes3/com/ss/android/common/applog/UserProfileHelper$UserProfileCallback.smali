.class public interface abstract Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;
.super Ljava/lang/Object;
.source "UserProfileHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/UserProfileHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "UserProfileCallback"
.end annotation


# static fields
.field public static final NET_ERROR:I = 0x1

.field public static final NOT_SATISFY:I = 0x3

.field public static final NO_NET:I = 0x0

.field public static final RESULT_ERROR:I = 0x2


# virtual methods
.method public abstract onFail(I)V
.end method

.method public abstract onSuccess()V
.end method
