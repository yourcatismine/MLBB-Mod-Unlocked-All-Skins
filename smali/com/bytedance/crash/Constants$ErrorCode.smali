.class public final Lcom/bytedance/crash/Constants$ErrorCode;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ErrorCode"
.end annotation


# static fields
.field public static final LOG_EXCEPTION:I = 0x12d

.field public static final LOG_FAIL:I = 0x12c

.field public static final START_DART_ERR_EMPTY:I = 0x66

.field public static final START_EXCEPTION:I = 0x67

.field public static final START_NOT_ALLOW:I = 0x64

.field public static final START_NOT_DISPATCH:I = 0x65

.field public static final SUCCESS:I = 0x0

.field public static final UPLOAD_BODY_NULL:I = 0xc8

.field public static final UPLOAD_CRASH_TYPE_EMPTY:I = 0xc9

.field public static final UPLOAD_DART_ERR_EMPTY:I = 0xd1

.field public static final UPLOAD_EXCEPTION:I = 0xd0

.field public static final UPLOAD_HTTP_CODE_ERROR:I = 0xce

.field public static final UPLOAD_HTTP_ERROR:I = 0xcf

.field public static final UPLOAD_NATIVE_EXCEPTION:I = 0xd3

.field public static final UPLOAD_NEW_PROCESS_DATA_EMPTY:I = 0xd2

.field public static final UPLOAD_RESPONSE_DATA_ERROR:I = 0xcc

.field public static final UPLOAD_RESPONSE_DATA_JSON_ERROR:I = 0xcd

.field public static final UPLOAD_RESPONSE_DATA_NULL:I = 0xcb

.field public static final UPLOAD_SEND_DATA_NULL:I = 0xca

.field public static final UPLOAD_URL_EMPTY:I = 0xc9

.field public static final a:I = 0xd4

.field public static final b:I = 0xd5

.field public static final c:I = 0xd6


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
