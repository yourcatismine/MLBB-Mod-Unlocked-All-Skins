.class public Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;
.super Ljava/lang/Object;
.source "PopupCreator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/login/dialog/PopupCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PopupEntry"
.end annotation


# instance fields
.field public cancelTxt:Ljava/lang/String;

.field public confirmTxt:Ljava/lang/String;

.field public content:Ljava/lang/String;

.field public extraData:Ljava/lang/String;

.field public id:I

.field public popupButtontype:I

.field public popupType:I

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->popupType:I

    iput-object p3, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->title:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->content:Ljava/lang/String;

    iput p5, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->popupButtontype:I

    iput-object p6, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->cancelTxt:Ljava/lang/String;

    iput-object p7, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->confirmTxt:Ljava/lang/String;

    iput-object p8, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->extraData:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;

    if-nez v1, :cond_1

    return v0

    :cond_1
    check-cast p1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;

    iget p1, p1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->id:I

    iget v1, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->id:I

    if-ne p1, v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method
