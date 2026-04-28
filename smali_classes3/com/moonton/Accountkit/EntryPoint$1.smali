.class Lcom/moonton/Accountkit/EntryPoint$1;
.super Ljava/lang/Object;
.source "EntryPoint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moonton/Accountkit/EntryPoint;->ShowAccountKit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$gameObjectName:Ljava/lang/String;

.field private final synthetic val$sLang:Ljava/lang/String;

.field private final synthetic val$sParam:Ljava/lang/String;

.field private final synthetic val$sPlayerDeviceID:Ljava/lang/String;

.field private final synthetic val$sPlayerID:Ljava/lang/String;

.field private final synthetic val$sURL:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$gameObjectName:Ljava/lang/String;

    iput-object p2, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sURL:Ljava/lang/String;

    iput-object p3, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sParam:Ljava/lang/String;

    iput-object p4, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sLang:Ljava/lang/String;

    iput-object p5, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sPlayerID:Ljava/lang/String;

    iput-object p6, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sPlayerDeviceID:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    new-instance v8, Lcom/moonton/Accountkit/KitWebDialog;

    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v3, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sURL:Ljava/lang/String;

    iget-object v4, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sParam:Ljava/lang/String;

    iget-object v5, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sLang:Ljava/lang/String;

    iget-object v6, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sPlayerID:Ljava/lang/String;

    iget-object v7, p0, Lcom/moonton/Accountkit/EntryPoint$1;->val$sPlayerDeviceID:Ljava/lang/String;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/moonton/Accountkit/KitWebDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    move-object v0, v8

    check-cast v0, Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v8}, Lcom/moonton/Accountkit/EntryPoint;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)V

    return-void
.end method
