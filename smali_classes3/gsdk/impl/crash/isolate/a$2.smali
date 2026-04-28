.class Lgsdk/impl/crash/isolate/a$2;
.super Ljava/lang/Object;
.source "AppLogInitHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgsdk/impl/crash/isolate/a;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lgsdk/impl/crash/isolate/a$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$2;->a:Ljava/lang/String;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/a;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$2;->a:Ljava/lang/String;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/a;->b(Ljava/lang/String;)V

    return-void
.end method
