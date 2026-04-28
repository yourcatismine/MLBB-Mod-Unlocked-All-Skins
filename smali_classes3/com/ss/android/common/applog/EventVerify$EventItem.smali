.class Lcom/ss/android/common/applog/EventVerify$EventItem;
.super Ljava/lang/Object;
.source "EventVerify.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/EventVerify;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventItem"
.end annotation


# instance fields
.field mEventJsonArray:Lorg/json/JSONArray;

.field mEventType:Ljava/lang/String;

.field final synthetic this$0:Lcom/ss/android/common/applog/EventVerify;


# direct methods
.method public constructor <init>(Lcom/ss/android/common/applog/EventVerify;Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/EventVerify$EventItem;->this$0:Lcom/ss/android/common/applog/EventVerify;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ss/android/common/applog/EventVerify$EventItem;->mEventType:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/EventVerify$EventItem;->mEventJsonArray:Lorg/json/JSONArray;

    return-void
.end method
