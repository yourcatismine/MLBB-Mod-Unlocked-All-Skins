.class public interface abstract Lcom/moba/wifip2p/IP2PAidlInterface;
.super Ljava/lang/Object;
.source "IP2PAidlInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/wifip2p/IP2PAidlInterface$Stub;,
        Lcom/moba/wifip2p/IP2PAidlInterface$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.moba.wifip2p.IP2PAidlInterface"


# virtual methods
.method public abstract registerCallback(Lcom/moba/wifip2p/OnStateChangeListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
