.class public Lcom/ss/android/agilelogger/formatter/message/object/b;
.super Ljava/lang/Object;
.source "IntentFormatter.java"

# interfaces
.implements Lcom/ss/android/agilelogger/formatter/message/object/c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/ss/android/agilelogger/formatter/message/object/c<",
        "Landroid/content/Intent;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public format(Landroid/content/Intent;)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Lcom/ss/android/agilelogger/utils/d;->intentToString(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic format(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/ss/android/agilelogger/formatter/message/object/b;->format(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
