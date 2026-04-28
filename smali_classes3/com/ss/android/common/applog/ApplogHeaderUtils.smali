.class public final Lcom/ss/android/common/applog/ApplogHeaderUtils;
.super Ljava/lang/Object;
.source "ApplogHeaderUtils.java"


# static fields
.field static final HEADER_KEYS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->BASE_HEADER_KEYS:[Ljava/lang/String;

    sput-object v0, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static updateAppLogHeader(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public static updateEventTimelyHeader(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    return-object p1
.end method
